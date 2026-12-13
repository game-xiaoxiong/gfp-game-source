package com.gfp.core.manager
{
   import com.adobe.crypto.MD5;
   import com.gfp.core.CommandID;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.ClientType;
   import com.gfp.core.utils.TextFormatUtil;
   import com.gfp.core.utils.WebURLUtil;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class PayPasswordManager extends EventDispatcher
   {
      
      private static var _instance:PayPasswordManager;
      
      public static const ON_GET_ISSET_PAYPASSWORD:String = "ON_get_isSet_PayPassword";
      
      private var _callbackFunc:Function;
      
      private var _isChecking:Boolean = false;
      
      private var _isOpenPayPassword:Boolean = false;
      
      private var _isSetPayPassword:Boolean = false;
      
      private var _isReqSetPayPassword:Boolean = false;
      
      private var _isSwitchPwd:Boolean = false;
      
      public function PayPasswordManager()
      {
         super();
         if(ClientConfig.clientType == ClientType.KAIXIN)
         {
            this._isChecking = true;
         }
      }
      
      public static function get instance() : PayPasswordManager
      {
         if(_instance == null)
         {
            _instance = new PayPasswordManager();
         }
         return _instance;
      }
      
      public function get isSetPayPassword() : Boolean
      {
         return this._isSetPayPassword;
      }
      
      public function showPasswordCheckPanel(param1:Function) : void
      {
         this._callbackFunc = param1;
         if(this._isSetPayPassword)
         {
            if(this.isSwitchPwd)
            {
               ModuleManager.turnAppModule("PayPassswordPanel","加载支付密码面板");
            }
            else
            {
               ModuleManager.turnAppModule("PayPassswordPanel","加载支付密码面板");
            }
         }
         else
         {
            this.reqIsSetPayPassword();
            addEventListener(ON_GET_ISSET_PAYPASSWORD,this.onGetIsSetPayPassword);
         }
      }
      
      private function onGetIsSetPayPassword(param1:Event) : void
      {
         removeEventListener(ON_GET_ISSET_PAYPASSWORD,this.onGetIsSetPayPassword);
         if(this._isSetPayPassword)
         {
            this.showPasswordCheckPanel(this._callbackFunc);
         }
      }
      
      public function sendToCheckingPayPassword(param1:String) : void
      {
         var _loc2_:String = MD5.hash(param1);
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeUTFBytes(_loc2_);
         SocketConnection.addCmdListener(CommandID.PAY_PASSOWRD_CHECK,this.callCheckPassword);
         SocketConnection.send(CommandID.PAY_PASSOWRD_CHECK,_loc3_);
      }
      
      public function setPayPasswordState(param1:Boolean) : void
      {
         this._isOpenPayPassword = param1;
      }
      
      private function callCheckPassword(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.PAY_PASSOWRD_CHECK,this.callCheckPassword);
         var _loc2_:uint = ByteArray(param1.data).readUnsignedInt();
         if(_loc2_ == 0)
         {
            this._isChecking = true;
            if(this._callbackFunc != null)
            {
               this._callbackFunc();
            }
            if(this.isSwitchPwd)
            {
               this.isSwitchPwd = false;
            }
         }
         else
         {
            AlertManager.showSetPayPasswordAlarm("小侠士，你输入的支付密码不正确。",this.appFunc);
         }
      }
      
      private function appFunc() : void
      {
         this.showPasswordCheckPanel(this._callbackFunc);
      }
      
      public function get isChecking() : Boolean
      {
         if(!this._isOpenPayPassword)
         {
            return true;
         }
         return this._isChecking;
      }
      
      public function get isOpenPayPassword() : Boolean
      {
         return this._isOpenPayPassword;
      }
      
      public function set isOpenPayPassword(param1:Boolean) : void
      {
         this._isOpenPayPassword = param1;
      }
      
      public function reqIsSetPayPassword() : void
      {
         SocketConnection.addCmdListener(CommandID.REQ_IS_SET_PAY_PASSWORD,this.onIsSetPassword);
         SocketConnection.send(CommandID.REQ_IS_SET_PAY_PASSWORD);
      }
      
      private function onIsSetPassword(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.REQ_IS_SET_PAY_PASSWORD,this.onIsSetPassword);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:int = int(_loc2_.readUnsignedInt());
         this._isSetPayPassword = _loc3_ == 1;
         this._isReqSetPayPassword = true;
         if(!this._isSetPayPassword)
         {
            AlertManager.showSimpleAlert("小侠士," + TextFormatUtil.getRedText("您还没有设置支付密码,为了您的帐号安全,请先设置支付密码,") + "是否现在设置",this.gotoSetPayPassword);
         }
         dispatchEvent(new Event(ON_GET_ISSET_PAYPASSWORD));
      }
      
      private function gotoSetPayPassword() : void
      {
         WebURLUtil.intance.AccountPWD();
      }
      
      public function get isSwitchPwd() : Boolean
      {
         return this._isSwitchPwd;
      }
      
      public function set isSwitchPwd(param1:Boolean) : void
      {
         this._isSwitchPwd = param1;
      }
   }
}

