package com.gfp.core.info
{
   import flash.geom.Point;
   
   public class TransportPoint
   {
      
      public var mapId:uint;
      
      public var pos:Point;
      
      public function TransportPoint(param1:uint = 0, param2:Point = null)
      {
         super();
         this.mapId = param1;
         this.pos = param2;
      }
   }
}

