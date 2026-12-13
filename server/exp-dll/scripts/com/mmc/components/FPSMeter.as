package com.mmc.components
{
   import com.mmc.core.Component;
   import flash.events.Event;
   import flash.utils.getTimer;
   
   public class FPSMeter extends Component
   {
      
      protected var _label:Label;
      
      protected var _startTime:int;
      
      protected var _frames:int;
      
      protected var _prefix:String = "";
      
      protected var _fps:int = 0;
      
      public function FPSMeter(param1:String = "FPS:")
      {
         super();
         this._prefix = param1;
         this._frames = 0;
         this._startTime = getTimer();
         setSize(50,20);
         if(stage != null)
         {
            addEventListener(Event.ENTER_FRAME,this.onEnterFrame,false,0,true);
         }
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemovedFromStage,false,0,true);
      }
      
      override protected function addChildren() : void
      {
         super.addChildren();
         this._label = new Label();
         addChild(this._label);
      }
      
      override public function draw() : void
      {
         super.draw();
         this._label.text = this._prefix + this._fps.toString();
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         ++this._frames;
         var _loc2_:int = getTimer();
         var _loc3_:int = _loc2_ - this._startTime;
         if(_loc3_ >= 1000)
         {
            this._fps = Math.round(this._frames * 1000 / _loc3_);
            this._frames = 0;
            this._startTime = _loc2_;
            this.draw();
         }
      }
      
      protected function onRemovedFromStage(param1:Event) : void
      {
         this.stop();
      }
      
      public function stop() : void
      {
         removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
      }
      
      public function start() : void
      {
         addEventListener(Event.ENTER_FRAME,this.onEnterFrame,false,0,true);
      }
      
      public function set prefix(param1:String) : void
      {
         this._prefix = param1;
      }
      
      public function get prefix() : String
      {
         return this._prefix;
      }
      
      public function get fps() : int
      {
         return this._fps;
      }
   }
}

