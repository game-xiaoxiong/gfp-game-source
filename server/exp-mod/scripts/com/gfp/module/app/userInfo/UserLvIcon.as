package com.gfp.module.app.userInfo
{
   import com.gfp.core.info.UserInfo;
   import com.gfp.module.app.UI_SuperLv;
   import flash.display.Sprite;
   import org.taomee.manager.ToolTipManager;
   
   public class UserLvIcon extends Sprite
   {
      
      private var lvIcon:UI_SuperLv;
      
      private const TIPS_ARR:Array = ["","进阶侠士","仙灵侠士","三阶侠士","转生侠士","齐天大圣","六耳神将","疾风刺客","凌云战神","神龙大侠","飞虎大帝","冰封之主","霜寒之灵","铁血刀锋","霸天刀皇","","","追魂炎神","狙击神射","无双剑圣","坚盾斗神"];
      
      public function UserLvIcon()
      {
         super();
      }
      
      public function initIcon(info:UserInfo) : void
      {
         var advanceType:uint = 0;
         this.lvIcon = new UI_SuperLv();
         addChild(this.lvIcon);
         if(Boolean(info.secondTurnBackType))
         {
            advanceType = info.roleType * 2 + 2 + info.secondTurnBackType;
         }
         else if(info.isTurnBack)
         {
            advanceType = 4;
         }
         else if(info.isSuperAdvc)
         {
            advanceType = 3;
         }
         else if(info.isCanChangeCloth)
         {
            advanceType = 2;
         }
         else if(info.isAdvanced)
         {
            advanceType = 1;
         }
         this.lvIcon.gotoAndStop(advanceType + 1);
         ToolTipManager.add(this,this.TIPS_ARR[advanceType]);
      }
      
      public function destroy() : void
      {
         ToolTipManager.remove(this);
         if(Boolean(this.lvIcon))
         {
            removeChild(this.lvIcon);
         }
         this.lvIcon = null;
      }
   }
}

