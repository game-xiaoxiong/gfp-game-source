package com.gfp.core.utils
{
   import com.gfp.core.manager.UIManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class UINumberUtil
   {
      
      private static const NUMBER_W:uint = 15;
      
      public function UINumberUtil()
      {
         super();
      }
      
      public static function init(param1:uint, param2:String = "", param3:uint = 14) : Sprite
      {
         var _loc7_:String = null;
         var _loc8_:Sprite = null;
         var _loc9_:DisplayObject = null;
         var _loc4_:Sprite = new Sprite();
         var _loc5_:String = param1.toString();
         param2 = param2 == "" ? "Number_Get_" : param2;
         var _loc6_:uint = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc7_ = _loc5_.charAt(_loc6_);
            _loc8_ = UIManager.getSprite(param2 + _loc7_);
            _loc9_ = _loc8_.getChildAt(0);
            _loc9_.x = (NUMBER_W - _loc9_.width) * 0.5;
            _loc8_.x = param3 * _loc6_;
            _loc4_.addChild(_loc8_);
            _loc6_++;
         }
         return _loc4_;
      }
      
      public static function initFormat(param1:uint, param2:String = "", param3:uint = 14) : Sprite
      {
         var _loc4_:Sprite = null;
         var _loc7_:String = null;
         var _loc8_:MovieClip = null;
         if(param2 == "")
         {
            param2 = "Number_Collection";
         }
         _loc4_ = new Sprite();
         var _loc5_:String = param1.toString();
         var _loc6_:uint = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc7_ = _loc5_.charAt(_loc6_);
            _loc8_ = UIManager.getMovieClip(param2);
            _loc8_.x = param3 * _loc6_;
            _loc8_.gotoAndStop(uint(_loc7_) + 1);
            _loc4_.addChild(_loc8_);
            _loc6_++;
         }
         return _loc4_;
      }
      
      public static function formatSpriteNumber(param1:int, param2:int, param3:Sprite) : void
      {
         var _loc4_:int = NumberUtil.getIntDigit(param1);
         var _loc5_:int = 0;
         while(_loc5_ < param2 - _loc4_)
         {
            param3["mc" + _loc5_].visible = false;
            _loc5_++;
         }
         _loc5_ = param2 - _loc4_;
         while(_loc5_ < param2)
         {
            param3["mc" + _loc5_].visible = true;
            param3["mc" + _loc5_].gotoAndStop(int(param1 * Math.pow(0.1,_loc5_ + _loc4_ - param2)) % 10 + 1);
            _loc5_++;
         }
      }
   }
}

