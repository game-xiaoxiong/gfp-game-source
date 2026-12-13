package com.gfp.core.buff.bitmap
{
   import com.gfp.core.buff.BaseBuff;
   import com.gfp.core.buff.BuffInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.player.SpngPlayer;
   import com.gfp.core.utils.Direction;
   import org.taomee.utils.AlignType;
   import org.taomee.utils.DisplayUtil;
   
   public class BitmapBuff extends BaseBuff
   {
      
      protected var _player:SpngPlayer;
      
      public function BitmapBuff(param1:BuffInfo, param2:Boolean = true)
      {
         super(param1,param2);
         this._player = new SpngPlayer();
         this._player.isTick = true;
      }
      
      override public function destroy() : void
      {
         if(this._player)
         {
            DisplayUtil.removeForParent(this._player);
            this._player.destroy();
            this._player = null;
         }
         super.destroy();
      }
      
      override public function execute(param1:IActionSprite) : void
      {
         super.execute(param1);
         this._player.setView(ClientConfig.getBuff(_info.view.toString()));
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
      
      override protected function update() : void
      {
         super.update();
         this._player.position = _position;
      }
   }
}

