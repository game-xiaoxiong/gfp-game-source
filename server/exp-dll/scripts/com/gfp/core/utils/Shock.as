package com.gfp.core.utils
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   
   public class Shock extends EventDispatcher
   {
      
      public static const STOP:String = "stop";
      
      public static const MAP:int = 0;
      
      public static const SPRITE:int = 1;
      
      private static const mapPoss:Array = [new Point(0,3),new Point(3,2),new Point(-3,-2)];
      
      private static const spritePoss:Array = [new Point(5,0),new Point(-5,0),new Point(5,0)];
      
      private var _shockPoss:Array;
      
      private var _shockLength:int;
      
      private var _shockCount:int;
      
      private var _target:DisplayObject;
      
      private var _rx:Number;
      
      private var _ry:Number;
      
      private var _type:int;
      
      public function Shock(param1:int = 0)
      {
         super();
         this._type = param1;
         if(this._type == MAP)
         {
            this._shockPoss = mapPoss.concat();
            this._shockLength = this._shockPoss.length;
         }
         else if(this._type == SPRITE)
         {
            this._shockPoss = spritePoss.concat();
            this._shockLength = this._shockPoss.length;
         }
      }
      
      public function destroy() : void
      {
         this.stop();
         this._target = null;
      }
      
      public function set target(param1:DisplayObject) : void
      {
         this._target = param1;
      }
      
      public function get target() : DisplayObject
      {
         return this._target;
      }
      
      public function start() : void
      {
         if(this._shockCount > 0)
         {
            return;
         }
         if(this._target)
         {
            this._rx = this._target.x;
            this._ry = this._target.y;
            this._target.addEventListener(Event.ENTER_FRAME,this.onShockEnter);
         }
      }
      
      public function stop() : void
      {
         this._shockCount = 0;
         if(this._target)
         {
            this._target.x = this._rx;
            this._target.y = this._ry;
            this._target.removeEventListener(Event.ENTER_FRAME,this.onShockEnter);
         }
         dispatchEvent(new Event(STOP));
      }
      
      private function onShockEnter(param1:Event) : void
      {
         if(this._shockCount >= this._shockLength)
         {
            this.stop();
            return;
         }
         var _loc2_:Point = this._shockPoss[this._shockCount];
         if(this._target)
         {
            this._target.x = this._rx + _loc2_.x;
            this._target.y = this._ry + _loc2_.y;
         }
         ++this._shockCount;
      }
   }
}

