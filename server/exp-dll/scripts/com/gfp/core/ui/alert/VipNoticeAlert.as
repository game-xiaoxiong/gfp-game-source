package com.gfp.core.ui.alert
{
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import com.gfp.core.utils.TextFormatUtil;
   import com.gfp.core.utils.WebURLUtil;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class VipNoticeAlert extends BaseAlert
   {
      
      private var _nameTxt:TextField;
      
      private var _dateTxt:TextField;
      
      public function VipNoticeAlert(param1:AlertInfo)
      {
         super(param1,"UI_VipNotice_Alert");
         this._nameTxt = _sprite["nameTxt"];
         this._nameTxt.text = this.parseName(MainManager.actorInfo.nick) + "(" + MainManager.actorInfo.userID + ")";
         this._dateTxt = _sprite["dateTxt"];
         this.setDateTxt();
      }
      
      private function parseName(param1:String) : String
      {
         var _loc2_:String = param1.split("\n").join("");
         return _loc2_.split("\r").join("");
      }
      
      private function setDateTxt() : void
      {
         var _loc1_:uint = 0;
         if(MainManager.actorInfo.isVip)
         {
            _loc1_ = this.daysBySeconds(MainManager.actorInfo.vipDuration - MainManager.loginTimeInSecond);
            this._dateTxt.text = TextFormatUtil.substitute(CoreLanguageDefine.VIP_NOTICE_MSG_ARR[0],_loc1_);
            return;
         }
         this._dateTxt.text = CoreLanguageDefine.VIP_NOTICE_MSG_ARR[1];
      }
      
      private function daysBySeconds(param1:Number) : uint
      {
         return Math.ceil(param1 / (3600 * 24));
      }
      
      override protected function onApply(param1:MouseEvent) : void
      {
         WebURLUtil.intance.navigatePayVip();
         super.onApply(param1);
      }
      
      override public function destroy() : void
      {
         this._nameTxt = null;
         super.destroy();
      }
   }
}

