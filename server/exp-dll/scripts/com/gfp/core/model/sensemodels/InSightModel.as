package com.gfp.core.model.sensemodels
{
   import com.gfp.core.action.mouse.MouseProcess;
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.map.MapConfigUtil;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.utils.XMLUitl;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import org.taomee.manager.ToolTipManager;
   
   public class InSightModel extends SightModel
   {
      
      private static var mouseClickTarget:InSightModel;
      
      protected var _hasMouseClick:Boolean;
      
      protected var _hasMouseOver:Boolean;
      
      protected var _hasMouseOut:Boolean;
      
      protected var _hasMouseClickAndPlayOver:Boolean;
      
      protected var _mouseClickXMLList:XMLList;
      
      protected var _mouseOverXMLList:XMLList;
      
      protected var _mouseOutXMLList:XMLList;
      
      protected var _clickMoveAndActiveXMLList:XMLList;
      
      public function InSightModel(param1:XML)
      {
         super(param1);
      }
      
      override protected function initial() : void
      {
         super.initial();
         mouseEnabled = true;
         buttonMode = true;
         if(_configXML != null)
         {
            _info.tip = String(_configXML.attribute(MapConfigUtil.A_TIP));
            if(_info.tip != "")
            {
               ToolTipManager.add(this,_info.tip);
            }
            this.initMouse(_configXML.elements(MapConfigUtil.S_MOUSEEVENT)[0]);
         }
      }
      
      override protected function removeEvent() : void
      {
         super.removeEvent();
         ToolTipManager.remove(this);
         removeEventListener(MouseEvent.CLICK,this.onClick);
         removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         removeEventListener(MouseEvent.CLICK,this.onClickMoveAndActive);
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
         MapManager.removeEventListener(MapEvent.MAP_MOUSE_DOWN,this.onMapDown);
      }
      
      private function initMouse(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         this.initMouseClick(param1.elements(MapConfigUtil.T_MOUSE_CLICK)[0]);
         this.initMouseOver(param1.elements(MapConfigUtil.T_MOUSE_OVER)[0]);
         this.initMouseOut(param1.elements(MapConfigUtil.T_MOUSE_OUT)[0]);
         if(!this._hasMouseClick)
         {
            this.initClickMoveAndActive(param1.elements(MapConfigUtil.T_MOUSE_OUT_AND_PLAY_OVER)[0]);
         }
      }
      
      private function initMouseClick(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._mouseClickXMLList = param1.elements();
         if(this._mouseClickXMLList.length() == 0)
         {
            return;
         }
         this._hasMouseClick = true;
         addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function initMouseOver(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._mouseOverXMLList = param1.elements();
         if(this._mouseOverXMLList.length() == 0)
         {
            return;
         }
         this._hasMouseOver = true;
         addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
      }
      
      private function initMouseOut(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._mouseOutXMLList = param1.elements();
         if(this._mouseOutXMLList.length() == 0)
         {
            return;
         }
         this._hasMouseOut = true;
         addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      private function initClickMoveAndActive(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         this._clickMoveAndActiveXMLList = param1.elements();
         if(this._clickMoveAndActiveXMLList.length() == 0)
         {
            return;
         }
         _overHitPos = XMLUitl.toPoint(String(param1.attribute(MapConfigUtil.A_HITPOS)));
         if(_overHitPos.length == 0)
         {
            _overHitPos = pos;
         }
         _overHitArea = int(param1.attribute(MapConfigUtil.A_HITAREA));
         if(_overHitArea == 0)
         {
            _overHitArea = 50;
         }
         this._hasMouseClickAndPlayOver = true;
         addEventListener(MouseEvent.CLICK,this.onClickMoveAndActive);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         execConfigFunction(this._mouseClickXMLList);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         execConfigFunction(this._mouseOverXMLList);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         execConfigFunction(this._mouseOutXMLList);
      }
      
      private function onClickMoveAndActive(param1:MouseEvent) : void
      {
         mouseClickTarget = this;
         MapManager.addEventListener(MapEvent.MAP_MOUSE_DOWN,this.onMapDown);
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
         MouseProcess.execWalk(MainManager.actorModel,_overHitPos.clone());
      }
      
      override protected function onActorMove(param1:MoveEvent) : void
      {
         super.onActorMove(param1);
         if(mouseClickTarget == this)
         {
            if(Point.distance(param1.pos,_overHitPos) <= _overHitArea)
            {
               mouseClickTarget = null;
               MainManager.actorModel.removeEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
               execConfigFunction(this._clickMoveAndActiveXMLList);
            }
         }
      }
      
      private function onMapDown(param1:MapEvent) : void
      {
         mouseClickTarget = null;
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
         MapManager.removeEventListener(MapEvent.MAP_MOUSE_DOWN,this.onMapDown);
      }
   }
}

