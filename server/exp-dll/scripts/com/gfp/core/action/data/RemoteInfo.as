package com.gfp.core.action.data
{
   import com.gfp.core.utils.XMLUitl;
   
   public class RemoteInfo
   {
      
      public var id:uint;
      
      public var type:int;
      
      public var startTime:int;
      
      public var repeat:int;
      
      public var duration:uint;
      
      public var offX:int;
      
      public var offY:int;
      
      public var diraction:int;
      
      public var dist:int;
      
      public var radius:int;
      
      public var funcVal:String;
      
      private var _func:Function;
      
      public function RemoteInfo()
      {
         super();
      }
      
      public function clone() : RemoteInfo
      {
         var _loc1_:RemoteInfo = new RemoteInfo();
         _loc1_.id = this.id;
         _loc1_.type = this.type;
         _loc1_.startTime = this.startTime;
         _loc1_.repeat = this.repeat;
         _loc1_.duration = this.duration;
         _loc1_.offX = this.offX;
         _loc1_.offY = this.offY;
         _loc1_.diraction = this.diraction;
         _loc1_.dist = this.dist;
         _loc1_.radius = this.radius;
         _loc1_.func = this.func;
         return _loc1_;
      }
      
      public function get func() : Function
      {
         if(!Boolean(this._func))
         {
            this._func = XMLUitl.toFunc(this.funcVal);
         }
         return this._func;
      }
      
      public function set func(param1:Function) : void
      {
         this._func = param1;
      }
   }
}

