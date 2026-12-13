package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.net.SocketConnection;
   import flash.utils.ByteArray;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   
   public class MaxGetItem
   {
      
      private static var _itemMax:uint;
      
      private static var has:HashMap = new HashMap();
      
      public function MaxGetItem()
      {
         super();
      }
      
      public static function loadItemList() : void
      {
         SocketConnection.addCmdListener(CommandID.ITEM_DELIVERY_VIEWS,onItemListLoad);
         SocketConnection.send(CommandID.ITEM_DELIVERY_VIEWS);
      }
      
      private static function onItemListLoad(param1:SocketEvent) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         SocketConnection.removeCmdListener(CommandID.ITEM_DELIVERY_VIEWS,onItemListLoad);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_.readUnsignedInt();
            _loc6_ = _loc2_.readUnsignedInt();
            has.add(_loc5_,_loc6_);
            _loc4_++;
         }
      }
      
      public static function getMaxItemCount(param1:uint) : uint
      {
         if(!_itemMax)
         {
            _itemMax = has.getValue(param1);
            return has.getValue(param1);
         }
         return _itemMax;
      }
      
      public static function setItemMax(param1:uint) : void
      {
         _itemMax = param1;
      }
   }
}

