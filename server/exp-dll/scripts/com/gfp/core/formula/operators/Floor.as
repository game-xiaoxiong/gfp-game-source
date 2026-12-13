package com.gfp.core.formula.operators
{
   public class Floor extends BaseOperators
   {
      
      public function Floor()
      {
         super();
      }
      
      override public function get paramsCount() : int
      {
         return 1;
      }
      
      override public function calc() : Number
      {
         return Math.floor(_params[0]);
      }
   }
}

