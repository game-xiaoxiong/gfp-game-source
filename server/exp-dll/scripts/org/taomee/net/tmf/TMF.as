package org.taomee.net.tmf
{
   import flash.utils.Dictionary;
   
   public class TMF
   {
      
      private static var _map:Dictionary = new Dictionary();
      
      public function TMF()
      {
         super();
      }
      
      public static function registerClass(param1:uint, param2:Class) : void
      {
         if(param2)
         {
            _map[param1] = param2;
         }
      }
      
      public static function removeClass(param1:uint) : void
      {
         if(param1 in _map)
         {
            delete _map[param1];
         }
      }
      
      public static function getClass(param1:uint) : Class
      {
         if(param1 in _map)
         {
            return _map[param1];
         }
         return TmfByteArray;
      }
   }
}

