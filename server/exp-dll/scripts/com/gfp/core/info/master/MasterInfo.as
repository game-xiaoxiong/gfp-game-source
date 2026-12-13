package com.gfp.core.info.master
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.IDataInput;
   
   public class MasterInfo extends EventDispatcher
   {
      
      public static const MASTERINFO_DATA_CHANGE:String = "MASTERINFO_DATA_CHANGE";
      
      private var _masterId:uint;
      
      private var _masterRoleId:uint;
      
      private var _masterNick:String;
      
      private var _masterLv:uint;
      
      private var _masterType:uint;
      
      private var _masterReward:uint;
      
      public function MasterInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.masterId = param1.readUnsignedInt();
            this.masterRoleId = param1.readUnsignedInt();
            this.masterNick = param1.readUTFBytes(16);
            this.masterLv = param1.readUnsignedInt();
            this.masterType = param1.readUnsignedInt();
            this.masterReward = param1.readUnsignedInt();
         }
      }
      
      public function get masterReward() : uint
      {
         return this._masterReward;
      }
      
      public function set masterReward(param1:uint) : void
      {
         this._masterReward = param1;
         this.dispatchEvent(new Event(MASTERINFO_DATA_CHANGE));
      }
      
      public function get masterType() : uint
      {
         return this._masterType;
      }
      
      public function set masterType(param1:uint) : void
      {
         this._masterType = param1;
         this.dispatchEvent(new Event(MASTERINFO_DATA_CHANGE));
      }
      
      public function get masterLv() : uint
      {
         return this._masterLv;
      }
      
      public function set masterLv(param1:uint) : void
      {
         this._masterLv = param1;
         this.dispatchEvent(new Event(MASTERINFO_DATA_CHANGE));
      }
      
      public function get masterNick() : String
      {
         return this._masterNick;
      }
      
      public function set masterNick(param1:String) : void
      {
         this._masterNick = param1;
         this.dispatchEvent(new Event(MASTERINFO_DATA_CHANGE));
      }
      
      public function get masterRoleId() : uint
      {
         return this._masterRoleId;
      }
      
      public function set masterRoleId(param1:uint) : void
      {
         this._masterRoleId = param1;
         this.dispatchEvent(new Event(MASTERINFO_DATA_CHANGE));
      }
      
      public function get masterId() : uint
      {
         return this._masterId;
      }
      
      public function set masterId(param1:uint) : void
      {
         this._masterId = param1;
         this.dispatchEvent(new Event(MASTERINFO_DATA_CHANGE));
      }
   }
}

