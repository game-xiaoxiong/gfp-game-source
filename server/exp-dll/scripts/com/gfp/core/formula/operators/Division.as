package com.gfp.core.formula.operators
{
   public class Division extends BaseOperators
   {
      
      public function Division()
      {
         super();
      }
      
      override public function get paramsCount() : int
      {
         return 2;
      }
      
      override public function calc() : Number
      {
         return _params[0] / _params[1];
      }
   }
}

