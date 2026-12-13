package com.gfp.core.formula.operators
{
   public class Multiplication extends BaseOperators
   {
      
      public function Multiplication()
      {
         super();
      }
      
      override public function get paramsCount() : int
      {
         return 2;
      }
      
      override public function calc() : Number
      {
         return _params[0] * _params[1];
      }
   }
}

