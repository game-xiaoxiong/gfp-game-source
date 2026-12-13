package com.gfp.core.cache
{
   import flash.sampler.getSize;
   import flash.utils.Dictionary;
   import org.taomee.player.data.FrameInfo;
   
   public class SpngInfo
   {
      
      public var resType:uint;
      
      public var itemID:uint;
      
      public var url:String;
      
      public var bmpMap:Dictionary;
      
      private var _count:int;
      
      public function SpngInfo()
      {
         super();
      }
      
      public function get count() : int
      {
         return this._count;
      }
      
      public function set count(param1:int) : void
      {
         this._count = param1;
         if(this._count < 0)
         {
            this._count = 0;
         }
      }
      
      public function dispose() : void
      {
         var _loc1_:Vector.<FrameInfo> = null;
         var _loc2_:FrameInfo = null;
         if(this.bmpMap)
         {
            for each(_loc1_ in this.bmpMap)
            {
               for each(_loc2_ in _loc1_)
               {
                  if(Boolean(_loc2_) && Boolean(_loc2_.data))
                  {
                     _loc2_.data.dispose();
                     _loc2_.data = null;
                     _loc2_ = null;
                  }
               }
            }
            this.bmpMap = null;
         }
      }
      
      public function getBitMapSize() : Number
      {
         var _loc2_:Vector.<FrameInfo> = null;
         var _loc3_:FrameInfo = null;
         var _loc1_:Number = 0;
         for each(_loc2_ in this.bmpMap)
         {
            for each(_loc3_ in _loc2_)
            {
               if(Boolean(_loc3_) && Boolean(_loc3_.data))
               {
                  _loc1_ += getSize(_loc3_.data);
               }
            }
         }
         return _loc1_;
      }
   }
}

