package com.gfp.core.player
{
   import com.gfp.core.action.data.HitEffInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.utils.Direction;
   
   public class HitPlayer extends BaseMoviePlayer
   {
      
      public function HitPlayer()
      {
         super();
         this.scaleX = this.scaleY = 1;
      }
      
      public static function play(param1:IActionSprite, param2:HitEffInfo) : void
      {
         var _loc3_:String = null;
         if(param2.atkerDir == null || param2.atkerDir == "")
         {
            _loc3_ = param1.direction;
         }
         else
         {
            _loc3_ = param2.atkerDir;
         }
         var _loc4_:HitPlayer = new HitPlayer();
         _loc4_.y = param1.y + 1;
         _loc4_.x = param1.x;
         if(_loc3_ == Direction.LEFT)
         {
            _loc4_.scaleX *= -1;
         }
         _loc4_.show(param2.id,param2.duration,param2.repeat,-param1.height / 2);
      }
      
      override protected function getNeedScaleX() : Number
      {
         return 1;
      }
      
      override protected function getNeedScaleY() : Number
      {
         return 1;
      }
      
      public function show(param1:uint, param2:uint, param3:int, param4:int = 0) : void
      {
         _duration = param2;
         _repeatCount = param3;
         _offsetY = param4;
         if(MapManager.currentMap)
         {
            loadData(ClientConfig.getEffectBmp(param1));
            MapManager.currentMap.contentLevel.addChild(this);
            _isPlaying = true;
         }
         else
         {
            this.destroy();
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

