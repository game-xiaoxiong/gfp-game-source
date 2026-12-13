package com.gfp.core.cache
{
   import com.gfp.core.utils.ByteArrayUtil;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.utils.ByteArray;
   import org.taomee.cache.QueueLoader;
   import org.taomee.ds.HashMap;
   import org.taomee.ds.HashSet;
   import org.taomee.player.utils.SheetUtil;
   import org.taomee.utils.Delegate;
   
   public class EffectBitmapCache
   {
      
      private static var _instance:EffectBitmapCache = new EffectBitmapCache();
      
      private var _cacheList:Vector.<SpngInfo> = new Vector.<SpngInfo>();
      
      private var _waitList:Vector.<CacheLoaderInfo> = new Vector.<CacheLoaderInfo>();
      
      private var _loaderSet:HashSet = new HashSet();
      
      private var _funcHash:HashMap = new HashMap();
      
      private var _errorHash:HashMap = new HashMap();
      
      private var _isLoading:Boolean = false;
      
      public function EffectBitmapCache()
      {
         super();
      }
      
      public static function getSpngInfoByUrl(param1:String, param2:Function, param3:Function = null) : void
      {
         _instance.getSpngInfoByUrl(param1,param2,param3);
      }
      
      public static function cancel(param1:String, param2:Function) : void
      {
         _instance.cancel(param1,param2);
      }
      
      public static function clearCache() : void
      {
         _instance.clearCache();
      }
      
      public function getSpngInfoByUrl(param1:String, param2:Function, param3:Function = null) : void
      {
         var _loc4_:SpngInfo = null;
         for each(_loc4_ in this._cacheList)
         {
            if(_loc4_.url == param1)
            {
               param2(_loc4_);
               return;
            }
         }
         this.addUrlLoad(param1,param2,param3);
      }
      
      private function addUrlLoad(param1:String, param2:Function, param3:Function) : void
      {
         if(this.isInWaiting(param1,param2,param3))
         {
            return;
         }
         var _loc4_:CacheLoaderInfo = new CacheLoaderInfo();
         _loc4_.events.push(param2);
         _loc4_.errors.push(param3);
         _loc4_.url = param1;
         this._waitList.push(_loc4_);
         if(!this._isLoading)
         {
            this._isLoading = true;
            this.nextLoad();
         }
      }
      
      private function isInWaiting(param1:String, param2:Function, param3:Function) : Boolean
      {
         var _loc4_:CacheLoaderInfo = null;
         if(this._waitList.length == 0)
         {
            this._isLoading = false;
            return false;
         }
         for each(_loc4_ in this._waitList)
         {
            if(_loc4_.url == param1)
            {
               if(_loc4_.events.indexOf(param2) == -1)
               {
                  _loc4_.events.push(param2);
                  _loc4_.errors.push(param3);
               }
               return true;
            }
         }
         return false;
      }
      
      private function nextLoad() : void
      {
         var _loc1_:CacheLoaderInfo = null;
         var _loc2_:String = null;
         var _loc3_:SharedObjectCacheObj = null;
         if(this._waitList.length > 0)
         {
            _loc1_ = this._waitList[0];
            _loc2_ = _loc1_.url;
            _loc3_ = ShareObjectByteCache.getCacheByteArry(_loc2_);
            if(_loc3_)
            {
               this.onComplete(_loc2_,_loc3_.nativeObj as ByteArray);
            }
            else
            {
               ByteArrayLoader.load(_loc2_,this.onLoadComplete,this.onIOError,QueueLoader.STANDARD);
            }
         }
         else
         {
            this._isLoading = false;
         }
      }
      
      private function onIOError(param1:String) : void
      {
         var _loc4_:CacheLoaderInfo = null;
         var _loc5_:Function = null;
         var _loc2_:* = int(this._waitList.length);
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._waitList[_loc3_];
            if(_loc4_)
            {
               if(_loc4_.url == param1)
               {
                  this._waitList.splice(_loc3_,1);
                  _loc2_--;
                  _loc3_--;
                  for each(_loc5_ in _loc4_.errors)
                  {
                     if(_loc5_ != null)
                     {
                        _loc5_(param1);
                     }
                  }
                  _loc4_.events = null;
                  _loc4_.errors = null;
               }
            }
            _loc3_++;
         }
         this.nextLoad();
      }
      
      private function onLoadComplete(param1:String, param2:ByteArray) : void
      {
         ShareObjectByteCache.refreshSoCache(param1,ByteArrayUtil.clone(param2));
         this.onComplete(param1,param2);
      }
      
      private function onComplete(param1:String, param2:ByteArray) : void
      {
         param2.position = 0;
         var _loc3_:Loader = new Loader();
         this._loaderSet.add(_loc3_);
         var _loc4_:Function = Delegate.create(this.onExportResLoader,param1);
         this._funcHash.add(param1,_loc4_);
         _loc3_.contentLoaderInfo.addEventListener(Event.COMPLETE,_loc4_);
         this._errorHash.add(param1,Delegate.create(this.onLoadResIOError,param1,param2));
         _loc3_.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this._errorHash.getValue(param1));
         _loc3_.loadBytes(param2);
      }
      
      private function onLoadResIOError(param1:IOErrorEvent, param2:String, param3:ByteArray) : void
      {
         var _loc6_:CacheLoaderInfo = null;
         var _loc7_:Function = null;
         var _loc4_:int = int(this._waitList.length);
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = this._waitList[_loc5_];
            if(_loc6_ != null && _loc6_.url == param2)
            {
               this._waitList.splice(_loc5_,1);
               _loc5_--;
               for each(_loc7_ in _loc6_.errors)
               {
                  if(_loc7_ != null)
                  {
                     _loc7_(param2);
                  }
               }
               _loc6_.events = null;
               _loc6_.errors = null;
               break;
            }
            _loc5_++;
         }
         this.nextLoad();
      }
      
      private function onExportResLoader(param1:Event, param2:String) : void
      {
         var _loc8_:CacheLoaderInfo = null;
         var _loc9_:SpngInfo = null;
         var _loc10_:Function = null;
         var _loc3_:LoaderInfo = param1.target as LoaderInfo;
         this._loaderSet.remove(_loc3_.loader);
         var _loc4_:Function = this._funcHash.remove(param2);
         if(_loc4_ != null)
         {
            _loc3_.removeEventListener(Event.COMPLETE,_loc4_);
            _loc3_.removeEventListener(IOErrorEvent.IO_ERROR,this._errorHash.remove(param2));
         }
         var _loc5_:* = int(this._waitList.length);
         var _loc6_:* = 0;
         while(_loc6_ < _loc5_)
         {
            _loc8_ = this._waitList[_loc6_];
            if(_loc8_ != null && _loc8_.url == param2)
            {
               this._waitList.splice(_loc6_,1);
               _loc6_--;
               _loc5_--;
               _loc9_ = this.getCacheByUrl(param2);
               if(_loc9_ == null)
               {
                  _loc9_ = new SpngInfo();
                  _loc9_.url = param2;
                  _loc9_.itemID = _loc8_.id;
                  this._cacheList.push(_loc9_);
                  _loc9_.bmpMap = SheetUtil.makeSheetMap(_loc3_.applicationDomain);
               }
               for each(_loc10_ in _loc8_.events)
               {
                  if(_loc10_ != null)
                  {
                     _loc10_(_loc9_);
                  }
               }
               _loc8_.events = null;
               _loc8_.errors = null;
               break;
            }
            _loc6_++;
         }
         var _loc7_:Loader = _loc3_.loader;
         _loc7_.unload();
         _loc7_ = null;
         _loc3_ = null;
         param1 = null;
         this.nextLoad();
      }
      
      public function getCacheByUrl(param1:String) : SpngInfo
      {
         var _loc2_:SpngInfo = null;
         for each(_loc2_ in this._cacheList)
         {
            if(_loc2_.url == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function cancel(param1:String, param2:Function) : void
      {
         var _loc4_:CacheLoaderInfo = null;
         var _loc3_:* = 0;
         while(_loc3_ < this._waitList.length)
         {
            _loc4_ = this._waitList[_loc3_];
            if((Boolean(_loc4_)) && _loc4_.url == param1)
            {
               if(_loc4_.removeEvents(param2))
               {
                  ByteArrayLoader.cancel(_loc4_.url,this.onLoadComplete);
                  this._waitList.splice(_loc3_,1);
                  _loc3_--;
               }
               _loc4_ = null;
            }
            _loc3_++;
         }
         if(this._waitList.length <= 0)
         {
            this._isLoading = false;
         }
      }
      
      public function clearCache() : void
      {
         var _loc3_:SpngInfo = null;
         this.clearWaitList();
         var _loc1_:* = int(this._cacheList.length);
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this._cacheList[_loc2_];
            if(Boolean(_loc3_) && _loc3_.count == 0)
            {
               this._cacheList.splice(_loc2_,1);
               _loc2_--;
               _loc1_--;
               _loc3_.dispose();
               _loc3_ = null;
            }
            _loc2_++;
         }
      }
      
      private function clearWaitList() : void
      {
         var _loc2_:CacheLoaderInfo = null;
         var _loc1_:* = 0;
         while(_loc1_ < this._waitList.length)
         {
            _loc2_ = this._waitList[_loc1_];
            if(_loc2_)
            {
               ByteArrayLoader.cancel(_loc2_.url,this.onLoadComplete);
               _loc2_ = null;
            }
            this._waitList.splice(_loc1_,1);
            _loc1_--;
            _loc1_++;
         }
         if(this._waitList.length == 0)
         {
            this._isLoading = false;
         }
      }
   }
}

