package com.gfp.core.map
{
   import com.gfp.core.manager.LayerManager;
   import flash.display.MovieClip;
   import flash.events.Event;
   import org.taomee.utils.AlignType;
   import org.taomee.utils.DisplayUtil;
   
   public class TitleName
   {
      
      private var _mc:MovieClip;
      
      public function TitleName(param1:MovieClip)
      {
         super();
         this._mc = param1;
      }
      
      public function show() : void
      {
         LayerManager.mapLevel.addChild(this._mc);
         DisplayUtil.align(this._mc,null,AlignType.TOP_CENTER);
         this._mc.addEventListener(Event.ENTER_FRAME,this.onEnter);
         this._mc.gotoAndPlay(1);
      }
      
      private function onEnter(param1:Event) : void
      {
         if(this._mc.currentFrame == this._mc.totalFrames)
         {
            this._mc.removeEventListener(Event.ENTER_FRAME,this.onEnter);
            this._mc.stop();
            DisplayUtil.removeForParent(this._mc);
            this._mc = null;
         }
      }
   }
}

