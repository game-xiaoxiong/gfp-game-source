package com.gfp.core.player
{
   import com.gfp.core.map.MapManager;
   import flash.geom.Point;
   
   public class PointEffectPlayer extends BaseMoviePlayer
   {
      
      private var _url:String;
      
      public function PointEffectPlayer(param1:String)
      {
         super();
         this._url = param1;
      }
      
      public static function play(param1:String, param2:Point = null) : void
      {
         var _loc3_:PointEffectPlayer = new PointEffectPlayer(param1);
         _loc3_.show(param2);
      }
      
      public function show(param1:Point = null) : void
      {
         if(param1)
         {
            _offsetX = param1.x;
            _offsetY = param1.y;
         }
         if(MapManager.currentMap)
         {
            loadData(this._url);
            MapManager.currentMap.contentLevel.addChild(this);
            _isPlaying = true;
         }
         else
         {
            destroy();
         }
      }
      
      override protected function get needToScaleOffset() : Boolean
      {
         return false;
      }
   }
}

