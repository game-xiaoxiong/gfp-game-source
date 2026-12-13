package com.gfp.core.cache
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.manager.SOManager;
   import com.gfp.core.utils.HashDictionary;
   import com.gfp.core.utils.TimeUtil;
   import flash.events.TimerEvent;
   import flash.net.SharedObject;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.setInterval;
   
   public class ShareObjectByteCache
   {
      
      private static var flusTime:Timer;
      
      private static var soMap:Dictionary = new Dictionary();
      
      private static var isCacheEnable:Boolean = false;
      
      private static var hasUpdateSO:Vector.<SharedObject> = new Vector.<SharedObject>();
      
      private static var cacheByteArrMap:HashDictionary = new HashDictionary(1000);
      
      public static var isTraceEnable:Boolean = false;
      
      setup();
      
      public function ShareObjectByteCache()
      {
         super();
      }
      
      private static function setup() : void
      {
         if(ClientConfig.isRelease())
         {
            isCacheEnable = true;
         }
         setInterval(checkFlushSo,TimeUtil.getMillisecondByMinute(1));
      }
      
      public static function getCacheByteArry(param1:String) : SharedObjectCacheObj
      {
         var _loc3_:Object = null;
         var _loc2_:SharedObjectCacheObj = cacheByteArrMap.getValue(param1) as SharedObjectCacheObj;
         if(_loc2_)
         {
            return _loc2_;
         }
         _loc3_ = getCacheObj(param1);
         if(_loc3_ != null)
         {
            _loc2_ = createSharedObjectCacheObj(param1,_loc3_);
            cacheByteArrMap.add(param1,_loc2_);
            return _loc2_;
         }
         return null;
      }
      
      public static function getCatchString(param1:String) : String
      {
         var _loc2_:Object = getCacheObj(param1);
         if(_loc2_ != null)
         {
            return _loc2_.toString();
         }
         return null;
      }
      
      private static function getCacheObj(param1:String) : Object
      {
         var cacheName:String;
         var arr:Array;
         var resSo:SharedObject = null;
         var resObject:Object = null;
         var url:String = param1;
         if(!isCacheEnable)
         {
            return null;
         }
         cacheName = getCacheNameByUrl(url);
         arr = url.split("?");
         try
         {
            resSo = getResSO(cacheName);
         }
         catch(e:Error)
         {
         }
         if(resSo == null)
         {
            return null;
         }
         if(resSo.data.hasOwnProperty(arr[0]))
         {
            resObject = resSo.data[arr[0]];
            if(resObject["versionStr"] == arr[1])
            {
               traceMsg("from SO >>>>>>> " + url);
               return resObject["resByteArry"];
            }
         }
         return null;
      }
      
      public static function refreshSoCache(param1:String, param2:Object) : void
      {
         var _loc3_:Object = null;
         if(!isCacheEnable)
         {
            return;
         }
         var _loc4_:Array = param1.split("?");
         var _loc5_:String = getCacheNameByUrl(param1);
         var _loc6_:SharedObject = getResSO(_loc5_);
         if(_loc6_ == null)
         {
            return;
         }
         var _loc7_:SharedObjectCacheObj = createSharedObjectCacheObj(param1,param2);
         if(_loc6_.data.hasOwnProperty(_loc4_[0]))
         {
            _loc3_ = _loc6_.data[_loc4_[0]];
            if(_loc3_["versionStr"] == _loc4_[1])
            {
               return;
            }
            _loc3_["versionStr"] = _loc4_[1];
            _loc3_["resByteArry"] = param2;
            traceMsg("refreshSOCache ====== " + param1);
            hasUpdateSO.push(_loc6_);
            cacheByteArrMap.add(param1,_loc7_);
         }
         else
         {
            _loc3_ = new Object();
            _loc3_["versionStr"] = _loc4_[1];
            _loc3_["resByteArry"] = param2;
            _loc6_.data[_loc4_[0]] = _loc3_;
            hasUpdateSO.push(_loc6_);
            cacheByteArrMap.add(param1,_loc7_);
            traceMsg("addSOCache >>>>>>" + param1);
         }
      }
      
      private static function createSharedObjectCacheObj(param1:String, param2:Object) : SharedObjectCacheObj
      {
         return new SharedObjectCacheObj(param1,param2);
      }
      
      private static function getResSO(param1:String) : SharedObject
      {
         var _loc2_:SharedObject = null;
         if(soMap.hasOwnProperty(param1))
         {
            return soMap[param1];
         }
         _loc2_ = SOManager.getCommonSO(param1);
         soMap[param1] = _loc2_;
         return _loc2_;
      }
      
      private static function getCacheNameByUrl(param1:String) : String
      {
         var _loc2_:Array = param1.split(".");
         return SOManager.GF_RES_CACHE + "/" + _loc2_[0];
      }
      
      private static function traceMsg(param1:String) : void
      {
         if(isTraceEnable)
         {
         }
      }
      
      private static function checkFlushSo() : void
      {
         if(hasUpdateSO.length > 0)
         {
            if(flusTime == null)
            {
               initFlusTime();
            }
            if(!flusTime.running)
            {
               flusTime.start();
            }
         }
         else if(flusTime != null)
         {
            flusTime.stop();
         }
      }
      
      private static function initFlusTime() : void
      {
         flusTime = new Timer(20);
         flusTime.addEventListener(TimerEvent.TIMER,onFlushTimer);
      }
      
      private static function onFlushTimer(param1:TimerEvent) : void
      {
         var _loc2_:SharedObject = null;
         if(hasUpdateSO.length > 0)
         {
            _loc2_ = hasUpdateSO.shift();
            _loc2_.flush();
         }
         else
         {
            flusTime.stop();
         }
      }
   }
}

