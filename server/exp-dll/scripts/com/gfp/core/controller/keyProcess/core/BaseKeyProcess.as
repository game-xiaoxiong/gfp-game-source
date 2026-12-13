package com.gfp.core.controller.keyProcess.core
{
   import com.gfp.core.info.KeyInfo;
   
   public class BaseKeyProcess implements IKeyProcess
   {
      
      public function BaseKeyProcess()
      {
         super();
      }
      
      public function processKeyDown(param1:KeyInfo) : Boolean
      {
         return false;
      }
      
      public function processKeyUp(param1:KeyInfo) : Boolean
      {
         return false;
      }
   }
}

