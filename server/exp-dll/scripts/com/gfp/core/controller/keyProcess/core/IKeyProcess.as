package com.gfp.core.controller.keyProcess.core
{
   import com.gfp.core.info.KeyInfo;
   
   public interface IKeyProcess
   {
      
      function processKeyDown(param1:KeyInfo) : Boolean;
      
      function processKeyUp(param1:KeyInfo) : Boolean;
   }
}

