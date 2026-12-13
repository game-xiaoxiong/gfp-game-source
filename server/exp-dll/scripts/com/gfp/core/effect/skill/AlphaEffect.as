package com.gfp.core.effect.skill
{
   import com.gfp.core.effect.BaseEffect;
   
   public class AlphaEffect extends BaseEffect
   {
      
      private var _alpha:Number;
      
      private var _preAlpha:Number;
      
      public function AlphaEffect()
      {
         super();
      }
      
      override protected function doStart() : void
      {
         this._preAlpha = _target.alpha;
         this._alpha = parseInt(_params.toString()) / 100;
         _target.alpha = this._alpha;
      }
      
      override public function destroy() : void
      {
         _target.alpha = this._preAlpha;
         super.destroy();
      }
   }
}

