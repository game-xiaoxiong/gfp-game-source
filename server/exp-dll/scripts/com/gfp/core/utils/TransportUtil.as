package com.gfp.core.utils
{
   import com.gfp.core.config.xml.NpcXMLInfo;
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.info.TransportPoint;
   
   public class TransportUtil
   {
      
      public static const EMPTY_TRANPOIUNT:TransportPoint = new TransportPoint();
      
      public function TransportUtil()
      {
         super();
      }
      
      public static function getTransportByStr(param1:String) : TransportPoint
      {
         var _loc5_:uint = 0;
         var _loc2_:TransportPoint = new TransportPoint();
         var _loc3_:Array = param1.split("_");
         var _loc4_:String = _loc3_[0];
         if(_loc3_.length > 1)
         {
            if(_loc3_[0] == TransportType.NPC)
            {
               _loc5_ = uint(_loc3_[1]);
               _loc2_.mapId = NpcXMLInfo.getNpcMapId(_loc5_);
               _loc2_.pos = NpcXMLInfo.getTtranPos(_loc5_);
            }
            else if(_loc3_[0] == TransportType.TOLLGATE)
            {
               _loc2_.mapId = TollgateXMLInfo.getMapIDByTollgateID(uint(_loc3_[1]));
               _loc2_.pos = TollgateXMLInfo.getTollagteTransPointByTollgateID(uint(_loc3_[1]));
            }
         }
         return _loc2_;
      }
   }
}

