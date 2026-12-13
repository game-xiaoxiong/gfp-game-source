package com.gfp.core.ui
{
   import com.gfp.core.player.NumSprite;
   
   public class NumExtenalUIPanel extends ExtenalUIPanel
   {
      
      private var _num:int;
      
      private var _numSprite:NumSprite;
      
      public function NumExtenalUIPanel(param1:String, param2:int = 0, param3:int = 0, param4:int = 0)
      {
         super(param1,param2,param3,param4);
      }
      
      override protected function initUI() : void
      {
         super.initUI();
         this._numSprite = new NumSprite(_ui);
         this._numSprite.value = this._num;
      }
      
      public function set num(param1:int) : void
      {
         this._num = param1;
         if(this._numSprite)
         {
            this._numSprite.value = param1;
         }
      }
      
      public function get num() : int
      {
         return this._num;
      }
   }
}

