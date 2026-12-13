package com.gfp.core.manager
{
   public interface ITasksConfigFun
   {
      
      function setup(param1:uint, param2:uint, param3:String, param4:Boolean) : void;
      
      function init(param1:Boolean) : void;
      
      function uninit() : void;
      
      function taskComplete() : void;
      
      function get isComplete() : Boolean;
      
      function get procString() : String;
      
      function get isSkip() : Boolean;
   }
}

