package com.gfp.core.manager
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.InteractiveObject;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.media.Sound;
   import flash.utils.Dictionary;
   import org.taomee.filter.ColorFilter;
   import org.taomee.utils.Utils;
   
   public class UIManager
   {
      
      private static var _loader:Loader;
      
      private static var _globalUi:Object = {};
      
      private static var bitmapCache:Dictionary = new Dictionary();
      
      public function UIManager()
      {
         super();
      }
      
      public static function setup(param1:Loader) : void
      {
         _loader = param1;
      }
      
      public static function get loader() : Loader
      {
         return _loader;
      }
      
      public static function getClass(param1:String) : Class
      {
         return Utils.getClassFromLoader(param1,_loader);
      }
      
      public static function getDisplayObject(param1:String) : DisplayObject
      {
         return Utils.getDisplayObjectFromLoader(param1,_loader);
      }
      
      public static function getMovieClip(param1:String) : MovieClip
      {
         return Utils.getMovieClipFromLoader(param1,_loader);
      }
      
      public static function getSprite(param1:String) : Sprite
      {
         return Utils.getSpriteFromLoader(param1,_loader);
      }
      
      public static function getButton(param1:String) : SimpleButton
      {
         return Utils.getSimpleButtonFromLoader(param1,_loader);
      }
      
      public static function getBitmap(param1:String) : Bitmap
      {
         return new Bitmap(Utils.getBitmapDataFromLoader(param1,_loader,true));
      }
      
      public static function getBitmapDirect(param1:String) : Bitmap
      {
         var _loc2_:Class = null;
         var _loc3_:BitmapData = null;
         if(bitmapCache[param1])
         {
            return new Bitmap(bitmapCache[param1] as BitmapData);
         }
         _loc2_ = _loader.contentLoaderInfo.applicationDomain.getDefinition(param1) as Class;
         _loc3_ = new _loc2_();
         bitmapCache[param1] = _loc3_;
         return new Bitmap(_loc3_);
      }
      
      public static function getSound(param1:String) : Sound
      {
         return Utils.getSoundFromLoader(param1,_loader);
      }
      
      public static function hasDefinition(param1:String) : Boolean
      {
         return _loader.contentLoaderInfo.applicationDomain.hasDefinition(param1);
      }
      
      public static function setEnabled(param1:InteractiveObject, param2:Boolean) : void
      {
         param1.filters = param2 ? [] : [ColorFilter.setGrayscale()];
         param1.mouseEnabled = param2;
         if(param1 is MovieClip)
         {
            (param1 as MovieClip).mouseChildren = param2;
         }
      }
      
      public static function getGlobalUi(param1:String) : MovieClip
      {
         if(_globalUi[param1] == null)
         {
            _globalUi[param1] = getMovieClip(param1);
         }
         return _globalUi[param1];
      }
      
      public static function setButtonAsBitmap(param1:DisplayObjectContainer) : void
      {
         var _loc4_:DisplayObject = null;
         var _loc2_:int = param1.numChildren;
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1.getChildAt(_loc3_);
            if(_loc4_ is SimpleButton)
            {
               (_loc4_ as SimpleButton).upState.cacheAsBitmap = true;
            }
            else if(_loc4_ is DisplayObjectContainer)
            {
               setButtonAsBitmap(_loc4_ as DisplayObjectContainer);
            }
            else if(_loc4_ is Shape)
            {
               _loc4_.cacheAsBitmap = true;
            }
            _loc3_++;
         }
      }
   }
}

