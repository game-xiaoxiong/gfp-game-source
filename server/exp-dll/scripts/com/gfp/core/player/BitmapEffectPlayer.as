package com.gfp.core.player
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.BitmapEffectInfo;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.utils.Direction;
   import flash.display.Sprite;
   
   public class BitmapEffectPlayer extends Sprite
   {
      
      public function BitmapEffectPlayer()
      {
         super();
      }
      
      public static function play(param1:BitmapEffectInfo, param2:IActionSprite = null) : void
      {
         var _loc3_:BitmapEffectPlayer = new BitmapEffectPlayer();
         if(param2 != null)
         {
            if(param2.direction == Direction.LEFT)
            {
               param1.offX *= -1;
               _loc3_.execEffect(param1,param2,-1);
            }
            else
            {
               _loc3_.execEffect(param1,param2);
            }
         }
         else
         {
            _loc3_.execEffect(param1,param2);
         }
      }
      
      public function execEffect(param1:BitmapEffectInfo, param2:IActionSprite, param3:int = 1) : void
      {
         var _loc4_:SpngPlayer = new SpngPlayer();
         _loc4_.setView(ClientConfig.getBitmapEffect(param1.id));
         _loc4_.x = param1.offX;
         _loc4_.y = param1.offY;
         _loc4_.scaleX = param3;
         if(param2 != null)
         {
            param2.sprite.addChild(_loc4_);
         }
         else
         {
            MapManager.currentMap.contentLevel.addChild(_loc4_);
         }
         if(param1.duration > 0)
         {
            _loc4_.removeForDuration(param1.duration);
         }
         if(param1.repeat > 0)
         {
            _loc4_.removeForRepeat(param1.repeat);
         }
      }
   }
}

