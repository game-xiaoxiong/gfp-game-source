package com.gfp.core.model.sensemodels
{
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.map.IMapConfigFun;
   import com.gfp.core.map.MapConfigUtil;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.SpriteType;
   import flash.events.Event;
   import flash.geom.Point;
   import org.taomee.utils.Utils;
   
   public class StageTeleportModel extends SightModel
   {
      
      private var _funcXML:XML;
      
      private var _movePos:String;
      
      private var _stageTo:String;
      
      public function StageTeleportModel(param1:XML)
      {
         super(param1);
         this.funcSetup(param1);
         _spriteType = SpriteType.TELEPORTER;
         nickText = "";
      }
      
      public function get stageTo() : String
      {
         return this._stageTo;
      }
      
      override protected function removeEvent() : void
      {
         super.removeEvent();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
      }
      
      override protected function onAddedToStage(param1:Event) : void
      {
         super.onAddedToStage(param1);
      }
      
      override protected function onRemoveToStage(param1:Event) : void
      {
         super.onRemoveToStage(param1);
      }
      
      private function funcSetup(param1:XML) : void
      {
         this._funcXML = param1.elements(MapConfigUtil.S_FUNCINFO)[0];
         this._stageTo = String(this._funcXML.attribute(MapConfigUtil.A_STAGETO));
         this.initTeleport();
      }
      
      private function initTeleport() : void
      {
         _overHitArea = 50;
         _hasPlayOver = true;
         _overHitPos = pos;
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
      }
      
      override protected function onActorMove(param1:MoveEvent) : void
      {
         var _loc2_:Class = null;
         var _loc3_:IMapConfigFun = null;
         if(_hasPlayOver)
         {
            if(!_isActorHitOver)
            {
               if(Point.distance(MainManager.actorModel.pos,_overHitPos) <= _overHitArea)
               {
                  _isActorHitOver = true;
                  _loc2_ = Utils.getClass(MapConfigUtil.funClassPath + "MapXML_GotoStage");
                  if(_loc2_)
                  {
                     _loc3_ = new _loc2_() as IMapConfigFun;
                     if(_loc3_)
                     {
                        _loc3_.exec(this,this._funcXML,null);
                     }
                  }
                  else
                  {
                     Logger.error(this,"没有找到地图XML配置表中对应的功能类");
                  }
               }
            }
         }
      }
   }
}

