package com.gfp.core.model
{
   import com.gfp.core.manager.SightManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.sensemodels.SightModel;
   import com.gfp.core.ui.FightBloodBar;
   import com.gfp.core.utils.TextFormatUtil;
   import flash.display.DisplayObjectContainer;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import org.taomee.utils.DisplayUtil;
   
   public class CustomSightModel extends EventDispatcher
   {
      
      private var _callBack:Function;
      
      private var _sightModel:SightModel;
      
      private var _pos:Point;
      
      private var _name:String = "";
      
      private var _txtOff:Point;
      
      private var _roleType:uint;
      
      private var _id:int;
      
      public function CustomSightModel(param1:Function = null)
      {
         super();
         this._callBack = param1;
      }
      
      public function show(param1:DisplayObjectContainer = null) : void
      {
         var _loc2_:String = "<node id=\"{0}\" pos=\"{1}\" txtOff=\"{2}\"><materialInfo type=\"2\" src=\"{3}\"/></node>";
         if(this._txtOff == null)
         {
            this._txtOff = new Point();
         }
         var _loc3_:String = TextFormatUtil.substitute(_loc2_,this._roleType.toString(),this._pos.x + "," + this._pos.y,this._txtOff.x + "," + this._txtOff.y,this._roleType.toString());
         this.clear();
         this._sightModel = new SightModel(XML(_loc3_));
         this._sightModel.mouseEnabled = true;
         this._sightModel.buttonMode = true;
         this._sightModel.nickText = this._name;
         this._sightModel.initView();
         if(param1)
         {
            param1.addChild(this._sightModel);
         }
         else if(MapManager.currentMap)
         {
            SightManager.add(this._sightModel);
            MapManager.currentMap.contentLevel.addChild(this._sightModel);
         }
         this._sightModel.addEventListener(MouseEvent.CLICK,this.onClickHandler);
      }
      
      public function addEvent(param1:String, param2:Function) : void
      {
         if(this._sightModel)
         {
            this._sightModel.addEventListener(param1,param2);
         }
      }
      
      public function removeEvent(param1:String, param2:Function) : void
      {
         if(this._sightModel)
         {
            this._sightModel.removeEventListener(param1,param2);
         }
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function set id(param1:int) : void
      {
         this._id = param1;
      }
      
      public function addBloodBar(param1:FightBloodBar) : void
      {
         if(this._sightModel)
         {
            param1.x = -param1.width / 2;
            param1.y = -this._sightModel.height;
            this._sightModel.addChild(param1);
         }
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         if(this._callBack != null)
         {
            this._callBack();
         }
         dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      public function set pos(param1:Point) : void
      {
         this._pos = param1;
      }
      
      public function get pos() : Point
      {
         return this._pos;
      }
      
      public function set modelName(param1:String) : void
      {
         this._name = param1;
      }
      
      public function set txtOff(param1:Point) : void
      {
         this._txtOff = param1;
      }
      
      public function get roleType() : uint
      {
         return this._roleType;
      }
      
      public function set roleType(param1:uint) : void
      {
         this._roleType = param1;
      }
      
      private function clear() : void
      {
         if(this._sightModel)
         {
            this._sightModel.removeEventListener(MouseEvent.CLICK,this.onClickHandler);
            SightManager.remove(this._sightModel);
            DisplayUtil.removeForParent(this._sightModel);
            this._sightModel = null;
         }
      }
      
      public function destroy() : void
      {
         this.clear();
      }
   }
}

