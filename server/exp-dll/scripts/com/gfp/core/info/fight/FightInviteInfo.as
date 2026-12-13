package com.gfp.core.info.fight
{
   import flash.utils.IDataInput;
   
   public class FightInviteInfo
   {
      
      private var _userID:uint;
      
      private var _nickName:String;
      
      private var _mode:uint;
      
      public function FightInviteInfo(param1:IDataInput)
      {
         super();
         this._userID = param1.readUnsignedInt();
         this._nickName = param1.readUTFBytes(16);
      }
      
      public function get userID() : uint
      {
         return this._userID;
      }
      
      public function get nickName() : String
      {
         return this._nickName;
      }
      
      public function get mode() : uint
      {
         return this._mode;
      }
   }
}

