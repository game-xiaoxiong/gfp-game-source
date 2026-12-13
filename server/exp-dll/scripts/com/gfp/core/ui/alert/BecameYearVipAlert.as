package com.gfp.core.ui.alert
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class BecameYearVipAlert extends BaseAlert
   {
      
      private var _nameTxt:TextField;
      
      private var _dateTxt:TextField;
      
      public function BecameYearVipAlert(param1:AlertInfo)
      {
         super(param1,"UI_BecameYearVip_Alert");
         this._nameTxt = _sprite["nameTxt"];
         this._nameTxt.text = this.parseName(MainManager.actorInfo.nick) + "(" + MainManager.actorInfo.userID + ")";
      }
      
      private function parseName(param1:String) : String
      {
         var _loc2_:String = param1.split("\n").join("");
         return _loc2_.split("\r").join("");
      }
      
      override protected function onApply(param1:MouseEvent) : void
      {
         ModuleManager.turnModule(ClientConfig.getAppModule("VIPInfoPanel"),CoreLanguageDefine.LOAD_MATTER_COLLECTION[6]);
         super.onApply(param1);
      }
      
      override public function destroy() : void
      {
         this._nameTxt = null;
         super.destroy();
      }
   }
}

