package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.Constant;
   import com.gfp.core.cache.ActionSpngInfo;
   import com.gfp.core.config.xml.RoleEquipsXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.model.PeopleModel;
   import com.gfp.core.model.SummonModel;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import org.taomee.player.data.FrameInfo;
   import org.taomee.utils.DisplayUtil;
   
   public class DeffEquiptManager
   {
      
      public static var isDisplayDeffEquipt:Boolean;
      
      public static var isHideAllPlayer:Boolean;
      
      private static var _ogreDefaulSpngInfo:ActionSpngInfo;
      
      private static var _peopleDefaultSpngInfo:ActionSpngInfo;
      
      public static var event:EventDispatcher = new EventDispatcher();
      
      public function DeffEquiptManager()
      {
         super();
      }
      
      public static function changeEquiptDisplay(param1:Boolean) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:UserModel = null;
         var _loc6_:PeopleModel = null;
         isDisplayDeffEquipt = param1;
         var _loc2_:Array = UserManager.getIDs();
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = uint(_loc2_[_loc3_]);
            _loc5_ = UserManager.getModel(_loc4_);
            if(_loc5_ is PeopleModel)
            {
               _loc6_ = _loc5_ as PeopleModel;
               changePeopleDisplay(_loc6_);
            }
            _loc3_++;
         }
         changePeopleDisplay(MainManager.actorModel);
         ServerBuffManager.instance.setDeffaultEquipt(param1);
      }
      
      public static function initEquiptDisplayType(param1:Boolean) : void
      {
         isDisplayDeffEquipt = param1;
      }
      
      private static function changePeopleDisplay(param1:PeopleModel) : void
      {
         var _loc2_:int = int(param1.info.roleType);
         if(_loc2_ >= 1 && _loc2_ <= Constant.MAX_ROLE_TYPE)
         {
            if(isDisplayDeffEquipt)
            {
               if(param1.info.ridedID == 0)
               {
                  param1.displayDeffEquipt();
               }
            }
            else
            {
               param1.displayReallyEquipt();
            }
         }
      }
      
      public static function hideAllPlayer(param1:Boolean) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:uint = 0;
         var _loc5_:UserModel = null;
         var _loc6_:PeopleModel = null;
         var _loc7_:SummonModel = null;
         isHideAllPlayer = param1;
         if(isHideAllPlayer)
         {
            _loc2_ = UserManager.getIDs();
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc4_ = uint(_loc2_[_loc3_]);
               _loc5_ = UserManager.getModel(_loc4_);
               if(_loc5_ is PeopleModel)
               {
                  _loc6_ = _loc5_ as PeopleModel;
                  DisplayUtil.removeForParent(_loc6_);
                  _loc7_ = SummonManager.getUserSummonModel(_loc4_);
                  if(_loc7_)
                  {
                     DisplayUtil.removeForParent(_loc7_);
                     _loc7_.destroy();
                  }
               }
               _loc3_++;
            }
         }
         else
         {
            SocketConnection.send(CommandID.MAP_PLAYERLIST);
         }
         event.dispatchEvent(new Event(Event.CHANGE));
      }
      
      public static function getOgreDefaultSpngInfo() : ActionSpngInfo
      {
         var _loc1_:BitmapData = null;
         var _loc2_:FrameInfo = null;
         var _loc3_:Vector.<FrameInfo> = null;
         var _loc4_:Dictionary = null;
         if(_ogreDefaulSpngInfo == null)
         {
            _ogreDefaulSpngInfo = new ActionSpngInfo();
            _loc1_ = new UI_SWF_DefaultOgreImg();
            _loc2_ = new FrameInfo();
            _loc2_.data = _loc1_;
            _loc2_.x = -_loc1_.width / 2;
            _loc2_.y = -_loc1_.height;
            _loc3_ = new Vector.<FrameInfo>();
            _loc3_.push(_loc2_);
            _loc4_ = new Dictionary();
            _loc4_[0] = _loc3_;
            _ogreDefaulSpngInfo.bmpMap = _loc4_;
         }
         return _ogreDefaulSpngInfo;
      }
      
      public static function getPeopleDefaultSpngInfo() : ActionSpngInfo
      {
         var _loc1_:BitmapData = null;
         var _loc2_:FrameInfo = null;
         var _loc3_:Vector.<FrameInfo> = null;
         var _loc4_:Dictionary = null;
         if(_peopleDefaultSpngInfo == null)
         {
            _peopleDefaultSpngInfo = new ActionSpngInfo();
            _loc1_ = new UI_SWF_DefaultPeopleImg();
            _loc2_ = new FrameInfo();
            _loc2_.x = -_loc1_.width / 2;
            _loc2_.y = -_loc1_.height;
            _loc2_.data = _loc1_;
            _loc3_ = new Vector.<FrameInfo>();
            _loc3_.push(_loc2_);
            _loc4_ = new Dictionary();
            _loc4_[0] = _loc3_;
            _peopleDefaultSpngInfo.bmpMap = _loc4_;
         }
         return _peopleDefaultSpngInfo;
      }
      
      public static function getChangeEquips(param1:uint, param2:uint) : Vector.<SingleEquipInfo>
      {
         return RoleEquipsXMLInfo.getEquips(param1,param2);
      }
   }
}

