package com.gfp.core.action.data
{
   public class HitEffInfo
   {
      
      public var id:uint;
      
      public var startTime:int;
      
      public var repeat:int;
      
      public var duration:int;
      
      public var atkerDir:String;
      
      public function HitEffInfo()
      {
         super();
      }
      
      public function clone() : HitEffInfo
      {
         var _loc1_:HitEffInfo = new HitEffInfo();
         _loc1_.id = this.id;
         _loc1_.startTime = this.startTime;
         _loc1_.repeat = this.repeat;
         _loc1_.duration = this.duration;
         _loc1_.atkerDir = this.atkerDir;
         return _loc1_;
      }
   }
}

