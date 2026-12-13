package com.gfp.core.utils
{
   import flash.filters.BitmapFilter;
   import flash.filters.BitmapFilterQuality;
   import flash.filters.DropShadowFilter;
   import flash.filters.GlowFilter;
   import org.taomee.filter.ColorFilter;
   
   public class FilterUtil
   {
      
      public static const SUMMON_NICK_FILTER:Array = [new GlowFilter(6697728,1,3,3,1000)];
      
      public static const ADVANCED_NICK_FILTER:Array = [new GlowFilter(255,1,1.5,1.5,10)];
      
      public static const VIP_NICK_FILTER:Array = [new GlowFilter(6367493,1,1.5,1.5,10)];
      
      public static const MOUSE_OVER_FILTER:Array = [new GlowFilter(13369395,1,3,3,5)];
      
      public static const DISPLAYOBJECT_FLASH_FILTER:Array = [new GlowFilter(16737792,1,10,10,5)];
      
      public static const CHAT_CHANNEL_SELECT_FILTER:Array = [new GlowFilter(16737792,1,7,7,5)];
      
      public static const LIGHT_YELLOW:Array = [new GlowFilter(16776960,1,12,12,8,1)];
      
      public static const GRAY_FILTER:Array = [ColorFilter.setGrayscale()];
      
      public static const FILTER_SHADOW_TEXT:BitmapFilter = new DropShadowFilter(1,45,0,0.6,0,0,5,BitmapFilterQuality.HIGH);
      
      public static const FILTER_SHADOW_TEXT2:BitmapFilter = new DropShadowFilter(1,225,0,0.4,0,0,5,BitmapFilterQuality.HIGH);
      
      public static const FILTER_SHADOW_TEXT3:BitmapFilter = new DropShadowFilter(1,45,16777215,0.6,0,0,5,BitmapFilterQuality.HIGH);
      
      public static const FILTER_SHADOW_TEXT4:BitmapFilter = new DropShadowFilter(1,225,16777215,0.4,0,0,5,BitmapFilterQuality.HIGH);
      
      public function FilterUtil()
      {
         super();
      }
      
      public static function getDropShadowBoader(param1:Number = 1, param2:uint = 0, param3:Number = 1, param4:Number = 0.5, param5:Number = 1, param6:int = 1) : Array
      {
         var _loc9_:int = 0;
         var _loc10_:DropShadowFilter = null;
         var _loc7_:Array = [45,135,225,315];
         var _loc8_:Array = [];
         for each(_loc9_ in _loc7_)
         {
            _loc10_ = new DropShadowFilter(param1,_loc9_,param2,param3,param4,param4,param5,param6);
            _loc8_.push(_loc10_);
         }
         return _loc8_;
      }
   }
}

