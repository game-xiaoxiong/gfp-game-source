package com.gfp.core.utils
{
   import com.adobe.crypto.MD5;
   import com.adobe.images.PNGEncoder;
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfCacheInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.CommEvent;
   import com.gfp.core.manager.ActivityExchangeCommander;
   import com.gfp.core.manager.ActivityExchangeTimesManager;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.CustomEventMananger;
   import com.gfp.core.manager.FightTeamsManager;
   import com.gfp.core.manager.MainManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.FileFilter;
   import flash.net.FileReference;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.net.URLVariables;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   
   public class UploadImageUtil
   {
      
      private static var _file:FileReference;
      
      private static var _loader:Loader;
      
      private static var _callBack:Function;
      
      private static var _type:int;
      
      private static var _gongHuiId:int;
      
      private static var _transferGongHuiBack:Function;
      
      private static var _uploadBitmapData:BitmapData;
      
      public static const UPDATE_IMAGE_URL:String = "http://118.89.144.227/index.php";
      
      public static const DOWNLOAD_IMAGE_URL:String = "http://118.89.144.227/images";
      
      private static var _filter:FileFilter = new FileFilter("Support All Images:(*.jpeg,*.jpg,*.gif,*.png)","*.jpeg;*.jpg;*.gif;*.png");
      
      public static const UPLOAD_COUNT_SWAP:int = 7954;
      
      public static const UPLOAD_COST_SWAP:int = 7955;
      
      private static var _failData:Dictionary = new Dictionary();
      
      public function UploadImageUtil()
      {
         super();
      }
      
      public static function hasLeftUploadTime() : Boolean
      {
         return ActivityExchangeTimesManager.getTimes(UPLOAD_COST_SWAP) - ActivityExchangeTimesManager.getTimes(UPLOAD_COUNT_SWAP) > 0;
      }
      
      public static function setFailId(param1:int) : void
      {
         _failData[param1] = true;
      }
      
      public static function clearFailId(param1:int) : void
      {
         delete _failData[param1];
      }
      
      public static function isFailIdExsit(param1:int) : Boolean
      {
         if(_failData[param1])
         {
            return true;
         }
         return false;
      }
      
      public static function loadLocalFile(param1:Function, param2:int = 0) : void
      {
         _callBack = param1;
         _type = param2;
         _file = new FileReference();
         _file.addEventListener(Event.SELECT,onSelect);
         _file.browse([_filter]);
      }
      
      private static function onSelect(param1:Event) : void
      {
         _file.removeEventListener(Event.SELECT,onSelect);
         _file.load();
         _file.addEventListener(ProgressEvent.PROGRESS,onLocalImageProgress);
         _file.addEventListener(Event.COMPLETE,onLoadFinish);
      }
      
      private static function onLoadFinish(param1:Event) : void
      {
         _file.removeEventListener(ProgressEvent.PROGRESS,onLocalImageProgress);
         _file.removeEventListener(Event.COMPLETE,onLoadFinish);
         _loader = new Loader();
         _loader.loadBytes(_file.data);
         _loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,onImageLoadIOError);
         _loader.contentLoaderInfo.addEventListener(Event.COMPLETE,loadComplete);
      }
      
      private static function onImageLoadIOError(param1:Event) : void
      {
         _loader.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,onImageLoadIOError);
         _loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,loadComplete);
      }
      
      private static function loadComplete(param1:Event) : void
      {
         _loader.contentLoaderInfo.removeEventListener(IOErrorEvent.IO_ERROR,onImageLoadIOError);
         _loader.contentLoaderInfo.removeEventListener(Event.COMPLETE,loadComplete);
         if(!(_loader.content is Bitmap))
         {
            _loader.unloadAndStop();
            return;
         }
         if(_loader.content.width > 25)
         {
            _loader.content.width = 25;
         }
         if(_loader.content.height > 25)
         {
            _loader.content.height = 25;
         }
         var _loc2_:BitmapData = new BitmapData(_loader.width,_loader.height);
         _loc2_.draw(_loader);
         _loader.unloadAndStop();
         if(_callBack != null)
         {
            _callBack(_loc2_);
         }
      }
      
      private static function onLocalImageProgress(param1:ProgressEvent) : void
      {
      }
      
      public static function getReadIdUrl(param1:int) : String
      {
         param1 = getRealIdLocation(param1);
         return DOWNLOAD_IMAGE_URL + "/" + param1 + ".png";
      }
      
      public static function getRealIdLocation(param1:int) : int
      {
         if(!ClientConfig.isRelease())
         {
            param1 = 1000 * 10000 + param1;
         }
         else if(MainManager.loginInfo.lineType == LineType.LINE_TYPE_CT)
         {
            param1 = 2000 * 10000 + param1;
         }
         else
         {
            param1 = 3000 * 10000 + param1;
         }
         return param1;
      }
      
      public static function uploadGongHuiIcon(param1:int, param2:Function = null) : void
      {
         param1 = getRealIdLocation(param1);
         _gongHuiId = param1;
         _transferGongHuiBack = param2;
         loadLocalFile(loadGongHuiDataBack);
      }
      
      private static function loadGongHuiDataBack(param1:BitmapData) : void
      {
         postGonghuiData(param1,_gongHuiId,null);
      }
      
      public static function postGonghuiData(param1:BitmapData, param2:int, param3:Function) : void
      {
         _gongHuiId = param2;
         if(param3 != null)
         {
            _transferGongHuiBack = param3;
         }
         _uploadBitmapData = param1;
         var _loc4_:Number = new Date().time;
         var _loc5_:ByteArray = PNGEncoder.encode(param1);
         _loc5_.position = 0;
         var _loc6_:URLVariables = new URLVariables();
         _loc6_.union_id = param2;
         _loc6_._timestamp = _loc4_;
         _loc6_._sign = MD5.hash(_loc4_ + "T*32ndf9!hd");
         var _loc7_:String = UPDATE_IMAGE_URL;
         _loc7_ = _loc7_ + ("?" + _loc6_.toString());
         var _loc8_:URLRequest = new URLRequest(_loc7_);
         var _loc9_:URLLoader = new URLLoader();
         _loc8_.method = URLRequestMethod.POST;
         _loc8_.contentType = "application/octet-stream";
         _loc8_.data = _loc5_;
         _loc9_.addEventListener(Event.COMPLETE,completeHandler);
         _loc9_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,ioErrorHandler);
         _loc9_.addEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler);
         _loc9_.dataFormat = URLLoaderDataFormat.BINARY;
         _loc9_.load(_loc8_);
      }
      
      private static function completeHandler(param1:Event) : void
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:SwfCacheInfo = null;
         var _loc2_:URLLoader = URLLoader(param1.target);
         _loc2_.removeEventListener(Event.COMPLETE,completeHandler);
         _loc2_.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,ioErrorHandler);
         _loc2_.removeEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler);
         if(_loc2_.data is ByteArray)
         {
            _loc3_ = (_loc2_.data as ByteArray).readUTFBytes((_loc2_.data as ByteArray).bytesAvailable);
            _loc4_ = TextUtil.parseJson(_loc3_);
            if(_loc4_.hasOwnProperty("\"result\""))
            {
               _loc5_ = _loc4_["\"result\""];
               if(_loc5_ == "0")
               {
                  _loc6_ = SwfCache.getCacheInfo(DOWNLOAD_IMAGE_URL + "/" + _gongHuiId + ".png");
                  if(_loc6_)
                  {
                     _loc6_.data = _uploadBitmapData;
                  }
                  clearFailId(_gongHuiId);
                  ActivityExchangeCommander.exchange(UploadImageUtil.UPLOAD_COUNT_SWAP);
                  FightTeamsManager.instance.teamIconData = _uploadBitmapData;
                  CustomEventMananger.dispatchEvent(new CommEvent(CustomEventMananger.SELF_TEAM_FIGHT_IMAGE_CHANGED,_uploadBitmapData));
                  if(_transferGongHuiBack != null)
                  {
                     _transferGongHuiBack(_uploadBitmapData);
                  }
               }
               else
               {
                  AlertManager.showSimpleAlarm("上传图片错误。" + _loc3_);
               }
            }
         }
      }
      
      private static function ioErrorHandler(param1:Event) : void
      {
         var _loc2_:URLLoader = URLLoader(param1.target);
         _loc2_.removeEventListener(Event.COMPLETE,completeHandler);
         _loc2_.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,ioErrorHandler);
         _loc2_.removeEventListener(IOErrorEvent.IO_ERROR,ioErrorHandler);
      }
   }
}

