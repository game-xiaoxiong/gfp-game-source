package com.gfp.core.effect.skill
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.effect.BaseEffect;
   import com.gfp.core.model.UserModel;
   
   public class SkillLiYaRotate extends BaseEffect
   {
      
      private var _user:UserModel;
      
      private var _moveAction:BaseAction;
      
      public function SkillLiYaRotate()
      {
         super();
      }
      
      override protected function doStart() : void
      {
         this._user = _target as UserModel;
      }
      
      public function syncMoveAction(param1:BaseAction) : void
      {
         if(this._moveAction)
         {
            this._moveAction.destroy();
            this._moveAction = null;
         }
         this._moveAction = param1;
         this._moveAction.viewEnabled = false;
         this._moveAction.init(_target);
      }
      
      override protected function onPlaying(param1:int) : void
      {
         if(this._moveAction)
         {
            if(this._moveAction.isFinished)
            {
               this._moveAction.destroy();
               this._moveAction = null;
            }
            else
            {
               this._moveAction.render(param1);
            }
         }
      }
      
      override public function destroy() : void
      {
         if(this._user)
         {
            this._user = null;
         }
         if(this._moveAction)
         {
            this._moveAction.destroy();
            this._moveAction = null;
         }
         super.destroy();
      }
   }
}

