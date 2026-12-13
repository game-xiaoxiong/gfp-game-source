package com.gfp.core.behavior
{
   import com.gfp.core.model.UserModel;
   
   public class MagicChangeBehavior extends BaseBehavior
   {
      
      public function MagicChangeBehavior(param1:int, param2:Boolean = true)
      {
         super(param2);
      }
      
      override public function execute(param1:UserModel) : void
      {
         if(_isNet)
         {
         }
      }
   }
}

