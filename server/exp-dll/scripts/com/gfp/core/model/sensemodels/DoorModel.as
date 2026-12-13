package com.gfp.core.model.sensemodels
{
   import com.gfp.core.map.IMapConfigFun;
   import com.gfp.core.map.MapConfigUtil;
   import com.gfp.core.utils.Logger;
   import flash.events.MouseEvent;
   import org.taomee.utils.Utils;
   
   public class DoorModel extends InSightModel
   {
      
      private var _funcXML:XML;
      
      private var _movePos:String;
      
      public function DoorModel(param1:XML)
      {
         super(param1);
         this.funcSetup(param1);
      }
      
      override public function initView() : void
      {
         super.initView();
         _view.gotoAndStop(1);
      }
      
      private function funcSetup(param1:XML) : void
      {
         this._funcXML = param1.elements(MapConfigUtil.S_FUNCINFO)[0];
         this._movePos = String(this._funcXML.attribute(MapConfigUtil.A_MOVETO));
         this.initMouse();
      }
      
      private function initMouse() : void
      {
         mouseEnabled = true;
         buttonMode = true;
         _hasMouseClick = true;
         addEventListener(MouseEvent.CLICK,this.onClick);
         addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:IMapConfigFun = null;
         var _loc2_:Class = Utils.getClass(MapConfigUtil.funClassPath + "MapXML_MoveTo");
         if(_loc2_)
         {
            _loc3_ = new _loc2_() as IMapConfigFun;
            if(_loc3_)
            {
               _loc3_.exec(this,XML(this._movePos),null);
            }
         }
         else
         {
            Logger.error(this,"没有找到地图项对应的功能类");
         }
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:IMapConfigFun = null;
         var _loc2_:Class = Utils.getClass(MapConfigUtil.funClassPath + "MapXML_PlayAnimation");
         if(_loc2_)
         {
            _loc3_ = new _loc2_() as IMapConfigFun;
            if(_loc3_)
            {
               _loc3_.exec(this,XML(0),null);
            }
         }
         else
         {
            Logger.error(this,"没有找到地图项对应的功能类");
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         var _loc3_:IMapConfigFun = null;
         var _loc2_:Class = Utils.getClass(MapConfigUtil.funClassPath + "MapXML_StopAnimation");
         if(_loc2_)
         {
            _loc3_ = new _loc2_() as IMapConfigFun;
            if(_loc3_)
            {
               _loc3_.exec(this,XML(0),null);
            }
         }
         else
         {
            Logger.error(this,"没有找到地图项对应的功能类");
         }
      }
   }
}

