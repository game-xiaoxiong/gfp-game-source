package com.gfp.core.cache
{
   import com.gfp.core.utils.ByteArrayUtil;
   import flash.events.*;
   import flash.net.*;
   import flash.utils.*;
   import org.taomee.cache.QueueInfo;
   import org.taomee.cache.QueueStream;
   
   public class MultiChannelLoader extends EventDispatcher
   {
      
      private static var _instance:MultiChannelLoader;
      
      public static const QUEUE_LOADER_TIMEOUT:String = "queueLoaderTimeout";
      
      public static const QUEUE_LOADER_ERROR:String = "queueLoaderError";
      
      public static const HIGHEST:int = 0;
      
      public static const HIGH:int = 1;
      
      public static const STANDARD:int = 2;
      
      public static const LOW:int = 3;
      
      public static const LOWEST:int = 4;
      
      private static const CHANNEL_COUNT:int = 2;
      
      public static var isTrace:Boolean = true;
      
      private var _waitList:Array = new Array();
      
      private var _waitTimeList:Array = [];
      
      private var _multiLoaderVec:Vector.<QueueStream> = new Vector.<QueueStream>();
      
      private var _multiLoadersTag:Array = [];
      
      private var _isStop:Boolean = false;
      
      public function MultiChannelLoader()
      {
         var _loc1_:int = 0;
         while(_loc1_ < CHANNEL_COUNT)
         {
            this._multiLoaderVec[_loc1_] = new QueueStream();
            this._multiLoadersTag[_loc1_] = 0;
            _loc1_++;
         }
         super();
      }
      
      public static function get instance() : MultiChannelLoader
      {
         if(_instance == null)
         {
            _instance = new MultiChannelLoader();
         }
         return _instance;
      }
      
      public function play() : void
      {
         this._isStop = false;
         this.nextLoad();
      }
      
      public function stop() : void
      {
         this._isStop = true;
      }
      
      private function onIOError(param1:Event) : void
      {
         var _loc2_:QueueInfo = null;
         var _loc3_:QueueStream = param1.currentTarget as QueueStream;
         var _loc4_:int = this.getLoaderIndex(_loc3_);
         if(_loc4_ == -1)
         {
            return;
         }
         var _loc5_:QueueInfo = _loc3_.info;
         this.dispathLoaderResult(_loc5_,1);
         this.resetChannel(_loc4_);
         dispatchEvent(new Event(QUEUE_LOADER_ERROR));
         this.nextLoad();
      }
      
      private function onTimeout(param1:int) : void
      {
         var _loc2_:QueueStream = this._multiLoaderVec[param1];
         if(_loc2_.info.timeCount >= 3)
         {
            this.dispathLoaderResult(_loc2_.info,2);
            dispatchEvent(new Event(QUEUE_LOADER_TIMEOUT));
         }
         else
         {
            ++_loc2_.info.timeCount;
         }
         this.resetChannel(param1);
         this.nextLoad();
      }
      
      private function onOpen(param1:Event) : void
      {
         var _loc2_:QueueStream = param1.currentTarget as QueueStream;
         var _loc3_:int = this.getLoaderIndex(_loc2_);
         clearTimeout(this._waitTimeList[_loc3_]);
      }
      
      private function onComplete(param1:Event) : void
      {
         var _loc2_:QueueStream = param1.currentTarget as QueueStream;
         var _loc3_:QueueInfo = _loc2_.info;
         var _loc4_:ByteArray = new ByteArray();
         _loc2_.readBytes(_loc4_);
         var _loc5_:int = this.getLoaderIndex(_loc2_);
         this.dispathLoaderResult(_loc3_,0,_loc4_);
         this.resetChannel(_loc5_);
         this.traceMsg(_loc5_ + "_MultiChannelLoader.onComplete:",_loc3_.url);
         this.nextLoad();
      }
      
      private function resetChannel(param1:int) : void
      {
         this._multiLoadersTag[param1] = 0;
         clearTimeout(this._waitTimeList[param1]);
         this.close(this._multiLoaderVec[param1]);
      }
      
      private function close(param1:QueueStream) : void
      {
         param1.removeEventListener(Event.OPEN,this.onOpen);
         param1.removeEventListener(Event.COMPLETE,this.onComplete);
         param1.removeEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
         param1.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onIOError);
         if(param1.connected)
         {
            param1.close();
         }
         param1.info = null;
      }
      
      public function cancelAll() : void
      {
         var _loc2_:QueueStream = null;
         this.stop();
         var _loc1_:int = 0;
         while(_loc1_ < CHANNEL_COUNT)
         {
            if(this._multiLoadersTag[_loc1_] == 1)
            {
               _loc2_ = this._multiLoaderVec[_loc1_];
               if(_loc2_.connected)
               {
                  _loc2_.close();
               }
               clearTimeout(this._waitTimeList[_loc1_]);
            }
            this._multiLoadersTag[_loc1_] = 0;
            _loc1_++;
         }
         this._waitList = [];
      }
      
      public function cancelURL(param1:String, param2:Function) : void
      {
         var _loc3_:QueueInfo = null;
         var _loc6_:QueueStream = null;
         var _loc7_:QueueInfo = null;
         if(param2 == null)
         {
            return;
         }
         var _loc4_:* = 0;
         while(_loc4_ < this._waitList.length)
         {
            _loc3_ = this._waitList[_loc4_];
            if(_loc3_.url == param1 && _loc3_.event == param2)
            {
               this._waitList.splice(_loc4_,1);
               _loc4_--;
               break;
            }
            _loc4_++;
         }
         var _loc5_:int = 0;
         while(_loc5_ < CHANNEL_COUNT)
         {
            _loc6_ = this._multiLoaderVec[_loc5_];
            _loc7_ = _loc6_.info;
            if((Boolean(_loc7_)) && Boolean(_loc7_.url == param1) && _loc7_.event == param2)
            {
               this.resetChannel(_loc5_);
            }
            _loc5_++;
         }
         this.nextLoad();
      }
      
      public function load(param1:String, param2:Function, param3:Function = null, param4:int = 2) : void
      {
         if(this.checkItemExsit(param1,param2))
         {
            return;
         }
         var _loc5_:QueueInfo = new QueueInfo();
         _loc5_.url = param1;
         _loc5_.event = param2;
         _loc5_.error = param3;
         _loc5_.level = param4;
         this._waitList.push(_loc5_);
         this._waitList.sortOn("level",Array.NUMERIC);
         this.nextLoad();
      }
      
      private function nextLoad() : void
      {
         var _loc1_:QueueInfo = null;
         var _loc3_:QueueStream = null;
         if(this._isStop || this._waitList.length <= 0)
         {
            return;
         }
         var _loc2_:int = this.getNextWaitLoaderIndex();
         if(_loc2_ != -1)
         {
            _loc3_ = this._multiLoaderVec[_loc2_];
            this._waitTimeList[_loc2_] = setTimeout(this.onTimeout,10000,_loc2_);
            this._multiLoadersTag[_loc2_] = 1;
            _loc3_.addEventListener(Event.OPEN,this.onOpen);
            _loc3_.addEventListener(Event.COMPLETE,this.onComplete);
            _loc3_.addEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
            _loc3_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onIOError);
            _loc1_ = this._waitList.shift();
            _loc3_.info = _loc1_;
            _loc3_.load(new URLRequest(_loc1_.url));
            this.traceMsg("MultiChannelLoader.nextLoad:",_loc1_.url);
         }
      }
      
      private function checkItemExsit(param1:String, param2:Function) : Boolean
      {
         var _loc3_:QueueInfo = null;
         var _loc4_:int = 0;
         while(_loc4_ < CHANNEL_COUNT)
         {
            _loc3_ = this._multiLoaderVec[_loc4_].info;
            if(Boolean(_loc3_) && Boolean(_loc3_.url == param1) && _loc3_.event == param2)
            {
               return true;
            }
            _loc4_++;
         }
         var _loc5_:int = 0;
         while(_loc5_ < this._waitList.length)
         {
            _loc3_ = this._waitList[_loc5_];
            if(_loc3_.url == param1 && _loc3_.event == param2)
            {
               return true;
            }
            _loc5_++;
         }
         return false;
      }
      
      private function getLoaderIndex(param1:QueueStream) : int
      {
         var _loc2_:int = 0;
         while(_loc2_ < CHANNEL_COUNT)
         {
            if(this._multiLoaderVec[_loc2_] == param1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      private function getNextWaitLoaderIndex() : int
      {
         var _loc1_:int = 0;
         while(_loc1_ < CHANNEL_COUNT)
         {
            if(this._multiLoadersTag[_loc1_] == 0)
            {
               return _loc1_;
            }
            _loc1_++;
         }
         return -1;
      }
      
      private function dispathLoaderResult(param1:QueueInfo, param2:int, param3:* = null) : void
      {
         var _loc4_:QueueInfo = null;
         if(param2 == 0)
         {
            if(Boolean(param1.event))
            {
               param1.event(param1.url,ByteArrayUtil.clone(param3));
            }
         }
         else if(Boolean(param1.error))
         {
            param1.error(param1.url);
         }
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         while(_loc6_ < this._waitList.length)
         {
            _loc4_ = this._waitList[_loc6_];
            if(_loc4_)
            {
               if(_loc4_.url == param1.url)
               {
                  if(param2 == 0)
                  {
                     if(Boolean(param1.event))
                     {
                        param1.event(_loc4_.url,ByteArrayUtil.clone(param3));
                     }
                  }
                  else if(Boolean(param1.error))
                  {
                     param1.error(_loc4_.url);
                  }
               }
               else
               {
                  _loc5_.push(_loc4_);
               }
            }
            _loc6_++;
         }
         this._waitList = _loc5_;
      }
      
      private function traceMsg(... rest) : void
      {
         if(isTrace)
         {
         }
      }
   }
}

