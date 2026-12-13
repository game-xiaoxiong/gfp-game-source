package com.gfp.core.net
{
   public class SocketListPackage
   {
      
      public var packageId:String;
      
      public var packageLen:uint;
      
      public var packageList:Vector.<SocketItemInfo>;
      
      public function SocketListPackage(param1:String)
      {
         super();
         this.packageId = param1;
         this.packageList = new Vector.<SocketItemInfo>();
      }
      
      public function addPackageItem(param1:SocketItemInfo) : void
      {
         this.packageList.push(param1);
      }
   }
}

