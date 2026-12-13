package org.taomee.cache
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class QueueLoader extends EventDispatcher
   {
      
      private static var _instance:QueueLoader;
      
      public static const QUEUE_LOADER_ERROR:String = "queueLoaderError";
      
      public static const QUEUE_LOADER_TIMEOUT:String = "queueLoaderTimeout";
      
      public static const HIGHEST:int = 0;
      
      public static const HIGH:int = 1;
      
      public static const STANDARD:int = 2;
      
      public static const LOW:int = 3;
      
      public static const LOWEST:int = 4;
      
      private var _waitList:Array = [];
      
      private var _isStop:Boolean = false;
      
      private var _loader:QueueStream = new QueueStream();
      
      private var _isCpuing:Boolean = false;
      
      private var _timeoutID:uint;
      
      public var isTrace:Boolean = false;
      
      public var isErrorTrace:Boolean = false;
      
      public function QueueLoader()
      {
         super();
      }
      
      public static function get instance() : QueueLoader
      {
         if(_instance == null)
         {
            _instance = new QueueLoader();
         }
         return _instance;
      }
      
      public function load(param1:String, param2:Function, param3:Function = null, param4:int = 2) : void
      {
         var _loc8_:QueueInfo = null;
         var _loc5_:int = int(this._waitList.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc8_ = this._waitList[_loc6_];
            if(_loc8_.url == param1)
            {
               if(_loc8_.event == param2)
               {
                  return;
               }
            }
            _loc6_++;
         }
         var _loc7_:QueueInfo = new QueueInfo();
         _loc7_.url = param1;
         _loc7_.event = param2;
         _loc7_.error = param3;
         _loc7_.level = param4;
         this._waitList.push(_loc7_);
         this._waitList.sortOn("level",Array.NUMERIC);
         if(this._loader.info)
         {
            if(param4 == HIGHEST)
            {
               if(this._loader.info.level != HIGHEST)
               {
                  this.nextLoad();
               }
            }
         }
         else
         {
            this.nextLoad();
         }
      }
      
      public function addBef(param1:String) : void
      {
         var _loc2_:QueueInfo = null;
         for each(_loc2_ in this._waitList)
         {
            if(_loc2_.url == param1)
            {
               return;
            }
         }
         _loc2_ = new QueueInfo();
         _loc2_.level = LOWEST;
         _loc2_.url = param1;
         this._waitList.push(_loc2_);
         if(this._loader.info == null)
         {
            this.nextLoad();
         }
      }
      
      public function stop() : void
      {
         this._isStop = true;
         this.close();
         this._loader.info = null;
      }
      
      public function play() : void
      {
         if(this._isStop)
         {
            this._isStop = false;
            this.nextLoad();
         }
      }
      
      public function cancelAll() : void
      {
         this.stop();
         this._waitList.length = 0;
      }
      
      public function cancel(param1:String, param2:Function) : void
      {
         var _loc6_:QueueInfo = null;
         if(param2 == null)
         {
            return;
         }
         var _loc3_:int = int(this._waitList.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc6_ = this._waitList[_loc4_];
            if(_loc6_.url == param1)
            {
               if(_loc6_.event == param2)
               {
                  this._waitList.splice(_loc4_,1);
                  break;
               }
            }
            _loc4_++;
         }
         var _loc5_:QueueInfo = this._loader.info;
         if(_loc5_)
         {
            if(_loc5_.url == param1)
            {
               if(_loc5_.event == param2)
               {
                  this.nextLoad();
               }
            }
         }
      }
      
      public function cancelURL(param1:String) : void
      {
         this.remove(param1);
         var _loc2_:QueueInfo = this._loader.info;
         if(_loc2_)
         {
            if(_loc2_.url == param1)
            {
               this.nextLoad();
            }
         }
      }
      
      private function close() : void
      {
         this._loader.removeEventListener(Event.OPEN,this.onOpen);
         this._loader.removeEventListener(Event.COMPLETE,this.onComplete);
         this._loader.removeEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
         this._loader.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onIOError);
         if(this._loader.connected)
         {
            this._loader.close();
         }
      }
      
      private function remove(param1:String) : void
      {
         var _loc4_:QueueInfo = null;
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
               }
            }
            _loc3_++;
         }
      }
      
      private function nextLoad() : void
      {
         var _loc1_:QueueInfo = null;
         clearTimeout(this._timeoutID);
         if(this._isCpuing)
         {
            return;
         }
         if(this._isStop)
         {
            return;
         }
         this.close();
         if(this._waitList.length > 0)
         {
            this._loader.addEventListener(Event.OPEN,this.onOpen);
            this._loader.addEventListener(Event.COMPLETE,this.onComplete);
            this._loader.addEventListener(IOErrorEvent.IO_ERROR,this.onIOError);
            this._loader.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onIOError);
            _loc1_ = this._waitList[0];
            this._loader.info = _loc1_;
            this._loader.load(new URLRequest(_loc1_.url));
            this._timeoutID = setTimeout(this.onTimeout,5000);
            if(this.isTrace)
            {
               trace("QueueLoader.nextLoad:",_loc1_.url);
            }
         }
         else
         {
            this._loader.info = null;
         }
      }
      
      private function onTimeout() : void
      {
         if(this._loader.info)
         {
            if(this._loader.info.timeCount >= 3)
            {
               this.remove(this._loader.info.url);
               dispatchEvent(new Event(QUEUE_LOADER_TIMEOUT));
            }
            else
            {
               ++this._loader.info.timeCount;
            }
            this.nextLoad();
         }
      }
      
      private function onOpen(param1:Event) : void
      {
         clearTimeout(this._timeoutID);
      }
      
      private function onComplete(param1:Event) : void
      {
         var _loc6_:QueueInfo = null;
         this._isCpuing = true;
         var _loc2_:QueueInfo = this._loader.info;
         var _loc3_:ByteArray = new ByteArray();
         this._loader.readBytes(_loc3_);
         this.close();
         this._loader.info = null;
         if(this.isTrace)
         {
            trace("QueueLoader.onComplete:",_loc2_.url);
         }
         var _loc4_:int = int(this._waitList.length);
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = this._waitList[_loc5_];
            if(_loc6_)
            {
               if(_loc6_.url == _loc2_.url)
               {
                  this._waitList.splice(_loc5_,1);
                  _loc5_--;
                  if(_loc6_.event != null)
                  {
                     _loc6_.event(_loc6_.url,_loc3_);
                  }
                  _loc6_.event = null;
                  _loc6_.error = null;
               }
            }
            _loc5_++;
         }
         this._isCpuing = false;
         this.nextLoad();
      }
      
      private function onIOError(param1:Event) : void
      {
         var _loc5_:QueueInfo = null;
         clearTimeout(this._timeoutID);
         this._isCpuing = true;
         var _loc2_:QueueInfo = this._loader.info;
         this.close();
         var _loc3_:int = int(this._waitList.length);
         var _loc4_:* = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = this._waitList[_loc4_];
            if(_loc5_)
            {
               if(_loc5_.url == _loc2_.url)
               {
                  this._waitList.splice(_loc4_,1);
                  _loc4_--;
                  if(_loc5_.error != null)
                  {
                     _loc5_.error(_loc2_.url);
                  }
                  _loc5_.event = null;
                  _loc5_.error = null;
               }
            }
            _loc4_++;
         }
         this._isCpuing = false;
         this.nextLoad();
         dispatchEvent(new Event(QUEUE_LOADER_ERROR));
         if(this.isErrorTrace)
         {
            trace("QueueLoader资源加载路径不正确:" + _loc2_.url);
         }
      }
   }
}

