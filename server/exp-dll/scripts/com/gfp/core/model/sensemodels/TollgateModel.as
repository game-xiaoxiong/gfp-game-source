package com.gfp.core.model.sensemodels
{
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.info.SightInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.map.IMapConfigFun;
   import com.gfp.core.map.MapConfigUtil;
   import com.gfp.core.utils.Logger;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import org.taomee.manager.ToolTipManager;
   import org.taomee.utils.Utils;
   
   public class TollgateModel extends InSightModel
   {
      
      private var _tollgateTo:int;
      
      private var _color:ColorTransform = new ColorTransform();
      
      public function TollgateModel(param1:int)
      {
         super(null);
         this.setTollgateId(param1);
      }
      
      public function setTollgateId(param1:int) : void
      {
         this._tollgateTo = param1;
         _info = new SightInfo();
         _info.src = "102";
         _info.meterialSrc = "102";
         _info.meterialType = MapConfigUtil.A_SEQCODE;
         pos = TollgateXMLInfo.getTollagtePointByTollgateID(param1);
         _info.id = TollgateXMLInfo.getMapInstanceId(param1);
         this.funcSetup();
         nickText = "";
      }
      
      private function funcSetup() : void
      {
         this.initMouse();
         this.initTollgateEnter();
         this.initTollgateLevelColor();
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
         ToolTipManager.add(this,TollgateXMLInfo.getName(this._tollgateTo));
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
            Logger.error(this,CoreLanguageDefine.TOLLGATEMODEL_CHARACTER_COLLECTION[0]);
         }
      }
      
      public function initTollgateEnter() : void
      {
         _overHitArea = 50;
         _hasPlayOver = true;
         _overHitPos = pos;
      }
      
      private function initTollgateLevelColor() : void
      {
         if(parseInt(info.meterialSrc) == 101 || parseInt(info.meterialSrc) == 102)
         {
            if(TollgateXMLInfo.isUserLvEnough(this.tollgateTo))
            {
               this.transform.colorTransform = new ColorTransform();
            }
            else
            {
               this._color.color = 16711782;
               this.transform.colorTransform = this._color;
            }
         }
      }
      
      public function get tollgateTo() : int
      {
         return this._tollgateTo;
      }
      
      override protected function onActorMove(param1:MoveEvent) : void
      {
         if(_hasPlayOver)
         {
            if(!_isActorHitOver)
            {
               if(Point.distance(MainManager.actorModel.pos,_overHitPos) <= _overHitArea)
               {
                  _isActorHitOver = true;
                  this.enterTollgate();
               }
            }
            else if(Point.distance(MainManager.actorModel.pos,_overHitPos) > _overHitArea)
            {
               AlertManager.closeCurrentAlert();
               _isActorHitOver = false;
            }
         }
      }
      
      private function enterTollgate() : void
      {
         var _loc2_:IMapConfigFun = null;
         var _loc1_:Class = Utils.getClass(MapConfigUtil.funClassPath + "MapXML_EnterTollgate");
         if(_loc1_)
         {
            _loc2_ = new _loc1_() as IMapConfigFun;
            if(_loc2_)
            {
               _loc2_.exec(this,XML(this._tollgateTo),null);
            }
         }
         else
         {
            Logger.error(this,CoreLanguageDefine.TOLLGATEMODEL_CHARACTER_COLLECTION[1]);
         }
      }
   }
}

