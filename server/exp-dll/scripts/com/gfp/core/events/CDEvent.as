package com.gfp.core.events
{
   import flash.events.Event;
   
   public class CDEvent extends Event
   {
      
      public static const START:String = "start";
      
      public static const RUNING:String = "runing";
      
      public static const RUNED:String = "runed";
      
      public static const CDING:String = "cding";
      
      public static const CDED:String = "cded";
      
      private var _targetID:uint;
      
      private var _time:int;
      
      private var _cdTime:int;
      
      private var _runTime:int;
      
      public function CDEvent(param1:String, param2:uint = 0, param3:int = 0, param4:int = 0, param5:int = 0)
      {
         super(param1);
         this._targetID = param2;
         this._time = param3;
         this._cdTime = param4;
         this._runTime = param5;
      }
      
      public function get targetID() : uint
      {
         return this._targetID;
      }
      
      public function get cdTime() : int
      {
         return this._cdTime;
      }
      
      public function get runTime() : int
      {
         return this._runTime;
      }
      
      public function get time() : int
      {
         return this._time;
      }
   }
}

