package org.taomee.algo
{
   import cmodule.find.CLibInit;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   
   public class AStarAlchemy
   {
      
      private static var _obj:Object;
      
      public function AStarAlchemy()
      {
         super();
      }
      
      private static function getObj() : Object
      {
         var _loc1_:CLibInit = null;
         if(_obj == null)
         {
            _loc1_ = new CLibInit();
            _obj = _loc1_.init();
            _obj.setMaxTry(3000);
         }
         return _obj;
      }
      
      public static function setMaxTry(param1:int) : void
      {
         getObj().setMaxTry(param1);
      }
      
      public static function getMaxTry() : int
      {
         return getObj().getMaxTry();
      }
      
      public static function init(param1:int, param2:int, param3:int, param4:ByteArray) : void
      {
         getObj().init(param1,param2,param3,param4);
      }
      
      public static function find(param1:Point, param2:Point) : Array
      {
         return getObj().find(param1,param2);
      }
   }
}

