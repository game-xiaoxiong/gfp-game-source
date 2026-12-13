package com.gfp.core.player
{
   import com.gfp.core.cache.ActionSpngInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.manager.DeffEquiptManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.model.SpriteModel;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.SpriteType;
   import flash.events.Event;
   import org.taomee.player.data.FrameInfo;
   
   public class SinNpcPlayer extends BaseBitmapPlayer
   {
      
      private var _roleID:uint;
      
      public function SinNpcPlayer(param1:uint = 0, param2:uint = 0)
      {
         super(param1);
         this._roleID = param2;
      }
      
      public function changeRoleID(param1:uint) : void
      {
         this._roleID = param1;
      }
      
      public function init(param1:uint, param2:uint = 0, param3:uint = 0) : void
      {
         var _loc4_:String = RoleXMLInfo.getRoleActionPath(param1,this._roleID);
         if(_loc4_ == _url && _actionID == param1 && repeatCount == param2 && this.duration == param3 && !RoleXMLInfo.isRide(this._roleID))
         {
            return;
         }
         _actionID = param1;
         this.repeatCount = param2;
         this.duration = param3;
         setRes(_loc4_);
         if(param3 > 0 && param3 < MainManager.timeRate)
         {
            currentFrame = 1;
         }
      }
      
      override public function setDefault() : void
      {
         if(SpriteModel.getSpriteType(this._roleID) == SpriteType.OGRE)
         {
            setSheets(DeffEquiptManager.getOgreDefaultSpngInfo().bmpMap[0]);
            play();
         }
      }
      
      override protected function updateInfo(param1:ActionSpngInfo) : void
      {
         var _loc2_:Vector.<FrameInfo> = null;
         var _loc3_:Vector.<FrameInfo> = null;
         super.updateInfo(param1);
         if(_info)
         {
            ++_info.count;
            if(_info.bmpMap == null)
            {
               Logger.error(this,"人物::" + _info.url + "资源出错！");
               return;
            }
            if(_info.bmpMap.hasOwnProperty(_actionID.toString()))
            {
               _loc2_ = _info.bmpMap[_actionID];
            }
            else
            {
               for each(_loc3_ in _info.bmpMap)
               {
                  if(_loc3_ != null)
                  {
                     _loc2_ = _loc3_;
                     break;
                  }
               }
            }
            setSheets(_loc2_);
         }
         play();
         dispatchEvent(new Event(Event.COMPLETE));
      }
      
      override protected function onLoadError(param1:String) : void
      {
         super.onLoadError(param1);
         Logger.error(this,"缺少怪物资源：" + param1);
      }
      
      public function get roleID() : uint
      {
         return this._roleID;
      }
   }
}

