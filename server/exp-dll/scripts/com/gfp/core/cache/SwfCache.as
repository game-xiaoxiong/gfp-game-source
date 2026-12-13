package com.gfp.core.cache
{
   import com.gfp.core.utils.ByteArrayUtil;
   import com.gfp.core.utils.NumberUtil;
   import com.gfp.core.utils.UploadImageUtil;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.sampler.getSize;
   import flash.utils.ByteArray;
   import flash.utils.getQualifiedClassName;
   import org.taomee.cache.QueueLoader;
   import org.taomee.ds.HashMap;
   import org.taomee.ds.HashSet;
   import org.taomee.utils.Delegate;
   import org.taomee.utils.DisplayUtil;
   
   public class SwfCache
   {
      
      private static var _instance:SwfCache = new SwfCache();
      
      private static var MAX:uint = 100;
      
      private var _waitList:Array = [];
      
      private var _cacheList:Array = [];
      
      private var _loaderList:HashSet = new HashSet();
      
      private var _funcHash:HashMap = new HashMap();
      
      private var _loaderFunc:Function;
      
      public function SwfCache()
      {
         super();
      }
      
      public static function getSwfInfo(param1:String, param2:Function, param3:Function = null, param4:String = "item", param5:Boolean = true) : void
      {
         _instance.getSwfInfo(param1,param2,param3,param4,param5);
      }
      
      public static function cancel(param1:String, param2:Function) : void
      {
         _instance.cancel(param1,param2);
      }
      
      public static function getCacheSize() : Number
      {
         var _loc2_:SwfCacheInfo = null;
         var _loc1_:Number = 0;
         for each(_loc2_ in _instance._cacheList)
         {
            _loc1_ += getSize(_loc2_.data);
         }
         return NumberUtil.tranBitToMB(_loc1_);
      }
      
      public static function getCacheInfo(param1:String) : SwfCacheInfo
      {
         return _instance.getCacheInfo(param1);
      }
      
      public function getEffectCache() : Array
      {
         var _loc2_:SwfCacheInfo = null;
         var _loc1_:Array = [];
         for each(_loc2_ in this._cacheList)
         {
            if(_loc2_)
            {
               if(this.isUrlEffect(_loc2_.url))
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         return _loc1_;
      }
      
      public function getCacheInfo(param1:String) : SwfCacheInfo
      {
         var _loc2_:SwfCacheInfo = null;
         for each(_loc2_ in this._cacheList)
         {
            if(_loc2_.url == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function isUrlEffect(param1:String) : Boolean
      {
         if(param1.indexOf("res/effect/") != -1)
         {
            return true;
         }
         return false;
      }
      
      public function clearCache() : void
      {
         var _loc1_:SwfCacheInfo = null;
         for each(_loc1_ in this._cacheList)
         {
            _loc1_.destroy();
            _loc1_ = null;
         }
         this._cacheList.length = 0;
      }
      
      public function getSwfInfo(param1:String, param2:Function, param3:Function = null, param4:String = "item", param5:Boolean = true) : void
      {
         var _loc6_:SwfCacheInfo = null;
         for each(_loc6_ in this._cacheList)
         {
            if(_loc6_.url == param1)
            {
               if(_loc6_.name == param4)
               {
                  param2(_loc6_.toSwfInfo());
                  return;
               }
            }
         }
         this.load(param1,param4,param2,param3,QueueLoader.STANDARD,param5);
      }
      
      public function addBef(param1:String, param2:String = "item") : void
      {
         var _loc3_:SwfCacheInfo = null;
         for each(_loc3_ in this._cacheList)
         {
            if(_loc3_.url == param1)
            {
               if(_loc3_.name == param2)
               {
                  return;
               }
            }
         }
         this.load(param1,param2,null,null);
      }
      
      public function cancel(param1:String, param2:Function) : void
      {
         var _loc3_:Boolean = false;
         var _loc5_:SwfLoaderInfo = null;
         var _loc4_:int = int(this._waitList.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = this._waitList[_loc6_];
            if(_loc5_.url == param1)
            {
               if(_loc5_.event == param2)
               {
                  this._waitList.splice(_loc6_,1);
                  _loc3_ = true;
                  break;
               }
            }
            _loc6_++;
         }
         if(!_loc3_)
         {
            return;
         }
         for each(_loc5_ in this._waitList)
         {
            if(_loc5_.url == param1)
            {
               return;
            }
         }
         ByteArrayLoader.cancel(param1,this.onLoadComplete);
      }
      
      private function load(param1:String, param2:String, param3:Function, param4:Function, param5:int = 3, param6:Boolean = true) : void
      {
         var _loc7_:SwfLoaderInfo = null;
         var _loc8_:SwfLoaderInfo = null;
         var _loc9_:SharedObjectCacheObj = null;
         for each(_loc7_ in this._waitList)
         {
            if(_loc7_.url == param1)
            {
               if(_loc7_.event == param3)
               {
                  return;
               }
            }
         }
         _loc8_ = new SwfLoaderInfo();
         _loc8_.event = param3;
         _loc8_.error = param4;
         _loc8_.url = param1;
         _loc8_.name = param2;
         this._waitList.push(_loc8_);
         _loc9_ = ShareObjectByteCache.getCacheByteArry(param1);
         if(param6 && _loc9_ != null)
         {
            this.onComplete(param1,_loc9_.nativeObj as ByteArray);
         }
         else
         {
            ByteArrayLoader.load(param1,this.onLoadComplete,this.onIOError,QueueLoader.STANDARD);
         }
      }
      
      private function onLoadComplete(param1:String, param2:ByteArray) : void
      {
         ShareObjectByteCache.refreshSoCache(param1,ByteArrayUtil.clone(param2));
         this.onComplete(param1,param2);
      }
      
      private function onComplete(param1:String, param2:ByteArray) : void
      {
         var _loc3_:Loader = new Loader();
         this._funcHash.add(param1,Delegate.create(this.onLoader,param1));
         _loc3_.contentLoaderInfo.addEventListener(Event.COMPLETE,this._funcHash.getValue(param1));
         this._loaderList.add(_loc3_);
         _loc3_.loadBytes(param2);
      }
      
      private function onLoader(param1:Event, param2:String) : void
      {
         var _loc7_:SwfLoaderInfo = null;
         var _loc8_:SwfCacheInfo = null;
         var _loc9_:SwfCacheInfo = null;
         var _loc10_:SwfCacheInfo = null;
         var _loc3_:LoaderInfo = param1.currentTarget as LoaderInfo;
         var _loc4_:Function = this._funcHash.remove(param2);
         if(_loc4_ != null)
         {
            _loc3_.removeEventListener(Event.COMPLETE,_loc4_);
         }
         this._loaderList.remove(_loc3_.loader);
         var _loc5_:int = int(this._waitList.length);
         var _loc6_:* = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = this._waitList[_loc6_];
            if(_loc7_)
            {
               if(_loc7_.url == param2)
               {
                  this._waitList.splice(_loc6_,1);
                  _loc6_--;
                  for each(_loc9_ in this._cacheList)
                  {
                     if(_loc9_.url == param2)
                     {
                        if(_loc9_.name == _loc7_.name)
                        {
                           _loc8_ = _loc9_;
                           break;
                        }
                     }
                  }
                  if(_loc8_ == null)
                  {
                     if(_loc3_.content is Bitmap)
                     {
                        _loc8_ = new SwfCacheInfo();
                        _loc8_.data = (_loc3_.content as Bitmap).bitmapData.clone();
                     }
                     else if(_loc7_.name == "")
                     {
                        _loc8_ = new SwfCacheInfo();
                        _loc8_.data = _loc3_.applicationDomain.getDefinition(getQualifiedClassName(_loc3_.content)) as Class;
                     }
                     else if(_loc3_.applicationDomain.hasDefinition(_loc7_.name))
                     {
                        _loc8_ = new SwfCacheInfo();
                        _loc8_.data = _loc3_.applicationDomain.getDefinition(_loc7_.name) as Class;
                     }
                     if(_loc8_)
                     {
                        _loc8_.url = _loc7_.url;
                        _loc8_.name = _loc7_.name;
                        this._cacheList.push(_loc8_);
                        if(this._cacheList.length > MAX)
                        {
                           _loc10_ = this._cacheList.shift();
                           if(_loc10_.data is BitmapData && (Boolean(_loc10_.url) && Boolean(_loc10_.url.indexOf(UploadImageUtil.DOWNLOAD_IMAGE_URL) == -1)))
                           {
                              BitmapData(_loc10_.data).dispose();
                           }
                           _loc10_.data = null;
                        }
                     }
                  }
                  if(_loc8_)
                  {
                     if(_loc7_.event != null)
                     {
                        _loc7_.event(_loc8_.toSwfInfo());
                     }
                  }
                  else if(_loc7_.error != null)
                  {
                     _loc7_.error(_loc7_.url);
                  }
                  _loc7_.event = null;
                  _loc7_.error = null;
               }
            }
            _loc6_++;
         }
         if(_loc3_.content is MovieClip)
         {
            DisplayUtil.stopAllMovieClip(_loc3_.content as MovieClip);
         }
      }
      
      private function onIOError(param1:String) : void
      {
         var _loc4_:SwfLoaderInfo = null;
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
                  if(_loc4_.error != null)
                  {
                     _loc4_.error(_loc4_.url);
                  }
                  _loc4_.error = null;
                  _loc4_.event = null;
               }
            }
            _loc3_++;
         }
      }
   }
}

