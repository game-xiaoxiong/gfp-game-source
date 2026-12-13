package com.gfp.core.ui.component
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.Tick;
   
   public class ProcessTimeBar extends Sprite
   {
      
      private var _content:MovieClip;
      
      private var _process:MovieClip;
      
      private var _duration:int;
      
      private var _callBack:Function;
      
      private var _time:int = 0;
      
      public function ProcessTimeBar(param1:int, param2:Function)
      {
         mouseChildren = false;
         mouseEnabled = false;
         super();
         this._duration = param1;
         this._content = new ReapCusProcess();
         this._process = this._content["process"];
         this._process.width = 1;
         addChild(this._content);
         this._callBack = param2;
         Tick.instance.addCallback(this.onTick);
      }
      
      private function onTick(param1:int) : void
      {
         if(this._time > this._duration)
         {
            if(this._callBack != null)
            {
               this._callBack();
            }
            this.destory();
         }
         this._time += param1;
         this._process.width = this._time / this._duration * 109;
      }
      
      public function reset(param1:int) : void
      {
         Tick.instance.removeCallback(this.onTick);
         Tick.instance.addCallback(this.onTick);
         this.visible = true;
         this._duration = param1;
         this._time = 0;
      }
      
      public function stop() : void
      {
         Tick.instance.removeCallback(this.onTick);
         this.visible = false;
      }
      
      public function destory() : void
      {
         Tick.instance.removeCallback(this.onTick);
         DisplayUtil.removeForParent(this);
      }
   }
}

