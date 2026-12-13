package com.gfp.core.buff
{
   import com.gfp.core.model.IActionSprite;
   
   public class BaseBuff implements IBuff
   {
      
      protected var _isNet:Boolean = true;
      
      protected var _duration:int;
      
      protected var _time:int;
      
      protected var _position:Number;
      
      protected var _info:BuffInfo;
      
      protected var _target:IActionSprite;
      
      public function BaseBuff(param1:BuffInfo, param2:Boolean = true)
      {
         super();
         this._info = param1;
         this._isNet = param2;
         this._duration = this._info.duration;
      }
      
      public function destroy() : void
      {
         this._info = null;
         this._target = null;
      }
      
      public function get id() : uint
      {
         return this._info.id;
      }
      
      public function get info() : BuffInfo
      {
         return this._info;
      }
      
      public function get isNet() : Boolean
      {
         return false;
      }
      
      public function set isNet(param1:Boolean) : void
      {
      }
      
      public function execute(param1:IActionSprite) : void
      {
         this._target = param1;
         this._info.layer = Math.min(this._info.layer,this._target.sprite.numChildren);
      }
      
      public function setInterval(param1:int) : Boolean
      {
         if(this._duration == 0)
         {
            return false;
         }
         this._time += param1;
         if(this._time >= this._duration)
         {
            this._time = this._duration;
            return true;
         }
         this.update();
         return false;
      }
      
      protected function update() : void
      {
         this._position = this._time / this._duration;
      }
      
      public function hide() : void
      {
      }
      
      public function show() : void
      {
      }
   }
}

