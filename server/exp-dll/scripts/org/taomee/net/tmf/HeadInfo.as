package org.taomee.net.tmf
{
   import flash.utils.IDataInput;
   
   public class HeadInfo
   {
      
      protected var _commandID:uint;
      
      protected var _userID:uint;
      
      protected var _result:uint;
      
      protected var _error:uint;
      
      public function HeadInfo(param1:IDataInput = null)
      {
         super();
         if(param1 != null)
         {
            this._commandID = param1.readUnsignedShort();
            this._userID = param1.readUnsignedInt();
            this._result = param1.readUnsignedInt();
            this._error = param1.readUnsignedInt();
         }
      }
      
      public function get commandID() : uint
      {
         return this._commandID;
      }
      
      public function get userID() : uint
      {
         return this._userID;
      }
      
      public function get result() : uint
      {
         return this._result;
      }
      
      public function get error() : uint
      {
         return this._error;
      }
   }
}

