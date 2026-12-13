package com.gfp.core.behavior
{
   import com.gfp.core.model.UserModel;
   
   public class BaseBehavior implements IBehavior
   {
      
      protected var _isFinished:Boolean = false;
      
      protected var _isNet:Boolean = true;
      
      public function BaseBehavior(param1:Boolean = true)
      {
         super();
         this._isNet = param1;
      }
      
      public function get isNet() : Boolean
      {
         return this._isNet;
      }
      
      public function set isNet(param1:Boolean) : void
      {
         this._isNet = param1;
      }
      
      public function execute(param1:UserModel) : void
      {
      }
      
      public function destroy() : void
      {
      }
   }
}

