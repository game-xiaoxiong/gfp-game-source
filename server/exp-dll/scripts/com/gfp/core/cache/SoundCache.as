package com.gfp.core.cache
{
   import com.gfp.core.sound.SoundManager;
   import com.gfp.core.utils.ByteArrayUtil;
   import flash.utils.ByteArray;
   import org.taomee.cache.QueueLoader;
   import org.taomee.ds.HashSet;
   import org.taomee.media.mp3.MP3Event;
   import org.taomee.media.mp3.MP3Parser;
   import org.taomee.utils.Delegate;
   
   public class SoundCache
   {
      
      private static var MAX:int = 200;
      
      private static var _instance:SoundCache = new SoundCache();
      
      private var _cacheList:Array = [];
      
      private var _waitList:Array = [];
      
      private var _loaderSet:HashSet = new HashSet();
      
      private var _loaderFunc:Function;
      
      public function SoundCache()
      {
         super();
      }
      
      public static function getSoundInfo(param1:String) : com.gfp.core.cache.SoundInfo
      {
         return _instance.getSoundInfo(param1);
      }
      
      public static function load(param1:String, param2:Function, param3:Function) : void
      {
         _instance.load(param1,param2,param3);
      }
      
      public static function cancel(param1:String, param2:Function) : void
      {
         _instance.cancel(param1,param2);
      }
      
      public static function clearCache() : void
      {
         _instance.clearCache();
      }
      
      public function clearCache() : void
      {
         var _loc1_:com.gfp.core.cache.SoundInfo = null;
         for each(_loc1_ in this._cacheList)
         {
            _loc1_.sound = null;
            _loc1_ = null;
         }
         this._cacheList.length = 0;
      }
      
      public function getSoundInfo(param1:String) : com.gfp.core.cache.SoundInfo
      {
         var _loc2_:com.gfp.core.cache.SoundInfo = null;
         for each(_loc2_ in this._cacheList)
         {
            if(_loc2_.url == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function load(param1:String, param2:Function, param3:Function) : void
      {
         var _loc4_:com.gfp.core.cache.SoundInfo = null;
         if(!SoundManager.isMusicEnable)
         {
            return;
         }
         for each(_loc4_ in this._cacheList)
         {
            if(_loc4_.url == param1)
            {
               if(param2 != null)
               {
                  param2(_loc4_);
               }
               return;
            }
         }
         if(this.isInWaiting(param1,param2,param3))
         {
            return;
         }
         var _loc5_:CacheLoaderInfo = new CacheLoaderInfo();
         _loc5_.events.push(param2);
         _loc5_.errors.push(param3);
         _loc5_.url = param1;
         this._waitList.push(_loc5_);
         ByteArrayLoader.load(param1,this.onLoadComplete,this.onIOError,QueueLoader.STANDARD);
      }
      
      private function isInWaiting(param1:String, param2:Function, param3:Function) : Boolean
      {
         var _loc4_:CacheLoaderInfo = null;
         for each(_loc4_ in this._waitList)
         {
            if(_loc4_.url == param1)
            {
               if(_loc4_.events.indexOf(param2) == -1)
               {
                  _loc4_.events.push(param2);
                  _loc4_.events.push(param3);
               }
               return true;
            }
         }
         return false;
      }
      
      public function cancel(param1:String, param2:Function) : void
      {
         var _loc4_:CacheLoaderInfo = null;
         var _loc6_:int = 0;
         var _loc3_:int = int(this._waitList.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = this._waitList[_loc5_];
            if(_loc4_.url == param1)
            {
               _loc6_ = 0;
               while(_loc6_ < _loc4_.events.length)
               {
                  if(_loc4_.events[_loc6_] == param2)
                  {
                     _loc4_.events.splice(_loc6_,1);
                     break;
                  }
                  _loc6_++;
               }
               if(_loc4_.events.length <= 0)
               {
                  this._waitList.splice(_loc5_,1);
                  ByteArrayLoader.cancel(param1,this.onLoadComplete);
               }
               break;
            }
            _loc5_++;
         }
      }
      
      private function onComplete(param1:String, param2:ByteArray) : void
      {
         param2.position = 0;
         var _loc3_:MP3Parser = new MP3Parser();
         this._loaderSet.add(_loc3_);
         this._loaderFunc = Delegate.create(this.onLoader,param1);
         _loc3_.addEventListener(MP3Event.COMPLETE,this._loaderFunc);
         _loc3_.parse(param2);
      }
      
      private function onLoadComplete(param1:String, param2:ByteArray) : void
      {
         ShareObjectByteCache.refreshSoCache(param1,ByteArrayUtil.clone(param2));
         this.onComplete(param1,param2);
      }
      
      private function onLoader(param1:MP3Event, param2:String) : void
      {
         var _loc6_:CacheLoaderInfo = null;
         var _loc7_:com.gfp.core.cache.SoundInfo = null;
         var _loc8_:com.gfp.core.cache.SoundInfo = null;
         var _loc9_:Function = null;
         var _loc3_:MP3Parser = param1.currentTarget as MP3Parser;
         _loc3_.removeEventListener(MP3Event.COMPLETE,this._loaderFunc);
         this._loaderSet.remove(_loc3_);
         _loc3_.destroy();
         var _loc4_:int = int(this._waitList.length);
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = this._waitList[_loc5_];
            if(_loc6_)
            {
               if(_loc6_.url == param2)
               {
                  this._waitList.splice(_loc5_,1);
                  _loc5_--;
                  for each(_loc8_ in this._cacheList)
                  {
                     if(_loc8_.url == _loc6_.url)
                     {
                        _loc7_ = _loc8_;
                        break;
                     }
                  }
                  if(_loc7_ == null)
                  {
                     _loc7_ = new com.gfp.core.cache.SoundInfo();
                     _loc7_.url = _loc6_.url;
                     _loc7_.sound = param1.sound;
                     this.addCache(_loc7_);
                  }
                  for each(_loc9_ in _loc6_.events)
                  {
                     if(_loc9_ != null)
                     {
                        _loc9_(_loc7_);
                     }
                  }
                  _loc6_.events = null;
                  _loc6_.errors = null;
               }
            }
            _loc5_++;
         }
      }
      
      private function addCache(param1:com.gfp.core.cache.SoundInfo) : void
      {
         if(this._cacheList.length > MAX)
         {
            this._cacheList.shift();
         }
         this._cacheList.push(param1);
      }
      
      private function onIOError(param1:String) : void
      {
         var _loc4_:CacheLoaderInfo = null;
         var _loc5_:Function = null;
         var _loc2_:int = int(this._waitList.length);
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._waitList[_loc3_];
            if(_loc4_)
            {
               if(_loc4_.url == param1)
               {
                  this._waitList.splice(_loc3_,1);
                  _loc3_--;
                  for each(_loc5_ in _loc4_.errors)
                  {
                     if(Boolean(_loc5_))
                     {
                        _loc5_(_loc4_.url);
                     }
                  }
                  _loc4_.events = null;
                  _loc4_.errors = null;
               }
            }
            _loc3_++;
         }
      }
   }
}

