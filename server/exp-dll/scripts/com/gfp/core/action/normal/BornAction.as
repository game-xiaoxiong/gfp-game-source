package com.gfp.core.action.normal
{
   import com.gfp.core.Constant;
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.info.RoleInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.ui.alert.TextAlert;
   import com.gfp.core.utils.BornType;
   
   public class BornAction extends BaseAction
   {
      
      public function BornAction(param1:Boolean = false, param2:Boolean = false, param3:int = 0)
      {
         var _loc4_:RoleInfo = RoleXMLInfo.getInfo(param3);
         if((Boolean(_loc4_)) && Boolean(_loc4_.awaysMov) && !param2)
         {
            param2 = true;
         }
         var _loc5_:int = 10001;
         if(UserManager.getCurMapPlayerNum() > Constant.CITY_MAP_MAX_ANIMAT_PEOPLE_NUM || !param2)
         {
            _loc5_ = 10014;
         }
         var _loc6_:ActionInfo = ActionXMLInfo.getInfo(_loc5_);
         super(_loc6_,param1);
      }
      
      override protected function initNodeBefore() : void
      {
         var _loc1_:UserModel = _target as UserModel;
         var _loc2_:UserInfo = _loc1_.info;
         if(RoleXMLInfo.getBorn(_loc2_.roleType) == BornType.GROUND)
         {
            return;
         }
         if(RoleXMLInfo.getBorn(_loc2_.roleType) == BornType.UNDERGROUND)
         {
            _info = ActionXMLInfo.getInfo(10024);
         }
         else if(RoleXMLInfo.getBorn(_loc2_.roleType) == BornType.AIR)
         {
            _info = ActionXMLInfo.getInfo(10025);
         }
         else if(RoleXMLInfo.getBorn(_loc2_.roleType) == BornType.HIDE)
         {
            _info = ActionXMLInfo.getInfo(10032);
            _loc1_.hideBloodBar();
            _loc1_.hideRing();
            _loc1_.hideNick();
            _loc1_.hideShadow();
            TextAlert.show(RoleXMLInfo.getName(_loc2_.roleType) + CoreLanguageDefine.ORGE_MSG_ARR[0]);
         }
      }
   }
}

