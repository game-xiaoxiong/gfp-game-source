package com.gfp.core.buff.movie
{
   import com.gfp.core.buff.BaseBuff;
   import com.gfp.core.buff.BuffInfo;
   import com.gfp.core.model.IActionSprite;
   
   public class FlashBuff extends BaseBuff
   {
      
      private var _isAdd:Boolean;
      
      public function FlashBuff(param1:BuffInfo, param2:Boolean = true)
      {
         super(param1,param2);
      }
      
      override public function destroy() : void
      {
         _target.alpha = 1;
         super.destroy();
      }
      
      override public function execute(param1:IActionSprite) : void
      {
         super.execute(param1);
      }
      
      override protected function update() : void
      {
         super.update();
         if(this._isAdd)
         {
            _target.alpha += 0.1;
         }
         else
         {
            _target.alpha -= 0.05;
         }
         if(_target.alpha <= 0.5)
         {
            this._isAdd = true;
            _target.alpha = 0.55;
         }
         if(_target.alpha >= 1)
         {
            this._isAdd = false;
            _target.alpha = 0.98;
         }
      }
   }
}

