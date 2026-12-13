package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   
   public class PetIcon extends Sprite
   {
      
      private var _icon:DisplayObject;
      
      private var _id:int;
      
      private var mScaleX:Number;
      
      private var mScaleY:Number;
      
      private var mX:int;
      
      private var mY:int;
      
      public function PetIcon()
      {
         super();
      }
      
      public function setID(param1:int, param2:Number = 0.8, param3:Number = 0.8, param4:int = 2, param5:int = 0) : void
      {
         this._id = param1;
         this.mScaleX = param2;
         this.mScaleY = param3;
         this.mX = param4;
         this.mY = param5;
         if(param1 > 0)
         {
            SwfCache.getSwfInfo(ClientConfig.getRoleIcon(param1),this.onIconLoaded);
         }
         else
         {
            param1 = -param1;
            SwfCache.getSwfInfo(ClientConfig.getItemIcon(param1),this.onIconLoaded);
         }
      }
      
      private function onIconLoaded(param1:SwfInfo) : void
      {
         this._icon = param1.content as Sprite;
         this._icon.scaleX = this.mScaleX;
         this._icon.scaleY = this.mScaleY;
         this._icon.x = this.mX;
         this._icon.y = this.mY;
         addChild(this._icon);
      }
      
      public function destroy() : void
      {
         this._icon = null;
      }
   }
}

