package com.gfp.core.info
{
   import com.gfp.core.manager.ActivityExchangeTimesManager;
   
   public class ActorInfo extends UserInfo
   {
      
      private const RECORD_LAND_ID:int = 10176;
      
      public var carrierID:int;
      
      public function ActorInfo()
      {
         super();
      }
      
      public function get landID() : int
      {
         return ActivityExchangeTimesManager.getTimes(this.RECORD_LAND_ID);
      }
   }
}

