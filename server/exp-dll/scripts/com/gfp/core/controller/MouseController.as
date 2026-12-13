package com.gfp.core.controller
{
   import com.gfp.core.action.mouse.MouseProcess;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.manager.FocusManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.ui.ItemInfoTip;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import org.taomee.utils.MovieClipUtil;
   
   public class MouseController
   {
      
      private static var _instance:MouseController;
      
      private var _mouseTxt:TextField;
      
      public function MouseController()
      {
         super();
         if(!ClientConfig.isRelease())
         {
            LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMove);
            this.showMouseXY();
         }
      }
      
      public static function get instance() : MouseController
      {
         if(_instance == null)
         {
            _instance = new MouseController();
         }
         return _instance;
      }
      
      public static function destroy() : void
      {
         if(_instance)
         {
            _instance.clear();
            _instance = null;
         }
      }
      
      public function init() : void
      {
         if(MapManager.currentMap)
         {
            MapManager.currentMap.groundLevel.doubleClickEnabled = true;
            MapManager.currentMap.groundLevel.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
            MapManager.currentMap.groundLevel.addEventListener(MouseEvent.DOUBLE_CLICK,this.onMouseDown);
         }
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_DOWN,this.onStageDown);
      }
      
      private function onStageDown(param1:MouseEvent) : void
      {
         ItemInfoTip.hide();
      }
      
      public function clear() : void
      {
         if(MapManager.currentMap)
         {
            MapManager.currentMap.groundLevel.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDown);
            MapManager.currentMap.groundLevel.removeEventListener(MouseEvent.DOUBLE_CLICK,this.onMouseDown);
         }
      }
      
      private function onMouseDown(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:MovieClip = null;
         FocusManager.setDefaultFocus();
         _loc2_ = new Point(param1.currentTarget.mouseX,param1.currentTarget.mouseY);
         if(MapManager.currentMap == null || MapManager.currentMap.isBlock(_loc2_))
         {
            return;
         }
         if(param1.type == MouseEvent.MOUSE_DOWN)
         {
            MouseProcess.execWalk(MainManager.actorModel,_loc2_);
         }
         else if(param1.type == MouseEvent.DOUBLE_CLICK)
         {
            MouseProcess.execRun(MainManager.actorModel,_loc2_);
         }
         _loc3_ = UIManager.getMovieClip("Effect_MouseDown");
         _loc3_.mouseEnabled = false;
         _loc3_.mouseChildren = false;
         MovieClipUtil.playEndAndRemove(_loc3_);
         _loc3_.x = _loc2_.x;
         _loc3_.y = _loc2_.y;
         MapManager.currentMap.root.addChild(_loc3_);
         MapManager.dispatchEvent(new MapEvent(MapEvent.MAP_MOUSE_DOWN,MapManager.currentMap));
      }
      
      private function showMouseXY() : void
      {
         if(this._mouseTxt == null)
         {
            this._mouseTxt = new TextField();
            this._mouseTxt.autoSize = TextFieldAutoSize.LEFT;
            this._mouseTxt.mouseEnabled = false;
            this._mouseTxt.background = true;
            LayerManager.stage.addChild(this._mouseTxt);
         }
      }
      
      private function upDateTxt() : void
      {
         var _loc1_:int = LayerManager.stage.mouseX;
         var _loc2_:int = LayerManager.stage.mouseY;
         this._mouseTxt.x = _loc1_ + 15;
         this._mouseTxt.y = _loc2_ + 10;
         if(MapManager.currentMap)
         {
            _loc1_ += MapManager.currentMap.camera.viewArea.x;
            _loc2_ += MapManager.currentMap.camera.viewArea.y;
         }
         this._mouseTxt.text = MainManager.actorInfo.mapID.toString() + " / " + _loc1_.toString() + "," + _loc2_.toString() + "(" + LayerManager.stage.mouseX + "," + LayerManager.stage.mouseY + ")";
      }
      
      private function onMouseMove(param1:MouseEvent) : void
      {
         this.upDateTxt();
      }
   }
}

