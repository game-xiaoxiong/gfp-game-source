package org.taomee.net
{
   import flash.utils.ByteArray;
   import org.taomee.net.tmf.HeadInfo;
   
   internal class BlockInfo
   {
      
      internal var headInfo:HeadInfo;
      
      internal var data:ByteArray;
      
      public function BlockInfo(param1:HeadInfo, param2:ByteArray = null)
      {
         super();
         this.headInfo = param1;
         this.data = param2;
      }
   }
}

