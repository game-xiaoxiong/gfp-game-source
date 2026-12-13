package org.taomee.net
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.ProgressEvent;
   import flash.net.Socket;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import org.taomee.net.tmf.HeadInfo;
   import org.taomee.net.tmf.TMF;
   
   public class SocketImpl extends Socket
   {
      
      public static const PACKAGE_MAX:uint = 8388608;
      
      public static var headClass:Class = HeadInfo;
      
      public static var headLength:uint = 18;
      
      public var userId:uint = 0;
      
      public var delayId:uint = 0;
      
      private var _delayTime:uint = 0;
      
      private var _delayRecord:Number;
      
      protected var _result:uint = 0;
      
      private var _packageLength:uint;
      
      private var _headInfo:HeadInfo;
      
      private var _dataLength:uint;
      
      private var _isGetHead:Boolean = true;
      
      private var _host:String;
      
      private var _port:int;
      
      private var _cmdDispatcher:EventDispatcher = new EventDispatcher();
      
      private var _errorDispatcher:EventDispatcher = new EventDispatcher();
      
      private var _blockSet:Dictionary = new Dictionary();
      
      private var _blockDataList:Array = [];
      
      private var _intermitSet:Dictionary = new Dictionary();
      
      public function SocketImpl()
      {
         super();
      }
      
      public function dispose() : void
      {
         this._cmdDispatcher = null;
         this._errorDispatcher = null;
         this._headInfo = null;
         this._blockSet = null;
         this._blockDataList = null;
         this._intermitSet = null;
      }
      
      private function get host() : String
      {
         return this._host;
      }
      
      private function get port() : int
      {
         return this._port;
      }
      
      public function send(param1:uint, param2:Array = null, param3:String = null) : void
      {
         var _loc4_:ByteArray = null;
         var _loc5_:uint = 0;
         if(param2 != null && param2.length > 0)
         {
            _loc4_ = RequestPacker.createBody(param2,param3);
            _loc5_ = _loc4_.length + headLength;
            this.parseResult(param1,_loc5_,_loc4_);
            writeBytes(RequestPacker.createHead(_loc5_,param1,this.userId,this._result,param3));
            writeBytes(_loc4_);
            flush();
            this.parselogger(LoggerType.OUTPUT,param1,_loc4_.length);
         }
         else
         {
            this.parseResult(param1,headLength);
            writeBytes(RequestPacker.createHead(headLength,param1,this.userId,this._result,param3));
            flush();
            this.parselogger(LoggerType.OUTPUT,param1,0);
         }
      }
      
      override public function connect(param1:String, param2:int) : void
      {
         this._result = 0;
         this._host = param1;
         this._port = param2;
         super.connect(param1,param2);
         addEventListener(ProgressEvent.SOCKET_DATA,this.onData);
         this.parselogger(LoggerType.CONNECT,0,0);
      }
      
      override public function close() : void
      {
         removeEventListener(ProgressEvent.SOCKET_DATA,this.onData);
         if(connected)
         {
            super.close();
         }
         this._host = "";
         this._port = -1;
         this._result = 0;
      }
      
      public function blockCommand(param1:uint) : void
      {
         this._blockSet[param1] = true;
      }
      
      public function releaseCommand(param1:uint) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = 0;
         var _loc4_:BlockInfo = null;
         if(param1 in this._blockSet)
         {
            delete this._blockSet[param1];
            _loc2_ = int(this._blockDataList.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc4_ = this._blockDataList[_loc3_];
               if(_loc4_)
               {
                  if(_loc4_.headInfo.commandID == param1)
                  {
                     if(_loc4_.headInfo.error != 0)
                     {
                        this.outputError(_loc4_.headInfo);
                     }
                     else
                     {
                        this.outputCommand(_loc4_.headInfo,_loc4_.data);
                     }
                     this._blockDataList.splice(_loc3_,1);
                     _loc3_--;
                  }
               }
               _loc3_++;
            }
         }
      }
      
      public function intermitCommand(param1:uint) : void
      {
         this._intermitSet[param1] = true;
      }
      
      public function restoreCommand(param1:uint) : void
      {
         if(param1 in this._intermitSet)
         {
            delete this._intermitSet[param1];
         }
      }
      
      public function syncDelay() : void
      {
         if(this.delayId > 0)
         {
            this.send(this.delayId);
            this._delayRecord = new Date().time;
         }
      }
      
      public function get delayTime() : uint
      {
         return this._delayTime;
      }
      
      public function addCommandListener(param1:uint, param2:Function, param3:Boolean = false, param4:int = 0) : void
      {
         this._cmdDispatcher.addEventListener(param1.toString(),param2,param3,param4);
      }
      
      public function removeCommandListener(param1:uint, param2:Function, param3:Boolean = false) : void
      {
         this._cmdDispatcher.removeEventListener(param1.toString(),param2,param3);
      }
      
      public function dispatchCommand(param1:uint, param2:HeadInfo, param3:Object = null) : Boolean
      {
         if(this._cmdDispatcher.hasEventListener(param1.toString()))
         {
            return this._cmdDispatcher.dispatchEvent(new SocketEvent(param1.toString(),param2,param3));
         }
         return false;
      }
      
      public function hasCommandListener(param1:uint) : Boolean
      {
         return this._cmdDispatcher.hasEventListener(param1.toString());
      }
      
      public function addErrorListener(param1:uint, param2:Function, param3:Boolean = false, param4:int = 0) : void
      {
         this._errorDispatcher.addEventListener(param1.toString(),param2,param3,param4);
      }
      
      public function removeErrorListener(param1:uint, param2:Function, param3:Boolean = false) : void
      {
         this._errorDispatcher.removeEventListener(param1.toString(),param2,param3);
      }
      
      public function dispatchError(param1:uint, param2:HeadInfo) : Boolean
      {
         if(this._errorDispatcher.hasEventListener(param1.toString()))
         {
            return this._errorDispatcher.dispatchEvent(new SocketEvent(param1.toString(),param2));
         }
         return false;
      }
      
      public function hasErrorListener(param1:uint) : Boolean
      {
         return this._errorDispatcher.hasEventListener(param1.toString());
      }
      
      protected function parseResult(param1:uint, param2:uint, param3:ByteArray = null) : void
      {
         ++this._result;
      }
      
      protected function parselogger(param1:String, param2:uint, param3:uint) : void
      {
         trace(param1,param2,param3);
      }
      
      private function outputError(param1:HeadInfo) : void
      {
         this.dispatchError(param1.commandID,this._headInfo);
         dispatchEvent(new SocketEvent(SocketEvent.SOCKET_ERROR,param1));
      }
      
      protected function outputCommand(param1:HeadInfo, param2:ByteArray = null) : void
      {
         var _loc3_:Class = null;
         if(param2 == null)
         {
            this.dispatchCommand(param1.commandID,param1);
         }
         else
         {
            _loc3_ = TMF.getClass(param1.commandID);
            this.dispatchCommand(param1.commandID,param1,new _loc3_(param2));
         }
      }
      
      private function parseIntermit(param1:uint) : Boolean
      {
         if(param1 in this._intermitSet)
         {
            return true;
         }
         return false;
      }
      
      private function onData(param1:Event) : void
      {
         var _loc2_:ByteArray = null;
         while(bytesAvailable > 0)
         {
            if(this._isGetHead)
            {
               if(bytesAvailable < headLength)
               {
                  break;
               }
               this._packageLength = readUnsignedInt();
               if(this._packageLength < headLength || this._packageLength > PACKAGE_MAX)
               {
                  dispatchEvent(new SocketEvent(SocketEvent.SOCKET_ERROR,null));
                  readBytes(new ByteArray());
                  return;
               }
               this._headInfo = new headClass(this);
               this._dataLength = this._packageLength - headLength;
               if(this.delayId > 0)
               {
                  if(this._headInfo.commandID == this.delayId)
                  {
                     this._delayTime = new Date().time - this._delayRecord >> 1;
                  }
               }
               if(this.parseIntermit(this._headInfo.commandID))
               {
                  if(this._dataLength > 0)
                  {
                     this._isGetHead = false;
                  }
               }
               else if(this._headInfo.error != 0)
               {
                  if(this._headInfo.commandID in this._blockSet)
                  {
                     this._blockDataList.push(new BlockInfo(this._headInfo));
                  }
                  else
                  {
                     this.outputError(this._headInfo);
                  }
                  if(!connected)
                  {
                     break;
                  }
               }
               else
               {
                  this.parselogger(LoggerType.INPUT,this._headInfo.commandID,this._dataLength);
                  if(this._dataLength == 0)
                  {
                     if(this._headInfo.commandID in this._blockSet)
                     {
                        this._blockDataList.push(new BlockInfo(this._headInfo));
                     }
                     else
                     {
                        this.outputCommand(this._headInfo);
                     }
                     if(!connected)
                     {
                        break;
                     }
                  }
                  else
                  {
                     this._isGetHead = false;
                  }
               }
            }
            else
            {
               if(bytesAvailable < this._dataLength)
               {
                  break;
               }
               _loc2_ = new ByteArray();
               _loc2_.endian = endian;
               readBytes(_loc2_,0,this._dataLength);
               this._isGetHead = true;
               if(!this.parseIntermit(this._headInfo.commandID))
               {
                  if(this._headInfo.commandID in this._blockSet)
                  {
                     this._blockDataList.push(new BlockInfo(this._headInfo,_loc2_));
                  }
                  else
                  {
                     this.outputCommand(this._headInfo,_loc2_);
                  }
                  if(!connected)
                  {
                     break;
                  }
               }
            }
         }
      }
   }
}

