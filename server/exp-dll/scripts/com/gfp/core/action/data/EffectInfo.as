package com.gfp.core.action.data
{
   public class EffectInfo
   {
      
      public var id:String;
      
      public var params:String;
      
      public var startTime:int;
      
      public var repeat:int;
      
      public var duration:uint;
      
      public var offX:int;
      
      public var offY:int;
      
      public var fx:int;
      
      public var fy:int;
      
      public var funcX:Function;
      
      public var funcY:Function;
      
      public var scaleX:Number;
      
      public var scaleY:Number;
      
      public var layer:int;
      
      public function EffectInfo()
      {
         super();
      }
      
      public function clone() : EffectInfo
      {
         var _loc1_:EffectInfo = new EffectInfo();
         _loc1_.id = this.id;
         _loc1_.params = this.params;
         _loc1_.startTime = this.startTime;
         _loc1_.repeat = this.repeat;
         _loc1_.duration = this.duration;
         _loc1_.offX = this.offX;
         _loc1_.offY = this.offY;
         _loc1_.fx = this.fx;
         _loc1_.fy = this.fy;
         _loc1_.funcX = this.funcX;
         _loc1_.funcY = this.funcY;
         _loc1_.scaleX = this.scaleX;
         _loc1_.scaleY = this.scaleY;
         _loc1_.layer = this.layer;
         return _loc1_;
      }
   }
}

