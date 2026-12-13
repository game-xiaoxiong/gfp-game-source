package com.gfp.core.model.sensemodels
{
   import com.gfp.core.CommandID;
   import com.gfp.core.buff.BuffInfo;
   import com.gfp.core.buff.IBuff;
   import com.gfp.core.buff.movie.IconBuff;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.info.SightInfo;
   import com.gfp.core.info.fight.BuffConfigInfo;
   import com.gfp.core.language.AppLanguageDefine;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.ui.alert.TextAlert;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import org.taomee.manager.ToolTipManager;
   
   public class FlowerModel extends SightModel
   {
      
      private var checkInt:uint;
      
      private var flowerPos:Point;
      
      public function FlowerModel(param1:XML, param2:SightInfo)
      {
         this.flowerPos = param2.defaultPos;
         super(param1);
         _info = param2;
         pos = _info.defaultPos;
         if(_info.tip != "")
         {
            ToolTipManager.add(this,_info.tip);
         }
      }
      
      override protected function initial() : void
      {
         super.initial();
         mouseEnabled = true;
         buttonMode = true;
         this.onCheckSidePeople();
      }
      
      override protected function addEvent() : void
      {
         super.addEvent();
         addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      override protected function removeEvent() : void
      {
         super.removeEvent();
         ToolTipManager.remove(this);
         removeEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(this.isActorInRect())
         {
            SocketConnection.send(CommandID.PICK_FLOWER);
         }
         else
         {
            TextAlert.show(AppLanguageDefine.ACQUISITION_CHARACTER_COLLECTION[1]);
         }
      }
      
      private function isActorInRect() : Boolean
      {
         var _loc1_:Rectangle = new Rectangle(pos.x - 200,pos.y - 200,400,400);
         var _loc2_:Number = MainManager.actorModel.x;
         var _loc3_:Number = MainManager.actorModel.y;
         return _loc1_.contains(_loc2_,_loc3_);
      }
      
      private function onCheckSidePeople() : void
      {
         var _loc2_:UserModel = null;
         var _loc3_:BuffConfigInfo = null;
         var _loc4_:BuffInfo = null;
         var _loc5_:IBuff = null;
         var _loc1_:Array = UserManager.getModels();
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_.info.userID != MainManager.actorID)
            {
               if(Point.distance(_loc2_.pos,this.flowerPos) < 200)
               {
                  _loc3_ = SkillXMLInfo.getBuffConfigInfo(93);
                  _loc4_ = new BuffInfo();
                  _loc4_.id = 93;
                  _loc4_.keyID = 93;
                  _loc4_.view = _loc3_.buffViewID;
                  _loc4_.layer = _loc3_.buffLayer;
                  _loc4_.align = _loc3_.buffAlign;
                  _loc4_.name = _loc3_.buffName;
                  _loc5_ = new IconBuff(_loc4_,false);
                  _loc2_.execBuff(_loc5_);
               }
            }
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

