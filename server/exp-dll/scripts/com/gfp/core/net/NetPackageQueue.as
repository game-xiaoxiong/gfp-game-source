package com.gfp.core.net
{
   import com.gfp.core.net.udp.UdpItemInfo;
   import org.taomee.ds.HashMap;
   
   public class NetPackageQueue
   {
      
      private static var _packageHash:HashMap;
      
      private static var _queue:Array;
      
      public static const MAX_LEN:uint = 100;
      
      public function NetPackageQueue()
      {
         super();
      }
      
      private static function get packageHash() : HashMap
      {
         if(_packageHash == null)
         {
            _packageHash = new HashMap();
         }
         return _packageHash;
      }
      
      private static function get queue() : Array
      {
         if(_queue == null)
         {
            _queue = new Array();
         }
         return _queue;
      }
      
      public static function addPackage(param1:uint, param2:UdpItemInfo) : void
      {
         var _loc3_:Array = null;
         if(packageHash.containsKey(param1))
         {
            _loc3_ = packageHash.getValue(param1);
            if(_loc3_.length >= MAX_LEN)
            {
               _loc3_.shift();
            }
            _loc3_.push(param2);
         }
         else
         {
            _loc3_ = new Array();
            _loc3_.push(param2);
            packageHash.add(param1,_loc3_);
         }
      }
      
      public static function getPack(param1:uint, param2:uint) : UdpItemInfo
      {
         var _loc4_:UdpItemInfo = null;
         if(!packageHash.containsKey(param1))
         {
            return null;
         }
         var _loc3_:Array = packageHash.getValue(param1);
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_.posTime == param2)
            {
               return _loc4_;
            }
         }
         return null;
      }
      
      public static function clear() : void
      {
         if(_packageHash)
         {
            _packageHash.clear();
         }
      }
   }
}

