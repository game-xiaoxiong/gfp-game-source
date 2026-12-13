package com.gfp.core.player
{
   import com.gfp.core.cache.ActionSpngInfo;
   
   public class SinSpngPlayer extends BaseBitmapPlayer
   {
      
      public function SinSpngPlayer(param1:uint = 0)
      {
         super(param1);
      }
      
      public function setView(param1:String) : void
      {
         if(_url == param1)
         {
            return;
         }
         setRes(param1);
      }
      
      override protected function updateInfo(param1:ActionSpngInfo) : void
      {
         super.updateInfo(param1);
         if(_info)
         {
            setSheets(_info.bmpMap[0]);
            play();
         }
      }
   }
}

