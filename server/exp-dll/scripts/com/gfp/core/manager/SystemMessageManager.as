package com.gfp.core.manager
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.SysMsgInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.alert.AlertInfo;
   import com.gfp.core.manager.alert.AlertType;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import org.taomee.utils.DisplayUtil;
   
   public class SystemMessageManager
   {
      
      private static var _msgIcon:MovieClip;
      
      private static const MSG_MAX_NUM:int = 300;
      
      private static var _unReads:Array = new Array();
      
      private static var _initialized:Boolean = false;
      
      public function SystemMessageManager()
      {
         super();
      }
      
      public static function setupUI() : void
      {
         _msgIcon = UIManager.getMovieClip("SysMessage_Icon");
         _msgIcon.buttonMode = true;
         _msgIcon.addEventListener(MouseEvent.CLICK,onIconClick);
         _msgIcon.x = 205;
         _msgIcon.y = 40;
         _initialized = true;
         if(_unReads.length > 0)
         {
            showIcon();
            updateUnreadNum();
         }
      }
      
      private static function showIcon() : void
      {
         if(_msgIcon.parent)
         {
            return;
         }
         _msgIcon.play();
         LayerManager.root.addChild(_msgIcon);
      }
      
      private static function hideIcon() : void
      {
         DisplayUtil.removeForParent(_msgIcon);
      }
      
      private static function onIconClick(param1:MouseEvent) : void
      {
         showComplexMessage();
         updateUnreadNum();
      }
      
      private static function updateUnreadNum() : void
      {
         var _loc1_:TextField = _msgIcon["txt"];
         var _loc2_:int = int(_unReads.length);
         _loc1_.text = _loc2_.toString();
         if(_loc2_ == 0)
         {
            hideIcon();
         }
      }
      
      public static function addInfo(param1:SysMsgInfo) : void
      {
         _unReads.push(param1);
         if(_unReads.length > MSG_MAX_NUM)
         {
            _unReads.shift();
         }
         if(_initialized)
         {
            showIcon();
            updateUnreadNum();
         }
      }
      
      private static function showComplexMessage() : void
      {
         var _loc2_:AlertInfo = null;
         var _loc1_:SysMsgInfo = _unReads.pop();
         switch(_loc1_.npcID)
         {
            case 9999:
               AlertManager.showSimpleAlert(_loc1_.msg,repairEquip);
               break;
            case 100001:
               ModuleManager.turnAppModule("SetTheSecurityQuestionPanel");
               break;
            default:
               _loc2_ = new AlertInfo();
               _loc2_.type = AlertType.SYSTEM_MESSAGE_ALERT;
               _loc2_.str = _loc1_.msg;
               _loc2_.iconURL = ClientConfig.getRoleHead(_loc1_.npcID);
               AlertManager.showForInfo(_loc2_);
         }
      }
      
      private static function repairEquip() : void
      {
         ModuleManager.turnModule(ClientConfig.getAppModule("ItemQuickBuyPanel"),CoreLanguageDefine.LOAD_MATTER_COLLECTION[3],{
            "buyItemId":1703003,
            "callback":null
         });
      }
      
      public static function removeEquipRepair() : void
      {
         var _loc3_:SysMsgInfo = null;
         if(_unReads == null)
         {
            return;
         }
         var _loc1_:uint = _unReads.length;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = _unReads[_loc2_];
            if(Boolean(_loc3_) && _loc3_.npcID == 9999)
            {
               _unReads.splice(_loc2_,1);
            }
            _loc2_++;
         }
         updateUnreadNum();
      }
   }
}

