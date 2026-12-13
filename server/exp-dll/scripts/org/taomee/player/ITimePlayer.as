package org.taomee.player
{
   public interface ITimePlayer extends IFramePlayer
   {
      
      function get repeatCount() : uint;
      
      function set repeatCount(param1:uint) : void;
      
      function get duration() : uint;
      
      function set duration(param1:uint) : void;
      
      function get timeRate() : uint;
      
      function set timeRate(param1:uint) : void;
      
      function get time() : uint;
      
      function set time(param1:uint) : void;
   }
}

