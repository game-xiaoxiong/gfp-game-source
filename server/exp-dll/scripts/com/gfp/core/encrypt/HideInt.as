package com.gfp.core.encrypt
{
   public class HideInt
   {
      
      protected var _offset:int;
      
      protected var _value:int;
      
      protected var _originalValue:int;
      
      public function HideInt(param1:int)
      {
         super();
         this.setValue(param1);
      }
      
      public function get value() : int
      {
         return this._value ^ this._offset;
      }
      
      public function set value(param1:int) : void
      {
         if(this._originalValue == param1)
         {
            return;
         }
         this.setValue(param1);
      }
      
      protected function setValue(param1:int) : void
      {
         this._originalValue = param1;
         this._offset = Math.random() * 4294967295;
         this._value = param1 ^ this._offset;
      }
   }
}

