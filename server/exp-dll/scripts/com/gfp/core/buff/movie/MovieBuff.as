package com.gfp.core.buff.movie
{
   import com.gfp.core.buff.BaseBuff;
   import com.gfp.core.buff.BuffInfo;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.player.SinEffectPlayer;
   import com.gfp.core.utils.Direction;
   import org.taomee.utils.AlignType;
   
   public class MovieBuff extends BaseBuff
   {
      
      protected var _player:SinEffectPlayer;
      
      public function MovieBuff(param1:BuffInfo, param2:Boolean = true)
      {
         super(param1,param2);
         this._player = new SinEffectPlayer();
         this._player.duration = _info.duration;
         this._player.repeatCount = _info.repeat;
      }
      
      override public function destroy() : void
      {
         this._player.destory();
         this._player = null;
         super.destroy();
      }
      
      override public function execute(param1:IActionSprite) : void
      {
         super.execute(param1);
         this._player.effectId = "Buff_" + _info.id;
         this._player.play();
         if(_info.align != AlignType.BOTTOM_CENTER)
         {
            if(_info.align == AlignType.MIDDLE_CENTER)
            {
               this._player.y = -_target.height / 2;
            }
            else if(_info.align == AlignType.TOP_CENTER)
            {
               this._player.y = -_target.height;
            }
            else if(_info.align == AlignType.BOTTOM_LEFT)
            {
               if(_target.direction == Direction.RIGHT)
               {
                  this._player.x = -_target.length / 2;
               }
               else
               {
                  this._player.scaleX *= -1;
                  this._player.x = _target.length / 2;
               }
            }
         }
         this._player.x += _info.offX;
         this._player.y += _info.offY;
         _target.sprite.addChildAt(this._player,_info.layer);
      }
   }
}

