package com.gfp.core.ui.loading
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.utils.ClientType;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   
   public class ShipToSpaceLoading extends TitlePercentLoading implements ILoading
   {
      
      private static const KEY:String = "ShipToSpaceLoading";
      
      public function ShipToSpaceLoading(param1:DisplayObjectContainer, param2:String = "Loading...", param3:Boolean = false)
      {
         super(param1,param2,param3);
         this.initLoadingLogo();
      }
      
      private function initLoadingLogo() : void
      {
         var _loc1_:MovieClip = null;
         if(_loadingBar["logoMC"])
         {
            _loc1_ = MovieClip(_loadingBar["logoMC"]);
            if(ClientConfig.clientType == ClientType.KAIXIN)
            {
               _loc1_.gotoAndStop(2);
            }
            else
            {
               _loc1_.gotoAndStop(1);
            }
         }
      }
      
      override public function get key() : String
      {
         return KEY;
      }
   }
}

