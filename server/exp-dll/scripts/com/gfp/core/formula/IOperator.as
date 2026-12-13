package com.gfp.core.formula
{
   public interface IOperator
   {
      
      function get paramsCount() : int;
      
      function set params(param1:Array) : void;
      
      function get params() : Array;
      
      function calc() : Number;
   }
}

