package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.manager.CustomEventMananger;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class ExtenalUIPanel extends Sprite
   {
      
      protected var _id:String;
      
      protected var _url:String;
      
      protected var _ui:MovieClip;
      
      private var _frame:int = 0;
      
      private var _align:int;
      
      public function ExtenalUIPanel(param1:String, param2:int = 0, param3:int = 0, param4:int = 0)
      {
         this._frame = param2;
         this._id = param1;
         this._align = param4;
         if(param3 == 0)
         {
            this._url = ClientConfig.getSubUI(param1);
         }
         else if(param3 == 1)
         {
            this._url = ClientConfig.getResPath(param1);
         }
         else
         {
            this._url = param1;
         }
         super();
         this.init();
      }
      
      private function init() : void
      {
         SwfCache.getSwfInfo(this._url,this.onIconLoaded);
      }
      
      private function onIconLoaded(param1:SwfInfo) : void
      {
         if(this._ui == null)
         {
            this._ui = param1.content as MovieClip;
            if(this._frame != 0)
            {
               (this._ui as MovieClip).gotoAndStop(this._frame);
            }
            addChild(this._ui);
            if(this._align == 1)
            {
               this._ui.x = -this._ui.width / 2;
               this._ui.y = -this._ui.height / 2;
            }
            else if(this._align == 2)
            {
               this._ui.y = this._ui.height / 2;
            }
            this.initUI();
            this.addEvent();
            CustomEventMananger.dispatchEvent(new DataEvent(DataEvent.EXUIPANEL_COM,param1.url));
         }
      }
      
      public function gotoAndStop(param1:int) : void
      {
         this._frame = param1;
         if(this._ui != null)
         {
            this._ui.gotoAndStop(param1);
         }
      }
      
      protected function initUI() : void
      {
      }
      
      protected function addEvent() : void
      {
      }
      
      protected function removeEvent() : void
      {
      }
      
      public function destory() : void
      {
         SwfCache.cancel(this._url,this.onIconLoaded);
         this.removeEvent();
         DisplayUtil.removeForParent(this);
      }
      
      public function get ui() : MovieClip
      {
         return this._ui;
      }
   }
}

