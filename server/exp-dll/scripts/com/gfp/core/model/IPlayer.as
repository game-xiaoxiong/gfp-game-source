package com.gfp.core.model
{
   public interface IPlayer extends IDisplayObject
   {
      
      function get totalFrames() : uint;
      
      function get currentFrame() : uint;
      
      function get isPlaying() : Boolean;
      
      function set position(param1:Number) : void;
      
      function get position() : Number;
      
      function init(param1:uint, param2:uint = 0, param3:uint = 0) : void;
      
      function play() : void;
      
      function stop() : void;
      
      function gotoAndPlay(param1:uint) : void;
      
      function gotoAndStop(param1:uint) : void;
      
      function nextFrame() : void;
      
      function prevFrame() : void;
      
      function destroy() : void;
   }
}

