package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class OnLineInfo
   {
      
      private var _userID:uint;
      
      private var _roleTime:uint;
      
      private var _roleType:int;
      
      private var _roleLv:uint;
      
      private var _serverID:uint;
      
      private var _mapID:uint;
      
      private var _vip:uint;
      
      public var homeLvl:uint;
      
      public function OnLineInfo(param1:IDataInput = null)
      {
         super();
         this._userID = param1.readUnsignedInt();
         this._roleTime = param1.readUnsignedInt();
         this._roleType = param1.readUnsignedInt();
         this._roleLv = param1.readUnsignedInt();
         this._vip = param1.readUnsignedInt();
         this._serverID = param1.readUnsignedInt();
         this.homeLvl = param1.readUnsignedInt();
         this.homeLvl = this.homeLvl > 10 ? 10 : this.homeLvl;
      }
      
      public function get userID() : uint
      {
         return this._userID;
      }
      
      public function get serverID() : uint
      {
         return this._serverID;
      }
      
      public function get roleTime() : uint
      {
         return this._roleTime;
      }
      
      public function get roleType() : int
      {
         return this._roleType;
      }
      
      public function get roleLv() : uint
      {
         return this._roleLv;
      }
      
      public function get mapID() : uint
      {
         return this._mapID;
      }
      
      public function get vip() : uint
      {
         return this._vip;
      }
   }
}

