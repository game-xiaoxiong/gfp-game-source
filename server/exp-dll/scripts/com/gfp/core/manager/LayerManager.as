package com.gfp.core.manager
{
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.geom.Point;
   
   public class LayerManager
   {
      
      private static var _root:Sprite;
      
      private static var _stage:Stage;
      
      private static var _gameLevel:Sprite;
      
      private static var _topLevel:Sprite;
      
      private static var _alertLevel:Sprite;
      
      private static var _uiLevel:Sprite;
      
      private static var _toolsLevel:Sprite;
      
      private static var _toolUiLevel:Sprite;
      
      private static var _mapLevel:Sprite;
      
      public static const MAX_WIDTH:int = 1200;
      
      public static const MIN_WIDTH:int = 960;
      
      public static const MAX_HEIGHT:int = 660;
      
      public static const MIN_HEIGHT:int = 560;
      
      public static var stageWidth:int = 960;
      
      public static var stageHeight:int = 560;
      
      public function LayerManager()
      {
         super();
      }
      
      public static function setup(param1:Sprite) : void
      {
         if(param1.hasOwnProperty("clientWidth"))
         {
            stageWidth = int(param1["clientWidth"]);
         }
         else if(stage)
         {
            stageWidth = stage.stageWidth;
         }
         if(param1.hasOwnProperty("clientHeight"))
         {
            stageHeight = int(param1["clientHeight"]);
         }
         else if(stage)
         {
            stageHeight = stage.stageHeight;
         }
         _root = param1;
         _stage = _root.stage;
         _mapLevel = new Sprite();
         _mapLevel.mouseEnabled = false;
         _mapLevel.name = "mapLevel";
         _root.addChild(_mapLevel);
         _toolUiLevel = new Sprite();
         _toolUiLevel.mouseEnabled = false;
         _toolUiLevel.name = "toolUiLevel";
         _root.addChild(_toolUiLevel);
         _uiLevel = new Sprite();
         _uiLevel.mouseEnabled = false;
         _uiLevel.name = "uiLevel";
         _root.addChild(_uiLevel);
         _toolsLevel = new Sprite();
         _toolsLevel.mouseEnabled = false;
         _toolsLevel.name = "toolsLevel";
         _root.addChild(_toolsLevel);
         _gameLevel = new Sprite();
         _gameLevel.mouseEnabled = false;
         _gameLevel.name = "gameLevel";
         _root.addChild(_gameLevel);
         _topLevel = new Sprite();
         _topLevel.mouseEnabled = false;
         _topLevel.name = "topLevel";
         _root.addChild(_topLevel);
         _alertLevel = new Sprite();
         _alertLevel.mouseEnabled = false;
         _alertLevel.name = "alertLevel";
         _root.addChild(_alertLevel);
      }
      
      public static function get root() : Sprite
      {
         return _root;
      }
      
      public static function get stage() : Stage
      {
         return _stage;
      }
      
      public static function removeRoot() : void
      {
         _stage.removeChild(_root);
      }
      
      public static function addRoot() : void
      {
         _stage.addChildAt(_root,0);
      }
      
      public static function get mapLevel() : Sprite
      {
         return _mapLevel;
      }
      
      public static function get uiLevel() : Sprite
      {
         return _uiLevel;
      }
      
      public static function get toolsLevel() : Sprite
      {
         return _toolsLevel;
      }
      
      public static function get gameLevel() : Sprite
      {
         return _gameLevel;
      }
      
      public static function get topLevel() : Sprite
      {
         return _topLevel;
      }
      
      public static function get alertLevel() : Sprite
      {
         return _alertLevel;
      }
      
      public static function get stageCenterPoint() : Point
      {
         return new Point(stageWidth / 2,stageHeight / 2);
      }
      
      public static function openMouseEvent() : void
      {
         _mapLevel.mouseChildren = true;
         _uiLevel.mouseChildren = true;
         _toolsLevel.mouseChildren = true;
         _gameLevel.mouseChildren = true;
         _topLevel.mouseChildren = true;
         _toolUiLevel.mouseChildren = true;
      }
      
      public static function closeMouseEvent(param1:Boolean = false, param2:Boolean = true) : void
      {
         _mapLevel.mouseChildren = false;
         _uiLevel.mouseChildren = false;
         if(param2)
         {
            _toolsLevel.mouseChildren = false;
         }
         _gameLevel.mouseChildren = false;
         if(param1)
         {
            _topLevel.mouseChildren = false;
         }
         _toolUiLevel.mouseChildren = false;
      }
      
      public static function get toolUiLevel() : Sprite
      {
         return _toolUiLevel;
      }
   }
}

