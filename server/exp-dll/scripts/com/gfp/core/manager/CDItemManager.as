package com.gfp.core.manager
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.CDInfo;
   
   public class CDItemManager extends CDManager
   {
      
      public function CDItemManager()
      {
         super();
      }
      
      public function get hasAddHpCD() : Boolean
      {
         var b:Boolean = _map.some(function(param1:uint, param2:CDInfo):Boolean
         {
            if(ItemXMLInfo.getHPRecover(param2.id) > 0 && param2.time < param2.runTime)
            {
               return true;
            }
            return false;
         });
         return b;
      }
      
      public function get hasAddMpCD() : Boolean
      {
         var b:Boolean = _map.some(function(param1:uint, param2:CDInfo):Boolean
         {
            if(ItemXMLInfo.getMPRecover(param2.id) > 0 && param2.time < param2.runTime)
            {
               return true;
            }
            return false;
         });
         return b;
      }
      
      public function get hasAddBuffCD() : Boolean
      {
         var b:Boolean = _map.some(function(param1:uint, param2:CDInfo):Boolean
         {
            if(ItemXMLInfo.getMPRecover(param2.id) == 0 && ItemXMLInfo.getHPRecover(param2.id) == 0 && param2.time < param2.runTime)
            {
               return true;
            }
            return false;
         });
         return b;
      }
      
      public function getCDType(param1:int) : int
      {
         var _loc2_:int = ItemXMLInfo.getHPRecover(param1);
         var _loc3_:int = ItemXMLInfo.getMPRecover(param1);
         if(_loc2_ > 0)
         {
            return 0;
         }
         if(_loc3_ > 0)
         {
            return 1;
         }
         return 2;
      }
   }
}

