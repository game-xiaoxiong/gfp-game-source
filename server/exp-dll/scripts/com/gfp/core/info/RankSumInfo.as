package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class RankSumInfo extends RankInfo
   {
      
      private var _sumType:int;
      
      private var _value:int;
      
      public function RankSumInfo(param1:IDataInput = null)
      {
         super(param1);
      }
      
      public function get sumType() : int
      {
         return this._sumType;
      }
      
      public function set sumType(param1:int) : void
      {
         this._sumType = param1;
      }
      
      public function get value() : int
      {
         return this._value;
      }
      
      public function set value(param1:int) : void
      {
         this._value = param1;
      }
   }
}

