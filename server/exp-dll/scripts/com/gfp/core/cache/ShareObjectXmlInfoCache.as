package com.gfp.core.cache
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.manager.SOManager;
   import com.gfp.core.utils.TimeUtil;
   import com.taomee.plugins.versionManager.TaomeeVersionManager;
   import flash.events.TimerEvent;
   import flash.net.SharedObject;
   import flash.utils.Timer;
   import flash.utils.setInterval;
   
   public class ShareObjectXmlInfoCache
   {
      
      private static var flusTime:Timer;
      
      private static var versionT:uint;
      
      private static var isCacheEnable:Boolean = false;
      
      private static var hasUpdateSO:Vector.<SharedObject> = new Vector.<SharedObject>();
      
      public static var isTraceEnable:Boolean = false;
      
      setup();
      
      public function ShareObjectXmlInfoCache()
      {
         super();
      }
      
      private static function setup() : void
      {
         if(ClientConfig.isRelease())
         {
            isCacheEnable = true;
         }
         versionT = TaomeeVersionManager.VERSION;
         setInterval(checkFlushSo,TimeUtil.getMillisecondByMinute(1));
      }
      
      public static function getCacheInfo(param1:String) : Object
      {
         var _loc2_:Object = getCacheObj(param1);
         if(_loc2_ != null)
         {
            return _loc2_;
         }
         return null;
      }
      
      private static function getCacheObj(param1:String) : Object
      {
         var cacheName:String;
         var resSo:SharedObject = null;
         var resObject:Object = null;
         var url:String = param1;
         if(!isCacheEnable)
         {
            return null;
         }
         cacheName = getCacheNameByUrl(url);
         try
         {
            resSo = getResSO(cacheName);
         }
         catch(e:Error)
         {
         }
         if(resSo == null)
         {
            WebTraceLog.log("[ShareObjectXML]没找到缓存" + url);
            return null;
         }
         if(resSo.data.hasOwnProperty(url))
         {
            resObject = resSo.data[url];
            if(resObject["versionStr"] == versionT)
            {
               WebTraceLog.log("[ShareObjectXML]从缓存中获取到数据:" + url);
               return resObject["info"];
            }
            WebTraceLog.log("[ShareObjectXML]版本不对" + url);
         }
         return null;
      }
      
      public static function refreshSoCache(param1:String, param2:Object) : void
      {
         var _loc4_:Object = null;
         if(!isCacheEnable)
         {
            return;
         }
         var _loc3_:String = getCacheNameByUrl(param1);
         var _loc5_:SharedObject = getResSO(_loc3_);
         if(_loc5_ == null)
         {
            return;
         }
         if(_loc5_.data.hasOwnProperty(param1))
         {
            _loc4_ = _loc5_.data[param1];
            _loc4_["versionStr"] = versionT;
            _loc4_["info"] = param2;
            hasUpdateSO.push(_loc5_);
         }
         else
         {
            _loc4_ = new Object();
            _loc4_["versionStr"] = versionT;
            _loc4_["info"] = param2;
            _loc5_.data[param1] = _loc4_;
            hasUpdateSO.push(_loc5_);
         }
      }
      
      private static function getResSO(param1:String) : SharedObject
      {
         return SOManager.getCommonSO(param1);
      }
      
      private static function getCacheNameByUrl(param1:String) : String
      {
         return SOManager.GF_XML_CACHE + "/" + param1;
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

