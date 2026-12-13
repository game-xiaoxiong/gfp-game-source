package com.gfp.core.formula.operators
{
   public class Random extends BaseOperators
   {
      
      public function Random()
      {
         super();
      }
      
      override public function get paramsCount() : int
      {
         return 0;
      }
      
      override public function calc() : Number
      {
         return Math.random();
      }
   }
}

