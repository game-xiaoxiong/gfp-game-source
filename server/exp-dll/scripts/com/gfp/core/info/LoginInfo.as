package com.gfp.core.info
{
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.utils.IPAddress;
   import flash.utils.ByteArray;
   
   public class LoginInfo
   {
      
      private var _ip:String = "10.1.1.24";
      
      private var _port:uint = 3703;
      
      private var _userID:uint = 0;
      
      private var _session:ByteArray = new ByteArray();
      
      private var _friendList:Array;
      
      private var _blackList:Array;
      
      private var _isSave:Boolean = false;
      
      private var _pwd:String = "";
      
      private var _roleTime:uint;
      
      private var _roleEquip:Vector.<SingleEquipInfo>;
      
      private var _fashionEquip:Vector.<SingleEquipInfo>;
      
      private var _vipInfo:VipInfo;
      
      private var _lineType:int;
      
      private var _lastLoginIP:String;
      
      private var _lastLoginTime:int;
      
      private var _lastLoginAddr:String;
      
      private var _currentLoginAddr:String;
      
      private var _flag:uint;
      
      private var _maxOnlineID:int;
      
      private var _fromeGameID:int;
      
      private var _tad:String;
      
      private var _account:String;
      
      public function LoginInfo(param1:String, param2:uint, param3:uint, param4:String, param5:ByteArray, param6:Array, param7:Array, param8:uint, param9:Vector.<SingleEquipInfo>, param10:Vector.<SingleEquipInfo>, param11:Boolean, param12:Object, param13:int, param14:int, param15:int, param16:String, param17:String)
      {
         super();
         this._ip = param1;
         this._port = param2;
         this._userID = param3;
         this._session = param5;
         this._session.length = 16;
         this._friendList = param6;
         this._blackList = param7;
         this._roleTime = param8;
         this._roleEquip = param9;
         this._fashionEquip = param10;
         this._isSave = param11;
         this._pwd = param4;
         this._vipInfo = new VipInfo();
         VipInfo.setFroObject(this._vipInfo,param12);
         this._lineType = param13;
         this._maxOnlineID = param14;
         this._fromeGameID = param15;
         this._tad = param16;
         this._account = param17;
      }
      
      public function get maxOnlineID() : int
      {
         return this._maxOnlineID;
      }
      
      public function setForUnusuallyLoginInfo(param1:Object) : void
      {
         this._lastLoginIP = IPAddress.parseIntToIP(param1["lastLoginIP"]);
         this._lastLoginTime = param1["lastLoginTime"];
         this._lastLoginAddr = param1["lastLoginAddr"];
         this._currentLoginAddr = param1["currentLoginAddr"];
         this._flag = param1["flag"];
      }
      
      public function get account() : String
      {
         return this._account;
      }
      
      public function get ip() : String
      {
         return this._ip;
      }
      
      public function get port() : uint
      {
         return this._port;
      }
      
      public function get userID() : uint
      {
         return this._userID;
      }
      
      public function get session() : ByteArray
      {
         return this._session;
      }
      
      public function get friendList() : Array
      {
         return this._friendList;
      }
      
      public function get blackList() : Array
      {
         return this._blackList;
      }
      
      public function get roleTime() : uint
      {
         return this._roleTime;
      }
      
      public function get cloths() : Vector.<SingleEquipInfo>
      {
         return this._roleEquip;
      }
      
      public function get fashionCloths() : Vector.<SingleEquipInfo>
      {
         return this._fashionEquip;
      }
      
      public function get isSave() : Boolean
      {
         return this._isSave;
      }
      
      public function get pwd() : String
      {
         return this._pwd;
      }
      
      public function get vipInfo() : VipInfo
      {
         return this._vipInfo;
      }
      
      public function get lineType() : int
      {
         return this._lineType;
      }
      
      public function get lastLoginIP() : String
      {
         return this._lastLoginIP;
      }
      
      public function get lastLoginTime() : int
      {
         return this._lastLoginTime;
      }
      
      public function get lastLoginAddr() : String
      {
         return this._lastLoginAddr;
      }
      
      public function get currentLoginAddr() : String
      {
         return this._currentLoginAddr;
      }
      
      public function get flag() : uint
      {
         return this._flag;
      }
      
      public function get fromeGameID() : int
      {
         return this._fromeGameID;
      }
      
      public function get tad() : String
      {
         return this._tad;
      }
   }
}

