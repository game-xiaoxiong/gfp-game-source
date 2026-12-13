package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.fight.SkillInfo;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class SkillIcon extends Sprite
   {
      
      private var _icon:Sprite;
      
      private var _iconURL:String = "";
      
      private var _info:SkillInfo;
      
      public var onLoaded:Function;
      
      private var _needTip:Boolean;
      
      public function SkillIcon(param1:Boolean = false)
      {
         super();
         this._needTip = param1;
      }
      
      public function setInfo(param1:SkillInfo) : void
      {
         this._info = param1;
         this._iconURL = ClientConfig.getSkillIcon(this._info.id,this._info.lv);
         if(this._needTip)
         {
            removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
            addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         }
         SwfCache.getSwfInfo(this._iconURL,this.onLoad);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         SkillInfoTip.hide();
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         SkillInfoTip.show(this.info);
      }
      
      private function onLoad(param1:SwfInfo) : void
      {
         this._icon = param1.content as Sprite;
         addChild(this._icon);
         if(this.onLoaded != null)
         {
            this.onLoaded(this._icon);
         }
      }
      
      public function get info() : SkillInfo
      {
         return this._info;
      }
      
      public function destroy() : void
      {
         if(this._needTip)
         {
            removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
            removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         }
         SwfCache.cancel(this._iconURL,this.onLoad);
         this.clear();
         this.onLoaded = null;
      }
      
      public function clear() : void
      {
         DisplayUtil.removeForParent(this._icon);
      }
   }
}

