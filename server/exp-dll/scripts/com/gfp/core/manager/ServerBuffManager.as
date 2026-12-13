package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.sound.SoundManager;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class ServerBuffManager
   {
      
      private static var _instance:ServerBuffManager;
      
      public static const SERVER_BUFF_READY:String = "server_buff_ready";
      
      public static const SERVER_BUFF_UPDATE:String = "server_buff_update";
      
      public static const KeyBoardControlIndex:int = 0;
      
      public static const muiscEnableIndex:int = 1;
      
      public static const deffaultEquiptIndex:int = 5;
      
      public static const PAY_PASSWORD_INDEX:int = 3;
      
      public static const ALLOW_PVP_INVITE:int = 4;
      
      public static const MULTI_GROUP_INVITE:int = 6;
      
      private var _ed:EventDispatcher = new EventDispatcher();
      
      private var buffContent:ByteArray;
      
      private var _keyBoardControlType:int = 1;
      
      private var _isMusicEnable:Boolean = true;
      
      private var _isDisplayDeffaultEquipt:Boolean = true;
      
      private var _isOpenPayPassword:Boolean = false;
      
      private var _isAllowPvp:Boolean = true;
      
      private var _isRefuseGoupInvite:Boolean = true;
      
      public function ServerBuffManager()
      {
         super();
      }
      
      public static function get instance() : ServerBuffManager
      {
         if(_instance == null)
         {
            _instance = new ServerBuffManager();
         }
         return _instance;
      }
      
      public function setup() : void
      {
         SocketConnection.addCmdListener(CommandID.SERVER_BUFF_READ,this.onGetServerBuff);
         SocketConnection.send(CommandID.SERVER_BUFF_READ);
      }
      
      private function onGetServerBuff(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.SERVER_BUFF_READ,this.onGetServerBuff);
         this.buffContent = param1.data as ByteArray;
         this.buffContent.position = 0;
         this._keyBoardControlType = this.buffContent.readByte();
         if(this._keyBoardControlType == 0 && MainManager.actorInfo.createTime > 1355673600)
         {
            this._keyBoardControlType = KeyController.CONTROL_WASD;
         }
         this._keyBoardControlType = this._keyBoardControlType == 0 ? 1 : this._keyBoardControlType;
         var _loc2_:int = this.buffContent.readByte();
         this._isMusicEnable = _loc2_ == 0 ? true : false;
         SoundManager.setMusicEnable(this._isMusicEnable);
         this.buffContent.readByte();
         var _loc3_:int = this.buffContent.readByte();
         this._isOpenPayPassword = _loc3_ == 0 ? false : true;
         this._isAllowPvp = this.buffContent.readByte() == 1 ? false : true;
         var _loc4_:int = this.buffContent.readByte();
         this._isDisplayDeffaultEquipt = _loc4_ == 1 ? true : false;
         this._isRefuseGoupInvite = this.buffContent.readByte() == 1;
         this.dispatchEvent(SERVER_BUFF_READY);
      }
      
      public function setKeyBoardControl(param1:int) : void
      {
         this.buffContent.position = KeyBoardControlIndex;
         this.buffContent.writeByte(param1);
         this._keyBoardControlType = param1;
         this.updateBuff(KeyBoardControlIndex);
      }
      
      public function setMusicEnable(param1:Boolean) : void
      {
         this.buffContent.position = muiscEnableIndex;
         var _loc2_:int = param1 ? 0 : 1;
         this.buffContent.writeByte(_loc2_);
         this._isMusicEnable = param1;
         this.updateBuff(muiscEnableIndex);
      }
      
      public function setDeffaultEquipt(param1:Boolean) : void
      {
         this.buffContent.position = deffaultEquiptIndex;
         var _loc2_:int = param1 ? 1 : 0;
         this.buffContent.writeByte(_loc2_);
         this._isDisplayDeffaultEquipt = param1;
         this.updateBuff(deffaultEquiptIndex);
      }
      
      public function setPayPasswordState(param1:Boolean) : void
      {
         this.buffContent.position = PAY_PASSWORD_INDEX;
         var _loc2_:int = param1 ? 1 : 0;
         this.buffContent.writeByte(_loc2_);
         this._isOpenPayPassword = param1;
         this.updateBuff(PAY_PASSWORD_INDEX);
      }
      
      public function setAllowPvpState(param1:Boolean) : void
      {
         this.buffContent.position = ALLOW_PVP_INVITE;
         var _loc2_:int = param1 ? 0 : 1;
         this.buffContent.writeByte(_loc2_);
         this._isAllowPvp = param1;
         this.updateBuff(ALLOW_PVP_INVITE);
      }
      
      public function setRefuseGroupInviteState(param1:Boolean) : void
      {
         this.buffContent.position = MULTI_GROUP_INVITE;
         var _loc2_:int = param1 ? 1 : 0;
         this.buffContent.writeByte(_loc2_);
         this._isRefuseGoupInvite = param1;
         this.updateBuff(MULTI_GROUP_INVITE);
      }
      
      private function updateBuff(param1:int) : void
      {
         SocketConnection.addCmdListener(CommandID.SERVER_BUFF_UPDATE,this.onBuffUpdate);
         SocketConnection.send(CommandID.SERVER_BUFF_UPDATE,param1,this.buffContent);
      }
      
      private function onBuffUpdate(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         this.dispatchEvent(SERVER_BUFF_UPDATE + "_" + _loc3_);
      }
      
      public function addReadyListener(param1:String, param2:Function) : void
      {
         this._ed.addEventListener(param1,param2);
      }
      
      public function addUpdateListener(param1:int, param2:Function) : void
      {
         this._ed.addEventListener(SERVER_BUFF_UPDATE + "_" + param1,param2);
      }
      
      public function removeUpdateListener(param1:int, param2:Function) : void
      {
         this.removeListener(SERVER_BUFF_UPDATE + "_" + param1,param2);
      }
      
      public function removeListener(param1:String, param2:Function) : void
      {
         this._ed.removeEventListener(param1,param2);
      }
      
      public function dispatchEvent(param1:String) : void
      {
         if(this.hasListener(param1))
         {
            this._ed.dispatchEvent(new Event(param1));
         }
      }
      
      public function hasListener(param1:String) : Boolean
      {
         return this._ed.hasEventListener(param1);
      }
      
      public function get keyBoardControlType() : int
      {
         return this._keyBoardControlType;
      }
      
      public function get isMusicEnable() : Boolean
      {
         return this._isMusicEnable;
      }
      
      public function get isDisplayDeffaultEquipt() : Boolean
      {
         return this._isDisplayDeffaultEquipt;
      }
      
      public function get isOpenPayPassword() : Boolean
      {
         return this._isOpenPayPassword;
      }
      
      public function get isAllowPvp() : Boolean
      {
         return this._isAllowPvp;
      }
      
      public function get isRefuseGroupInvite() : Boolean
      {
         return this._isRefuseGoupInvite;
      }
   }
}

