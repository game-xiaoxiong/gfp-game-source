package com.gfp.core.behavior
{
   import com.gfp.core.model.OgreModel;
   import com.gfp.core.model.UserModel;
   
   public class MonsterDialogBehavior extends BaseBehavior
   {
      
      private var _skillID:uint;
      
      public function MonsterDialogBehavior(param1:uint)
      {
         super(false);
         this._skillID = param1;
      }
      
      override public function execute(param1:UserModel) : void
      {
         if(param1 is OgreModel)
         {
            OgreModel(param1).showDialog(this._skillID);
         }
      }
   }
}

