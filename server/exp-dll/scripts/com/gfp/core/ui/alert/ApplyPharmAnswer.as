package com.gfp.core.ui.alert
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.subCareer.SubCareerInfo;
   import com.gfp.core.info.subCareer.SubCareerType;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import com.gfp.core.manager.alert.AlertType;
   import com.gfp.core.net.SocketConnection;
   import flash.utils.ByteArray;
   import org.taomee.net.SocketEvent;
   
   public class ApplyPharmAnswer extends Answer
   {
      
      private static var _careerType:int;
      
      public function ApplyPharmAnswer(param1:AlertInfo)
      {
         super(param1);
         this.initAlertInfo();
      }
      
      private static function onApplySuccess(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.SUB_CAREER_APPLY,onApplySuccess);
         var _loc2_:ByteArray = param1.data as ByteArray;
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeBytes(_loc2_);
         _loc3_.position = 0;
         var _loc4_:uint = _loc3_.readUnsignedInt();
         MainManager.actorInfo.coins = _loc4_;
         var _loc5_:uint = _loc3_.readUnsignedInt();
         var _loc6_:SubCareerInfo = new SubCareerInfo();
         _loc6_.type = _loc5_;
         _loc6_.exp = 0;
         MainManager.actorInfo.addSubCareer(_loc6_);
         AlertManager.showSimpleAlarm(CoreLanguageDefine.APPLYPHARMANSWER_CHARACTER_COLLECTION[_loc5_ - 1],openSubCareerPanel);
      }
      
      private static function openSubCareerPanel() : void
      {
         if(_careerType == SubCareerType.TYPE_PHARM)
         {
            ModuleManager.turnModule(ClientConfig.getAppModule("ExtraCareerPanel"),CoreLanguageDefine.LOAD_MATTER_COLLECTION[4],{"tag":1});
         }
         else
         {
            ModuleManager.turnModule(ClientConfig.getAppModule("NewExtraCareerPanel"),CoreLanguageDefine.LOAD_MATTER_COLLECTION[4],new Object());
         }
      }
      
      private function initAlertInfo() : void
      {
         _info.applyFun = this.applyPharmStudent;
      }
      
      private function applyPharmStudent() : void
      {
         if(_info.type == AlertType.APPLY_PHARM_STUDENT)
         {
            _careerType = SubCareerType.TYPE_PHARM;
         }
         else if(_info.type == AlertType.APPLY_COMPOSE_STUDENT)
         {
            _careerType = SubCareerType.TYPE_COMPOSE;
         }
         else if(_info.type == AlertType.APPLY_NEW_COMPOSE_STUDENT)
         {
            _careerType = SubCareerType.TYPE_NEW_COMPOSE;
         }
         SocketConnection.send(CommandID.SUB_CAREER_APPLY,_careerType);
         SocketConnection.addCmdListener(CommandID.SUB_CAREER_APPLY,onApplySuccess);
      }
   }
}

