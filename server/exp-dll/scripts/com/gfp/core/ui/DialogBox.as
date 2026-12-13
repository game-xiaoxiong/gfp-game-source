package com.gfp.core.ui
{
   import com.gfp.core.manager.SummonEmotionResManager;
   import com.gfp.core.manager.UIManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import org.taomee.text.TextMix;
   import org.taomee.utils.DisplayUtil;
   
   public class DialogBox extends Sprite
   {
      
      private var _mainUI:Sprite;
      
      private var _bgMC:MovieClip;
      
      private var _arrowMC:MovieClip;
      
      private var _textMix:TextMix;
      
      private var timer:Timer;
      
      private var _endFunc:Function;
      
      public function DialogBox()
      {
         super();
         mouseChildren = false;
         mouseEnabled = false;
         this._mainUI = UIManager.getSprite("UI_DialogBox");
         this._bgMC = this._mainUI["bg_mc"];
         this._arrowMC = this._mainUI["arrow_mc"];
         this._mainUI.cacheAsBitmap = true;
         this.timer = new Timer(4000,1);
         this.timer.addEventListener(TimerEvent.TIMER,this.closeBox);
         addChild(this._mainUI);
         this._textMix = new TextMix(120);
         this._textMix.textColor = 0;
         this._textMix.fontFamily = "宋体";
         this._textMix.x = this._bgMC.x + 5;
         this._textMix.y = this._bgMC.y + 3;
         addChild(this._textMix);
         this._textMix.addEventListener(Event.RESIZE,this.onTextResize);
      }
      
      private function onTextResize(param1:Event) : void
      {
         var _loc2_:Number = NaN;
         this._bgMC.width = this._textMix.contentWidth + 12;
         _loc2_ = this._textMix.height + 21;
         this._bgMC.y += this._bgMC.height - _loc2_;
         this._textMix.y = this._bgMC.y + 3;
         this._bgMC.height = _loc2_;
         this._arrowMC.x = this._bgMC.x + this._bgMC.width / 2;
      }
      
      public function show(param1:String, param2:Number = 0, param3:Number = 0, param4:DisplayObjectContainer = null) : void
      {
         var str:String = param1;
         var x:Number = param2;
         var y:Number = param3;
         var owner:DisplayObjectContainer = param4;
         this.x = x;
         this.y = y;
         try
         {
            this._textMix.text = str;
         }
         catch(e:Error)
         {
         }
         if(owner)
         {
            owner.addChild(this);
         }
         if(this.timer)
         {
            this.timer.start();
         }
      }
      
      public function setArrow(param1:String, param2:*) : void
      {
         this._arrowMC[param1] = param2;
      }
      
      public function hide() : void
      {
         DisplayUtil.removeForParent(this);
      }
      
      public function destroy() : void
      {
         if(this.timer)
         {
            this.timer.stop();
            this.timer.removeEventListener(TimerEvent.TIMER,this.closeBox);
            this.timer = null;
         }
         if(this._mainUI)
         {
            this._mainUI.cacheAsBitmap = false;
            this._mainUI = null;
         }
         if(this._textMix)
         {
            this._textMix.removeEventListener(Event.RESIZE,this.onTextResize);
            this._textMix.dispose();
            this._textMix = null;
         }
         DisplayUtil.removeForParent(this);
         this._bgMC = null;
         this._arrowMC = null;
      }
      
      public function set endFunc(param1:Function) : void
      {
         this._endFunc = param1;
      }
      
      private function closeBox(param1:TimerEvent) : void
      {
         if(this._endFunc is Function)
         {
            this._endFunc();
            this._endFunc = null;
         }
         this.destroy();
      }
      
      private function setBG(param1:int, param2:int) : void
      {
      }
      
      private function getEmotionMC(param1:int) : MovieClip
      {
         var _loc2_:MovieClip = null;
         if(param1 <= 23)
         {
            _loc2_ = UIManager.getMovieClip("e" + param1);
         }
         else
         {
            _loc2_ = SummonEmotionResManager.instance.getMovieClip("e" + param1);
         }
         return _loc2_;
      }
   }
}

