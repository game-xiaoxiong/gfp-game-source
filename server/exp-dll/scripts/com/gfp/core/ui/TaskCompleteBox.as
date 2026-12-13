package com.gfp.core.ui
{
   import com.gfp.core.manager.UIManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import org.taomee.utils.DisplayUtil;
   
   public class TaskCompleteBox extends Sprite
   {
      
      private var _main:MovieClip;
      
      public function TaskCompleteBox()
      {
         super();
         this._main = UIManager.getMovieClip("UI_TaskComplete");
         this._main.gotoAndStop(1);
      }
      
      public function play() : void
      {
         addChild(this._main);
         this._main.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         this._main.gotoAndPlay(2);
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         if(this._main.currentFrame == this._main.totalFrames)
         {
            this._main.removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
            this._main.gotoAndStop(1);
            this.hide();
         }
      }
      
      public function hide() : void
      {
         DisplayUtil.removeForParent(this._main);
         DisplayUtil.removeForParent(this);
      }
   }
}

