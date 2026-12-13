package com.gfp.core.model
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public interface ISprite extends IDisplayObject
   {
      
      function destroy() : void;
      
      function addDispatcher(param1:Event) : void;
      
      function get spriteType() : int;
      
      function set spriteType(param1:int) : void;
      
      function set spriteID(param1:uint) : void;
      
      function get spriteID() : uint;
      
      function set length(param1:Number) : void;
      
      function get length() : Number;
      
      function set h(param1:Number) : void;
      
      function get h() : Number;
      
      function set direction(param1:String) : void;
      
      function get direction() : String;
      
      function set pos(param1:Point) : void;
      
      function get pos() : Point;
      
      function get sprite() : Sprite;
      
      function get centerPoint() : Point;
      
      function get verticalRect() : Rectangle;
      
      function get horizontalRect() : Rectangle;
      
      function set depthEnabled(param1:Boolean) : void;
      
      function get depthEnabled() : Boolean;
      
      function addPos(param1:Point) : void;
      
      function subtractPos(param1:Point) : void;
      
      function upDateDepth() : void;
      
      function getWidth() : Number;
      
      function getHeight() : Number;
   }
}

