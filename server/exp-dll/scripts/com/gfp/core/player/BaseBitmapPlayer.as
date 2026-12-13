package com.gfp.core.player
{
   import com.gfp.core.cache.ActionSpngInfo;
   import com.gfp.core.cache.CommonCache;
   import org.taomee.player.TimePlayer;
   
   public class BaseBitmapPlayer extends TimePlayer
   {
      
      protected var _actionID:uint;
      
      protected var _url:String;
      
      protected var _info:ActionSpngInfo;
      
      protected var _isResLoadReady:Boolean = false;
      
      public function BaseBitmapPlayer(param1:uint = 0)
      {
         super(param1);
      }
      
      public function setRes(param1:String) : void
      {
         var _loc2_:ActionSpngInfo = null;
         CommonCache.cancelByUrl(this._url,this.onLoadComplete);
         this._isResLoadReady = false;
         this._url = param1;
         if(CommonCache.hasUrlCache(this._url))
         {
            _loc2_ = CommonCache.getCacheByUrl(this._url);
            if(_loc2_)
            {
               this.updateInfo(_loc2_);
            }
         }
         else
         {
            this.setDefault();
            CommonCache.getSpngInfoByUrl(this._url,this.onLoadComplete,this.onLoadError);
         }
      }
      
      public function setDefault() : void
      {
      }
      
      private function onLoadComplete(param1:ActionSpngInfo) : void
      {
         if(param1.url == this._url)
         {
            this.updateInfo(param1);
         }
      }
      
      protected function updateInfo(param1:ActionSpngInfo) : void
      {
         this._isResLoadReady = true;
         if(this._info)
         {
            --this._info.count;
         }
         if(param1 == null)
         {
            setSheets(null);
            play();
            return;
         }
         this._info = param1;
      }
      
      protected function onLoadError(param1:String) : void
      {
         this._isResLoadReady = true;
      }
      
      public function get isResLoadReady() : Boolean
      {
         return this._isResLoadReady;
      }
      
      public function destroy() : void
      {
         CommonCache.cancelByUrl(this._url,this.onLoadComplete);
         if(this._info)
         {
            --this._info.count;
         }
         super.dispose();
         this._info = null;
         this._url = null;
         this._actionID = 0;
         this._isResLoadReady = false;
      }
   }
}

