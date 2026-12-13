package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class ModelHeadPanel extends Sprite
   {
      
      private var _roleType:uint;
      
      private var _userID:uint;
      
      private var _creatTime:uint;
      
      private var _uniformScale:uint;
      
      private var _headIcon:Sprite;
      
      private var _url:String = "";
      
      public function ModelHeadPanel()
      {
         super();
      }
      
      public function setInfo(param1:uint, param2:uint = 50, param3:uint = 0, param4:uint = 0) : void
      {
         this._uniformScale = param2;
         this._roleType = param1;
         this._userID = param3;
         this._creatTime = param4;
         this._url = ClientConfig.getRoleIcon(param1);
         SwfCache.getSwfInfo(this._url,this.onLoad);
      }
      
      private function onLoad(param1:SwfInfo) : void
      {
         this._headIcon = param1.content as Sprite;
         this._headIcon.mouseChildren = false;
         this._headIcon.mouseEnabled = false;
         this._headIcon.cacheAsBitmap = true;
         DisplayUtil.uniformScale(this._headIcon,this._uniformScale);
         addChild(this._headIcon);
      }
      
      public function move(param1:Number = 0, param2:Number = 0) : void
      {
         this.x = param1;
         this.y = param2;
      }
      
      public function destroy() : void
      {
         SwfCache.cancel(this._url,this.onLoad);
         if(this._headIcon)
         {
            DisplayUtil.removeForParent(this._headIcon);
            this._headIcon = null;
         }
      }
   }
}

