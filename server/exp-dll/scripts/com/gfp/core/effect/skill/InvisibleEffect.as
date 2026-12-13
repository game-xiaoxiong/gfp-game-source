package com.gfp.core.effect.skill
{
   import com.gfp.core.effect.BaseEffect;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.model.UserModel;
   
   public class InvisibleEffect extends BaseEffect
   {
      
      public function InvisibleEffect()
      {
         super();
      }
      
      override protected function doStart() : void
      {
         var _loc1_:UserModel = null;
         _target.visible = false;
         if(_target is UserModel)
         {
            _loc1_ = _target as UserModel;
            if(_loc1_.info.userID == MainManager.actorID)
            {
               _target.visible = true;
               _target.alpha = 0.5;
            }
         }
      }
      
      override public function destroy() : void
      {
         var _loc1_:UserModel = null;
         if(_target is UserModel)
         {
            _loc1_ = _target as UserModel;
            if(_loc1_.info.userID == MainManager.actorID)
            {
               _target.alpha = 1;
            }
         }
         _target.visible = true;
         super.destroy();
      }
   }
}

