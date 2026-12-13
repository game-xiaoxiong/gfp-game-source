package com.gfp.core.utils
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class McPlayOnceUtil
   {
      
      public function McPlayOnceUtil()
      {
         super();
      }
      
      public static function playOnce(param1:MovieClip, param2:Boolean, param3:Function = null, param4:* = null) : void
      {
         var mc:MovieClip = param1;
         var remove:Boolean = param2;
         var callback:Function = param3;
         var args:* = param4;
         ;
         ;
         ;
         ;
         mc.addEventListener(Event.ENTER_FRAME,function(param1:Event):void
         {
            if(mc.currentFrame == mc.totalFrames)
            {
               mc.stop();
               if(remove)
               {
                  removeFromParent(mc);
               }
               mc.removeEventListener(Event.ENTER_FRAME,arguments.callee);
               if(callback != null && args == null)
               {
                  callback();
               }
               else if(callback != null && args != null)
               {
                  callback(args);
               }
            }
         });
         mc.play();
      }
      
      public static function removeFromParent(param1:DisplayObject) : void
      {
         if(Boolean(param1) && param1.parent != null)
         {
            param1.parent.removeChild(param1);
         }
      }
   }
}

