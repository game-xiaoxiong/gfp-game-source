package com.gfp.core.net.udp
{
   public class UdpItemInfo
   {
      
      public var posX:Number;
      
      public var posY:Number;
      
      public var posTime:uint;
      
      public var dir:uint;
      
      public var type:uint;
      
      public function UdpItemInfo()
      {
         super();
      }
      
      public function cloneFromObj(param1:Object) : void
      {
         this.posX = param1.posX;
         this.posY = param1.posY;
         this.posTime = param1.posTime;
         this.dir = param1.dir;
         this.type = param1.type;
      }
   }
}

