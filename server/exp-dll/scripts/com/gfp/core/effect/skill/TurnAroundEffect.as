package com.gfp.core.effect.skill
{
   import com.gfp.core.effect.BaseEffect;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.utils.Direction;
   
   public class TurnAroundEffect extends BaseEffect
   {
      
      public function TurnAroundEffect()
      {
         super();
      }
      
      override protected function doStart() : void
      {
         var _loc1_:UserModel = null;
         if(_target is UserModel)
         {
            _loc1_ = _target as UserModel;
            _loc1_.direction = _loc1_.direction == Direction.LEFT ? Direction.RIGHT : Direction.LEFT;
         }
      }
   }
}

