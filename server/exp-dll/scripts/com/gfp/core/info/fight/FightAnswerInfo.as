package com.gfp.core.info.fight
{
   import flash.utils.IDataInput;
   
   public class FightAnswerInfo
   {
      
      private var _userID:uint;
      
      private var _nickName:String;
      
      private var _result:uint;
      
      public function FightAnswerInfo(param1:IDataInput)
      {
         super();
         this._userID = param1.readUnsignedInt();
         this._nickName = param1.readUTFBytes(16);
         this._result = uint(param1.readBoolean());
      }
      
      public function get userID() : uint
      {
         return this._userID;
      }
      
      public function get nickName() : String
      {
         return this._nickName;
      }
      
      public function get result() : uint
      {
         return this._result;
      }
   }
}

