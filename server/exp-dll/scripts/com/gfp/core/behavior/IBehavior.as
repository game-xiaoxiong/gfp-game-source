package com.gfp.core.behavior
{
   import com.gfp.core.model.UserModel;
   
   public interface IBehavior
   {
      
      function get isNet() : Boolean;
      
      function set isNet(param1:Boolean) : void;
      
      function execute(param1:UserModel) : void;
      
      function destroy() : void;
   }
}

