package com.gfp.core.formula.operators
{
   public class Min extends BaseOperators
   {
      
      public function Min()
      {
         super();
      }
      
      override public function get paramsCount() : int
      {
         return 2;
      }
      
      override public function calc() : Number
      {
         return _params[0] > _params[1] ? Number(_params[1]) : Number(_params[0]);
      }
   }
}

