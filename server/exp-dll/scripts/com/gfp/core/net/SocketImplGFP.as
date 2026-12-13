package com.gfp.core.net
{
   import com.gfp.core.encrypt.AutoHideInt;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import org.taomee.net.LoggerType;
   import org.taomee.net.SocketImpl;
   import org.taomee.net.tmf.HeadInfo;
   
   public class SocketImplGFP extends SocketImpl
   {
      
      private static var growthNum:AutoHideInt = new AutoHideInt(0,10000);
      
      private var _unencryptSet:Dictionary = new Dictionary();
      
      public var logEnabled:Boolean = true;
      
      public function SocketImplGFP()
      {
         super();
      }
      
      public function blockEncrypt(param1:int) : void
      {
         this._unencryptSet[param1] = true;
      }
      
      override protected function parseResult(param1:uint, param2:uint, param3:ByteArray = null) : void
      {
         if(param1 == 999)
         {
            _result = 0;
            return;
         }
         if(param3 == null)
         {
            param3 = new ByteArray();
         }
         var _loc4_:uint = this.getCrc(param3);
         _result = _result - Math.floor(_result / 7) + 151 + param2 % SocketConnection.fuckNum.value + param1 % SocketConnection.shitNum.value + _loc4_;
      }
      
      private function getCrc(param1:ByteArray) : uint
      {
         var _loc2_:int = int(param1.length);
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = uint((_loc3_ ^ param1[_loc4_]) & 0xFF);
            _loc4_++;
         }
         return _loc3_ & 0xFFFFFFFF;
      }
      
      override protected function outputCommand(param1:HeadInfo, param2:ByteArray = null) : void
      {
         if(param2)
         {
            param2 = MessageEncrypt.decrypt(param2);
         }
         super.outputCommand(param1,param2);
      }
      
      override public function send(param1:uint, param2:Array = null, param3:String = null) : void
      {
         var _loc5_:ByteArray = null;
         var _loc6_:uint = 0;
         var _loc7_:ByteArray = null;
         var _loc4_:ByteArray = new ByteArray();
         if(param2 != null && param2.length > 0)
         {
            _loc5_ = RequestPacker.createBody(param2,param3);
            _loc6_ = _loc5_.length + headLength;
            this.parseResult(param1,_loc6_,_loc5_);
            if(!(param1 in this._unencryptSet))
            {
               _loc5_ = MessageEncrypt.encrypt(_loc5_);
            }
            _loc6_ = _loc5_.length + headLength;
            _loc7_ = RequestPacker.createHead(_loc6_,param1,userId,growthNum.value,_result,param3);
            _loc4_.writeBytes(_loc7_);
            _loc4_.writeBytes(_loc5_);
         }
         else
         {
            this.parseResult(param1,headLength);
            _loc4_.writeBytes(RequestPacker.createHead(headLength,param1,userId,growthNum.value,_result,param3));
         }
         writeBytes(_loc4_);
         flush();
         growthNum.value += 1;
         this.parselogger(LoggerType.OUTPUT,param1,_loc4_.length);
      }
      
      override protected function parselogger(param1:String, param2:uint, param3:uint) : void
      {
         if(this.logEnabled)
         {
            super.parselogger(param1,param2,param3);
         }
      }
   }
}

import flash.utils.ByteArray;

class RequestPacker
{
   
   public function RequestPacker()
   {
      super();
   }
   
   internal static function createHead(param1:uint, param2:uint, param3:uint, param4:int, param5:int, param6:String) : ByteArray
   {
      var _loc7_:ByteArray = new ByteArray();
      if(param6 != null && param6 != "")
      {
         _loc7_.endian = param6;
      }
      _loc7_.writeUnsignedInt(param1);
      _loc7_.writeShort(param2);
      _loc7_.writeUnsignedInt(param3);
      _loc7_.writeInt(param5);
      _loc7_.writeInt(param4);
      return _loc7_;
   }
   
   internal static function createBody(param1:Array, param2:String) : ByteArray
   {
      var _loc4_:* = undefined;
      var _loc3_:ByteArray = new ByteArray();
      if(param2 != null && param2 != "")
      {
         _loc3_.endian = param2;
      }
      for each(_loc4_ in param1)
      {
         if(_loc4_ is String)
         {
            _loc3_.writeUTFBytes(_loc4_);
         }
         else if(_loc4_ is ByteArray)
         {
            _loc3_.writeBytes(_loc4_);
         }
         else
         {
            _loc3_.writeUnsignedInt(_loc4_);
         }
      }
      return _loc3_;
   }
}
