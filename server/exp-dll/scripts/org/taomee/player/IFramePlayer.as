package org.taomee.player
{
   public interface IFramePlayer
   {
      
      function get isPlaying() : Boolean;
      
      function get totalFrames() : uint;
      
      function get currentFrame() : uint;
      
      function set currentFrame(param1:uint) : void;
      
      function play() : void;
      
      function stop() : void;
      
      function clear() : void;
      
      function clearView() : void;
      
      function dispose() : void;
      
      function render(param1:uint = 0) : void;
   }
}

