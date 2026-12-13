package com.gfp.core.utils
{
   import com.adobe.crypto.MD5;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.controller.ServerSessionControl;
   import com.gfp.core.events.DataEvent;
   import com.gfp.core.manager.MainManager;
   import flash.external.ExternalInterface;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class WebURLUtil
   {
      
      private static var _instance:WebURLUtil;
      
      public static const PAY_FORGET_URL:String = "http://account.61.com/forget";
      
      public static const PAY_VIP_URL:String = "http://pay.61.com/gf/gfpay";
      
      public static const ACCONUT_PWD_URL:String = "http://pay.61.com/account/pwd";
      
      public static const RECHARGE_URL:String = "http://pay.61.com/buy/paytype?type=cardpay";
      
      public static const PAY_ACCOUNT_URL:String = "http://pay.61.com/gf/mbaccount";
      
      public static const PAY_AWARD_URL:String = "http://pay.61.com/award";
      
      public static const TAIWAN_URL_VIP:String = "http://pay.61.com.tw/service";
      
      public static const TAIWAN_PAY_VIP:String = "http://pay.61.com.tw/service";
      
      public static const TAIWAN_PWD:String = "http://pay.61.com.tw/account/pwd";
      
      public static const TAIWAN_URL_RECHANGE:String = "http://pay.61.com.tw/member/store.php";
      
      public static const GIVE_FRIEND_VIP:String = "http://pay.61.com/gff/gfpay";
      
      public static const SERVICE_URL:String = "http://service.61.com/user/";
      
      public static const ACCOUNT_VERIFY:String = "http://account.61.com/user/getVerify";
      
      public static const BUS_URL:String = "http://bus.61.com/";
      
      public static const BUS_INVITE_URL:String = "http://bus.61.com/sign?type=reg";
      
      public static const BUS_APP_URL:String = "http://bus.61.com/sign/common/?game=gf&target_app=dou";
      
      public static const KAIXIN_URL_RECHARGE:String = "http://s1.gfp.kaixin001.com.cn/gfvip";
      
      public static const MINIGAME_RANDOM_AWARD:String = "http://event.2125.com/gfballot";
      
      public static const REAL_NAME_AUTHENTICATION_KAIXIN:String = "http://www.kaixin001.com/interface/realid.php?newpage=1";
      
      public static const FU_JIAN_WSJ:String = "http://huodong.61.com/?c=jqwsj&d=sign&game=gf";
      
      public static const GO_TO_BOOK:String = "http://bus.61.com/99999/diaryread/?id=340";
      
      public static const KEFU_QUESTION_URL:String = "http://kf.61.com/user/addGameQuestion";
      
      public static const FORUM_URL:String = "http://bbs.61.com/checksession/";
      
      public static const UPDATE_PASSWORD_URL:String = "http://account.61.com/change";
      
      public static const GF_USER_SURVEY_URL:String = "http://www.2125.com/survey_gf.html";
      
      public static const LOGIN_SEER2_URL:String = "http://seer2.61.com?fromGameId=" + CompanyGameId.GF + "";
      
      public static const WEB_GAMEID:String = "10000";
      
      public static const PAY_GAMEID:int = 6;
      
      public static const GF_GAMEID:int = 6;
      
      private var _goURL:String;
      
      private var _session:String;
      
      private var _urlRequet:URLRequest;
      
      private var _urlRequestNoSession:URLRequest;
      
      public function WebURLUtil()
      {
         super();
      }
      
      public static function get intance() : WebURLUtil
      {
         if(_instance == null)
         {
            _instance = new WebURLUtil();
         }
         return _instance;
      }
      
      public function goToURL(param1:String, param2:int = 6, param3:Boolean = false) : void
      {
         var _loc4_:String = null;
         this._goURL = param1;
         if(this._goURL.indexOf("fromGameId") != -1)
         {
            _loc4_ = this.getFullHex(MainManager.actorInfo.userID.toString(16));
            this.urlRequet.url = this._goURL + this.getFlag() + "sid=" + ServerSessionControl.getSessionID(param2) + (param3 ? "&uid=" + MainManager.actorInfo.userID : "");
         }
         else
         {
            this.urlRequet.url = this._goURL + this.getFlag() + "session=" + ServerSessionControl.getSessionID(param2) + (param3 ? "&uid=" + MainManager.actorInfo.userID : "");
         }
         navigateToURL(this.urlRequet,"_blank");
      }
      
      public function gotoGame(param1:String) : void
      {
         this.urlRequet.url = param1 + "uid=" + MainManager.actorInfo.userID + "&from_gid=6&sid=" + ServerSessionControl.getSessionID(6);
         navigateToURL(this.urlRequet,"_blank");
      }
      
      public function navigatePayVip() : void
      {
         var _loc1_:String = "";
         if(ClientConfig.clientType == ClientType.TAIWAN)
         {
            _loc1_ = TAIWAN_PAY_VIP;
         }
         else
         {
            _loc1_ = PAY_VIP_URL;
         }
         _loc1_ += "?userid=" + MainManager.actorID;
         _loc1_ += "&gameid=" + GF_GAMEID;
         this.goToURL(_loc1_,GF_GAMEID);
      }
      
      public function navigateBBS(param1:String) : void
      {
         var _loc2_:String = param1.replace("http://bbs.61.com/forum.php","http://bbs.61.com/checksession/");
         if(_loc2_.indexOf("?") != -1)
         {
            _loc2_ += "&username=" + MainManager.actorID;
            _loc2_ += "&gid=" + GF_GAMEID;
            _loc2_ += "&fid=39";
         }
         else
         {
            _loc2_ += "?username=" + MainManager.actorID;
            _loc2_ += "&gid=" + GF_GAMEID;
            _loc2_ += "&fid=39";
         }
         this.goToURL(_loc2_,GF_GAMEID);
      }
      
      public function callKeFuQuestion() : void
      {
         var _loc1_:String = KEFU_QUESTION_URL;
         var _loc2_:uint = MainManager.actorID;
         var _loc3_:int = TimeUtil.severDate.getTime() / 1000;
         var _loc4_:uint = 6;
         var _loc5_:String = "adfa*sd%#QQdfasdfadsf2131a1sdf14=342&";
         var _loc6_:String = MD5.hash(_loc4_ + "|" + _loc2_ + "|" + _loc5_ + "|" + _loc3_);
         _loc1_ += "?time=" + _loc3_;
         _loc1_ += "&userid=" + _loc2_;
         _loc1_ += "&gameid=" + _loc4_;
         _loc1_ += "&sign=" + _loc6_;
         if(ExternalInterface.available)
         {
            ExternalInterface.call("getUrlHost");
            ExternalInterface.addCallback("closeOnlineService",this.closeOnlineService);
            ExternalInterface.call("openInnerFrame",_loc1_,580,460,50,180);
         }
      }
      
      public function closeOnlineService() : void
      {
         if(ExternalInterface.available)
         {
            ExternalInterface.call("closeInnerFrame");
         }
      }
      
      public function navigateYearPay() : void
      {
         this.goToURL(PAY_ACCOUNT_URL + "?userid=" + MainManager.actorID + "&gameid=" + GF_GAMEID,PAY_GAMEID);
      }
      
      public function AccountPWD() : void
      {
         if(ClientConfig.clientType == ClientType.TAIWAN)
         {
            this.goToURL(TAIWAN_PWD + "?userid=" + MainManager.actorID + "&gameid=" + GF_GAMEID,PAY_GAMEID);
         }
         else
         {
            this.goToURL(ACCONUT_PWD_URL + "?userid=" + MainManager.actorID + "&gameid=" + GF_GAMEID,PAY_GAMEID);
         }
      }
      
      public function navigateBus() : void
      {
         this.goToURL(BUS_URL + "?userid=" + MainManager.actorID + "&gameid=" + WEB_GAMEID);
      }
      
      public function navigatePayAway() : void
      {
         this.goToURL(PAY_AWARD_URL + "?userid=" + MainManager.actorID + "&gameid=" + GF_GAMEID,PAY_GAMEID);
      }
      
      public function navigatePayFoget() : void
      {
         this.navigateNoSession(PAY_FORGET_URL);
      }
      
      public function navigateService() : void
      {
         this.goToURL(SERVICE_URL + "?gameid=6&uid=" + MainManager.actorID);
      }
      
      public function navigateRecharge() : void
      {
         if(ClientConfig.clientType == ClientType.TAOMEE)
         {
            this.goToURL(RECHARGE_URL + "&userid=" + MainManager.actorID + "&gameid=" + GF_GAMEID,PAY_GAMEID);
            return;
         }
         if(ClientConfig.clientType == ClientType.KAIXIN)
         {
            this.urlRequet.url = KAIXIN_URL_RECHARGE;
         }
         else if(ClientConfig.clientType == ClientType.TAIWAN)
         {
            this.goToURL(TAIWAN_URL_RECHANGE + "?userid=" + MainManager.actorID + "&gameid=" + GF_GAMEID,PAY_GAMEID);
            return;
         }
         navigateToURL(this.urlRequet,"_blank");
      }
      
      public function navigateBusInvite(param1:int, param2:int, param3:int) : void
      {
         this.goToURL(BUS_INVITE_URL + "&game=gf&uid=" + param1 + "&suid=" + param2 + "&invitecode=" + param3);
      }
      
      public function navigateBusApp() : void
      {
         this.goToURL(BUS_APP_URL + "&uid=" + MainManager.actorID,9);
      }
      
      public function navigateMiniGameRandomAward() : void
      {
         this.goToURL(MINIGAME_RANDOM_AWARD + "?userid=" + MainManager.actorID + "&gameid=" + WEB_GAMEID);
      }
      
      public function navigateRealNameAuthenticationKaiXin() : void
      {
         this.navigateNoSession(REAL_NAME_AUTHENTICATION_KAIXIN);
      }
      
      public function navigateWSJ() : void
      {
         this.goToURL(FU_JIAN_WSJ + "&uid=" + MainManager.actorID);
      }
      
      public function navigateBook() : void
      {
         this.goToURL(GO_TO_BOOK + "&userid=" + MainManager.actorID + "&gameid=" + WEB_GAMEID);
      }
      
      public function navigateUpdatePassword() : void
      {
         navigateToURL(new URLRequest(UPDATE_PASSWORD_URL),"_blank");
      }
      
      public function navigateUserSurvey() : void
      {
         navigateToURL(new URLRequest(GF_USER_SURVEY_URL),"_blank");
      }
      
      public function giveFriendVip() : void
      {
         this.goToURL(GIVE_FRIEND_VIP + "&userid=" + MainManager.actorID + "&gameid=" + GF_GAMEID,PAY_GAMEID);
      }
      
      public function navigateSeer2Login() : void
      {
         this.goToURL(LOGIN_SEER2_URL + "&serviceType=" + MainManager.loginInfo.lineType,CompanyGameId.SEER_2);
      }
      
      public function navigateVerify() : void
      {
         this.goToURL(ACCOUNT_VERIFY + "?userid=" + MainManager.actorID + "&gameid=" + WEB_GAMEID);
      }
      
      private function navigateNoSession(param1:String) : void
      {
         this.urlRequestNoSession.url = param1;
         navigateToURL(this.urlRequestNoSession,"_blank");
      }
      
      private function onWebSession(param1:DataEvent) : void
      {
         var _loc2_:String = null;
         this._session = param1.data.toString();
         if(this._goURL.indexOf("fromGameId") != -1)
         {
            _loc2_ = this.getFullHex(MainManager.actorInfo.userID.toString(16));
            this.urlRequet.url = this._goURL + this.getFlag() + "sid=" + _loc2_ + this._session;
         }
         else
         {
            this.urlRequet.url = this._goURL + this.getFlag() + "session=" + this._session;
         }
         navigateToURL(this.urlRequet,"_blank");
      }
      
      private function getFullHex(param1:String) : String
      {
         if(param1.length >= 8)
         {
            return param1;
         }
         while(param1.length < 8)
         {
            param1 = "0" + param1;
         }
         return param1;
      }
      
      private function getFlag() : String
      {
         return this._goURL.indexOf("?") == -1 ? "?" : "&";
      }
      
      private function get urlRequet() : URLRequest
      {
         if(!this._urlRequet)
         {
            this._urlRequet = new URLRequest();
         }
         return this._urlRequet;
      }
      
      private function get urlRequestNoSession() : URLRequest
      {
         if(!this._urlRequestNoSession)
         {
            this._urlRequestNoSession = new URLRequest();
         }
         return this._urlRequestNoSession;
      }
      
      private function getURL(param1:String, param2:String = "_blank") : void
      {
         var _loc3_:String = null;
         try
         {
            _loc3_ = ExternalInterface.call("function getBrowser(){return navigator.userAgent}") as String;
            if(_loc3_.indexOf("MSIE") != -1)
            {
               ExternalInterface.call("window.open",param1,param2);
            }
            else
            {
               navigateToURL(new URLRequest(param1),param2);
            }
         }
         catch(e:Error)
         {
         }
      }
   }
}

