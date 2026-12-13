package com.gfp.core.buff.movie
{
   import com.gfp.core.buff.BuffInfo;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.utils.Direction;
   import flash.events.Event;
   
   public class MagicChangeBuff extends MovieBuff
   {
      
      public function MagicChangeBuff(param1:int)
      {
         var _loc2_:BuffInfo = new BuffInfo();
         _loc2_.id = param1;
         _loc2_.duration = 1100;
         _loc2_.layer = 999;
         super(_loc2_,false);
      }
      
      override public function execute(param1:IActionSprite) : void
      {
         _target = param1;
         _info.layer = Math.min(_info.layer,_target.sprite.numChildren);
         _player.effectId = "magic_change_" + _info.id;
         _player.play();
         _player.x += _info.offX;
         _player.y += _info.offY;
         _target.sprite.addChildAt(_player,_info.layer);
         _player.scaleX = _target.direction == Direction.RIGHT ? 1 : -1;
         _player.addEventListener(Event.CLOSE,this.onBuffEndHandle);
         (_target as UserModel).player.visible = false;
      }
      
      protected function onBuffEndHandle(param1:Event) : void
      {
         if((_target as UserModel).player)
         {
            (_target as UserModel).player.visible = true;
         }
      }
   }
}

