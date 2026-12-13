package com.gfp.core.effect.skill
{
   import com.gfp.core.effect.BaseEffect;
   import flash.filters.GlowFilter;
   
   public class GlowEffect extends BaseEffect
   {
      
      private var _glowFilter:GlowFilter;
      
      private var _color:int;
      
      public function GlowEffect()
      {
         super();
      }
      
      override protected function doStart() : void
      {
         this._color = parseInt(_params.toString());
         this._glowFilter = new GlowFilter(this._color,1,10,10);
         var _loc1_:Array = _target.filters || [];
         _loc1_.push(this._glowFilter);
         _target.filters = _loc1_;
      }
      
      override public function destroy() : void
      {
         var _loc2_:* = 0;
         var _loc3_:GlowFilter = null;
         var _loc1_:Array = _target.filters || [];
         if(this._glowFilter)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc1_.length)
            {
               _loc3_ = _loc1_[_loc2_] as GlowFilter;
               if(_loc3_.color == this._glowFilter.color && _loc3_.alpha == this._glowFilter.alpha && _loc3_.blurX == this._glowFilter.blurX && _loc3_.blurY == this._glowFilter.blurY && _loc3_.inner == this._glowFilter.inner && _loc3_.knockout == this._glowFilter.knockout && _loc3_.quality == this._glowFilter.quality && _loc3_.strength == this._glowFilter.strength)
               {
                  _loc1_.splice(_loc2_,1);
                  _loc2_--;
               }
               _loc2_++;
            }
            _target.filters = _loc1_;
         }
         super.destroy();
      }
   }
}

