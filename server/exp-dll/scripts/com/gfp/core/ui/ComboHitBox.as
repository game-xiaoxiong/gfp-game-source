package com.gfp.core.ui
{
   import com.gfp.core.manager.UIManager;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import org.taomee.motion.TTween;
   import org.taomee.motion.TweenEvent;
   import org.taomee.motion.easing.Quad;
   import org.taomee.utils.DisplayUtil;
   
   public class ComboHitBox extends Sprite
   {
      
      private var _bg:DisplayObject;
      
      private var _numSprite:Sprite;
      
      private var _tween:TTween;
      
      public function ComboHitBox()
      {
         super();
         mouseChildren = false;
         mouseEnabled = false;
         cacheAsBitmap = true;
         this._bg = UIManager.getBitmapDirect("UI_ExComboHitBG");
         this._bg.y = -30;
         this._bg.x = -120;
         addChild(this._bg);
      }
      
      public function showHits(param1:uint) : void
      {
         this.reset();
         this._numSprite = this.getNumSprite(param1);
         this._numSprite.x = -this._numSprite.width / 2;
         this._numSprite.y = -this._numSprite.height / 2;
         addChild(this._numSprite);
         this.alpha = 1;
         this._tween = new TTween(this);
         this._tween.addEventListener(TweenEvent.MOTION_FINISH,this.onFinish);
         this._tween.init({"alpha":0.8},{"alpha":Quad.easeOut},1000);
         this._tween.start();
      }
      
      private function onFinish(param1:TweenEvent) : void
      {
         this.hide();
      }
      
      private function getNumSprite(param1:uint) : Sprite
      {
         var _loc3_:DisplayObject = null;
         var _loc8_:String = null;
         var _loc2_:Number = 0;
         var _loc4_:Sprite = new Sprite();
         var _loc5_:String = param1.toString();
         var _loc6_:int = _loc5_.length;
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc8_ = _loc5_.charAt(_loc7_);
            _loc3_ = UIManager.getBitmapDirect("NumberEX_Crit_" + _loc8_);
            if(_loc3_)
            {
               _loc3_.cacheAsBitmap = true;
               _loc3_.x = _loc2_;
               _loc4_.addChild(_loc3_);
               _loc2_ += _loc3_.width - 20;
            }
            _loc7_++;
         }
         return _loc4_;
      }
      
      private function reset() : void
      {
         if(Boolean(this._tween) && this._tween.isPlaying)
         {
            this._tween.removeEventListener(TweenEvent.MOTION_FINISH,this.onFinish);
            this._tween.destroy();
            this._tween = null;
         }
         if(this._numSprite)
         {
            while(this._numSprite.numChildren > 0)
            {
               this._numSprite.removeChildAt(0);
            }
         }
         DisplayUtil.removeForParent(this._numSprite);
         this._numSprite = null;
      }
      
      public function hide() : void
      {
         DisplayUtil.removeForParent(this);
      }
      
      public function destroy() : void
      {
         cacheAsBitmap = false;
         this.reset();
         this.hide();
         DisplayUtil.removeForParent(this._bg);
         this._bg = null;
      }
   }
}

