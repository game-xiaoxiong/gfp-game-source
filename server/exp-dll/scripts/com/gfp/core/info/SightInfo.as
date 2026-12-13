package com.gfp.core.info
{
   import com.gfp.core.manager.LayerManager;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class SightInfo
   {
      
      public var id:uint;
      
      public var src:String;
      
      public var name:String;
      
      public var defaultPos:Point = new Point();
      
      public var dir:String = "right";
      
      public var shadow:uint = 0;
      
      public var tip:String;
      
      public var autoInvTime:uint;
      
      public var autoRect:Rectangle = new Rectangle(0,0,LayerManager.stageWidth,LayerManager.stageHeight);
      
      public var speed:Number = 100;
      
      public var meterialType:uint;
      
      public var meterialSrc:String;
      
      public var meterialLevel:String;
      
      public function SightInfo()
      {
         super();
      }
   }
}

