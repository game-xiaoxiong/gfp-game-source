package com.gfp.core.model.sensemodels
{
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.utils.SpriteType;
   import com.gfp.core.utils.XMLUitl;
   import flash.display.MovieClip;
   import flash.geom.Point;
   
   public class OverAlphaSightModel extends SightModel
   {
      
      private var mc:MovieClip;
      
      public function OverAlphaSightModel(param1:XML)
      {
         super(param1);
         this.initSetup(param1);
         _spriteType = SpriteType.OVER_ALPHA;
         nickText = "";
      }
      
      private function initSetup(param1:XML) : void
      {
         _hasPlayOver = true;
         var _loc2_:String = param1.@name;
         if(MapManager.currentMap.contentLevel[_loc2_])
         {
            this.mc = MapManager.currentMap.contentLevel[_loc2_];
            _overHitPos = XMLUitl.toPoint(param1.@pos);
            _overHitArea = int(param1.@overHitArea);
            MainManager.actorModel.addEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
         }
      }
      
      override protected function onActorMove(param1:MoveEvent) : void
      {
         if(_hasPlayOver)
         {
            if(Point.distance(MainManager.actorModel.pos,_overHitPos) <= _overHitArea)
            {
               this.mc.alpha = 0.5;
            }
            else
            {
               this.mc.alpha = 1;
            }
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_ENTER,this.onActorMove);
         this.mc = null;
      }
   }
}

