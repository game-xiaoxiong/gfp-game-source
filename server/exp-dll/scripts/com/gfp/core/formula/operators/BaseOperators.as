package com.gfp.core.formula.operators
{
   import com.gfp.core.formula.IOperator;
   
   public class BaseOperators implements IOperator
   {
      
      protected var _params:Array;
      
      public function BaseOperators()
      {
         super();
      }
      
      public function get paramsCount() : int
      {
         return 0;
      }
      
      public function set params(param1:Array) : void
      {
         this._params = param1;
      }
      
      public function get params() : Array
      {
         return this._params;
      }
      
      public function calc() : Number
      {
         return 0;
      }
   }
}

