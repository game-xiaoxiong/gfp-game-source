package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class HeroSoulIcon extends Sprite
   {
      
      protected var _heroSoulID:int;
      
      protected var _url:String;
      
      protected var _content:DisplayObject;
      
      public function HeroSoulIcon()
      {
         super();
      }
      
      public function setID(param1:uint) : void
      {
         this.clear();
         this._heroSoulID = param1;
         this._url = ClientConfig.getRoleIcon(this._heroSoulID);
         SwfCache.getSwfInfo(this._url,this.onLoad);
      }
      
      private function onLoad(param1:SwfInfo) : void
      {
         this._content = param1.content as Sprite;
         addChild(this._content);
         this._content.scaleX = this._content.scaleY = 0.8;
         this._content.x = -4;
         this._content.y = 0;
      }
      
      public function clear() : void
      {
         if(this._url != "")
         {
            SwfCache.cancel(this._url,this.onLoad);
         }
         if(this._content)
         {
            DisplayUtil.removeForParent(this._content);
            this._content = null;
         }
         this._url = "";
      }
      
      public function destroy() : void
      {
         this.clear();
         DisplayUtil.removeForParent(this);
      }
   }
}

