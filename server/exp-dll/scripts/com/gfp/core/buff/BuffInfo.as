package com.gfp.core.buff
{
   public class BuffInfo
   {
      
      public var id:uint;
      
      public var keyID:uint;
      
      public var type:uint;
      
      public var view:uint;
      
      public var name:String;
      
      public var duration:int;
      
      public var layer:int;
      
      public var offX:int;
      
      public var offY:int;
      
      public var align:int;
      
      public var repeat:int;
      
      public function BuffInfo()
      {
         super();
      }
      
      public function clone() : BuffInfo
      {
         var _loc1_:BuffInfo = new BuffInfo();
         _loc1_.id = this.id;
         _loc1_.type = this.type;
         _loc1_.view = this.view;
         _loc1_.duration = this.duration;
         _loc1_.align = this.align;
         _loc1_.layer = this.layer;
         _loc1_.offX = this.offX;
         _loc1_.offY = this.offY;
         _loc1_.repeat = this.repeat;
         return _loc1_;
      }
   }
}

