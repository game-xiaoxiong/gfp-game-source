package com.gfp.core.info
{
   import flash.geom.Point;
   
   public class PlantsPosXMLParseInfo
   {
      
      public var id:uint;
      
      public var pos:Point;
      
      public function PlantsPosXMLParseInfo(param1:XML)
      {
         super();
         this.id = uint(param1.@ID);
         var _loc2_:String = String(param1.@Value);
         this.pos = new Point(uint(_loc2_.split(",")[0]),uint(_loc2_.split(",")[1]));
      }
   }
}

