package com.gfp.core.model.sensemodels
{
   import com.gfp.core.config.xml.MapXMLInfo;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.info.MapConfigInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.map.IMapConfigFun;
   import com.gfp.core.map.MapConfigUtil;
   import com.gfp.core.utils.Logger;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import org.taomee.utils.Utils;
   
   public class TeleporterModel extends InSightModel
   {
      
      private var _funcXML:XML;
      
      private var _movePos:String;
      
      private var _mapTo:String;
      
      private var _toMapId:int;
      
      private var _color:ColorTransform;
      
      public function TeleporterModel(param1:XML)
      {
         super(param1);
         this._color = new ColorTransform();
         this.funcSetup(param1);
         nickText = "";
      }
      
      private function funcSetup(param1:XML) : void
      {
         this._funcXML = param1.elements(MapConfigUtil.S_FUNCINFO)[0];
         this._mapTo = String(this._funcXML.attribute(MapConfigUtil.A_MAPTO));
         if(this.mapTo.indexOf(",") != -1)
         {
            this._toMapId = this.mapTo.split(",")[0];
         }
         else
         {
            this._toMapId = int(this.mapTo);
         }
         if(_info.tip != null && _info.tip != "")
         {
            this.initMouse();
         }
         this.initTeleport();
         this.initTeleportColor();
      }
      
      override protected function removeEvent() : void
      {
         super.removeEvent();
         removeEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function initMouse() : void
      {
         mouseEnabled = true;
         buttonMode = true;
         _hasMouseClick = true;
         addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:IMapConfigFun = null;
         var _loc4_:String = null;
         var _loc2_:Class = Utils.getClass(MapConfigUtil.funClassPath + "MapXML_MoveTo");
         if(_loc2_)
         {
            _loc3_ = new _loc2_() as IMapConfigFun;
            if(_loc3_)
            {
               _loc4_ = pos.x.toString() + "," + pos.y.toString();
               _loc3_.exec(this,XML(_loc4_),null);
            }
         }
         else
         {
            Logger.error(this,"没有找到地图项对应的功能类");
         }
      }
      
      private function initTeleport() : void
      {
         _overHitArea = OUT_HIT_AREA;
         _hasPlayOver = true;
         _overHitPos = pos;
      }
      
      private function initTeleportColor() : void
      {
         var _loc1_:MapConfigInfo = MapXMLInfo.getMapInfoById(this._toMapId);
         var _loc2_:int = _loc1_ != null ? int(_loc1_.lvRestrict) : 0;
         if(MainManager.actorInfo.lv < _loc2_)
         {
            this._color.color = 16711782;
            this.transform.colorTransform = this._color;
         }
         else
         {
            this.transform.colorTransform = new ColorTransform();
         }
      }
      
      override protected function onActorMove(param1:MoveEvent) : void
      {
         var _loc2_:Class = null;
         var _loc3_:IMapConfigFun = null;
         if(_hasPlayOver)
         {
            if(!_isActorHitOver)
            {
               if(Point.distance(MainManager.actorModel.pos,_overHitPos) <= _overHitArea && visible)
               {
                  _isActorHitOver = true;
                  if(this._mapTo.split(",").length == 3)
                  {
                     _loc2_ = Utils.getClass(MapConfigUtil.funClassPath + "MapXML_GotoTradeMap");
                  }
                  else
                  {
                     _loc2_ = Utils.getClass(MapConfigUtil.funClassPath + "MapXML_GotoMap");
                  }
                  if(_loc2_)
                  {
                     _loc3_ = new _loc2_() as IMapConfigFun;
                     if(_loc3_)
                     {
                        _loc3_.exec(this,XML(this._mapTo),null);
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
      
      public function get mapTo() : String
      {
         return this._mapTo;
      }
      
      public function get toMapId() : int
      {
         return this._toMapId;
      }
   }
}

