package com.gfp.core.formula.operators
{
   public class Max extends BaseOperators
   {
      
      public function Max()
      {
         super();
      }
      
      override public function get paramsCount() : int
      {
         return 2;
      }
      
      override public function calc() : Number
      {
         return _params[0] > _params[1] ? Number(_params[0]) : Number(_params[1]);
      }
   }
}

