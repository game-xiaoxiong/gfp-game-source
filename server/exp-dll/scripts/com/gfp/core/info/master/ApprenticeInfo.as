package com.gfp.core.info.master
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.IDataInput;
   
   public class ApprenticeInfo extends EventDispatcher
   {
      
      public static const APPRENTICE_DATA_CHANGE:String = "APPRENTICE_DATA_CHANGE";
      
      private var _apprenticeId:uint;
      
      private var _apprenticeRoleId:uint;
      
      private var _apprenticeNick:String;
      
      private var _apprenticeLv:uint;
      
      private var _apprenticeType:uint;
      
      private var _apprenticeCreatLv:uint;
      
      private var _apprenticeCreateTime:uint;
      
      private var _apprenticeRewardIndex:uint;
      
      private var _serverId:int;
      
      private var _lastLoginTime:Number = 0;
      
      public function ApprenticeInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.apprenticeId = param1.readUnsignedInt();
            this.apprenticeRoleId = param1.readUnsignedInt();
            this.apprenticeNick = param1.readUTFBytes(16);
            this.apprenticeLv = param1.readUnsignedInt();
            this.apprenticeType = param1.readUnsignedInt();
            this.apprenticeCreatLv = param1.readUnsignedInt();
            this.apprenticeCreateTime = param1.readUnsignedInt();
            this.apprenticeRewardIndex = param1.readUnsignedInt();
         }
      }
      
      public function get apprenticeRewardIndex() : uint
      {
         return this._apprenticeRewardIndex;
      }
      
      public function set apprenticeRewardIndex(param1:uint) : void
      {
         this._apprenticeRewardIndex = param1;
         this.dispatchEvent(new Event(APPRENTICE_DATA_CHANGE));
      }
      
      public function get apprenticeCreateTime() : uint
      {
         return this._apprenticeCreateTime;
      }
      
      public function set apprenticeCreateTime(param1:uint) : void
      {
         this._apprenticeCreateTime = param1;
         this.dispatchEvent(new Event(APPRENTICE_DATA_CHANGE));
      }
      
      public function get apprenticeCreatLv() : uint
      {
         return this._apprenticeCreatLv;
      }
      
      public function set apprenticeCreatLv(param1:uint) : void
      {
         this._apprenticeCreatLv = param1;
         this.dispatchEvent(new Event(APPRENTICE_DATA_CHANGE));
      }
      
      public function get apprenticeType() : uint
      {
         return this._apprenticeType;
      }
      
      public function set apprenticeType(param1:uint) : void
      {
         this._apprenticeType = param1;
         this.dispatchEvent(new Event(APPRENTICE_DATA_CHANGE));
      }
      
      public function get apprenticeLv() : uint
      {
         return this._apprenticeLv;
      }
      
      public function set apprenticeLv(param1:uint) : void
      {
         this._apprenticeLv = param1;
         this.dispatchEvent(new Event(APPRENTICE_DATA_CHANGE));
      }
      
      public function get apprenticeNick() : String
      {
         return this._apprenticeNick;
      }
      
      public function set apprenticeNick(param1:String) : void
      {
         this._apprenticeNick = param1;
         this.dispatchEvent(new Event(APPRENTICE_DATA_CHANGE));
      }
      
      public function get apprenticeRoleId() : uint
      {
         return this._apprenticeRoleId;
      }
      
      public function set apprenticeRoleId(param1:uint) : void
      {
         this._apprenticeRoleId = param1;
         this.dispatchEvent(new Event(APPRENTICE_DATA_CHANGE));
      }
      
      public function get apprenticeId() : uint
      {
         return this._apprenticeId;
      }
      
      public function set apprenticeId(param1:uint) : void
      {
         this._apprenticeId = param1;
         this.dispatchEvent(new Event(APPRENTICE_DATA_CHANGE));
      }
      
      public function get serverId() : int
      {
         return this._serverId;
      }
      
      public function set serverId(param1:int) : void
      {
         this._serverId = param1;
      }
      
      public function get lastLoginTime() : Number
      {
         return this._lastLoginTime;
      }
      
      public function set lastLoginTime(param1:Number) : void
      {
         this._lastLoginTime = param1;
      }
   }
}

