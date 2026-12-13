package com.gfp.core.info.task
{
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   
   public class TaskBufInfo
   {
      
      private var _taskId:uint;
      
      private var _serverBuf:ByteArray = new ByteArray();
      
      private var _clientBuf:ByteArray = new ByteArray();
      
      private var _conditionFuncs:Array = new Array();
      
      public function TaskBufInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this._taskId = param1.readUnsignedInt();
            param1.readBytes(this._serverBuf,0,20);
            param1.readBytes(this._clientBuf,0,40);
         }
      }
      
      public function create(param1:uint) : void
      {
         this._taskId = param1;
         this._serverBuf.length = 20;
         this._clientBuf.length = 40;
      }
      
      public function get taskId() : uint
      {
         return this._taskId;
      }
      
      public function get serverBuf() : ByteArray
      {
         return this._serverBuf;
      }
      
      public function get clientBuf() : ByteArray
      {
         return this._clientBuf;
      }
      
      public function get conditionFuncs() : Array
      {
         return this._conditionFuncs;
      }
      
      public function readServerBuf(param1:uint) : int
      {
         this._serverBuf.position = param1;
         return this._serverBuf.readByte();
      }
      
      public function readServerProBytes(param1:uint) : ByteArray
      {
         this._serverBuf.position = param1 * 4;
         var _loc2_:ByteArray = new ByteArray();
         this._serverBuf.readBytes(_loc2_,0,4);
         return _loc2_;
      }
      
      public function readClientBuf(param1:uint) : int
      {
         this._clientBuf.position = param1;
         return this._clientBuf.readByte();
      }
      
      public function readClientProBytes(param1:uint) : ByteArray
      {
         this._clientBuf.position = param1 * 4;
         var _loc2_:ByteArray = new ByteArray();
         this._clientBuf.readBytes(_loc2_,0,4);
         return _loc2_;
      }
      
      public function writeClientBuf(param1:int, param2:uint) : void
      {
         this._clientBuf.position = param2;
         this._clientBuf.writeByte(param1);
      }
      
      public function writeClientProBytes(param1:uint, param2:ByteArray) : void
      {
         this._clientBuf.position = param1 * 4;
         param2.length = 4;
         this._clientBuf.writeBytes(param2);
      }
      
      public function resetClientBytes() : void
      {
         this._clientBuf.clear();
         this._clientBuf.length = 40;
      }
   }
}

