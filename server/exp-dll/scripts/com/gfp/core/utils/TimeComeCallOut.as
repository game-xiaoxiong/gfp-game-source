package com.gfp.core.utils
{
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class TimeComeCallOut
   {
      
      private var _timerId:int;
      
      public function TimeComeCallOut()
      {
         super();
      }
      
      public function destory() : void
      {
         if(this._timerId != 0)
         {
            clearTimeout(this._timerId);
         }
      }
      
      public function checkTimeCallBack(param1:Date, param2:Function, param3:Function = null) : void
      {
         if(this._timerId != 0)
         {
            clearTimeout(this._timerId);
         }
         var _loc4_:Date = TimeUtil.getSeverDateObject();
         var _loc5_:int = param1.time - _loc4_.time;
         if(_loc5_ > 0)
         {
            if(_loc5_ / 1000 > 4)
            {
               this._timerId = setTimeout(this.checkTimeCallBack,_loc5_ * 0.5,param1,param2);
            }
            else if(param2 != null)
            {
               this._timerId = setTimeout(param2,_loc5_);
            }
         }
         else if(param3 != null)
         {
            param3();
         }
      }
   }
}

