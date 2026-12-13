package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.info.fight.SkillConfigInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class SummonSkillIcon extends Sprite
   {
      
      private var _iconURL:String;
      
      private var _skillInfo:SkillInfo;
      
      public function SummonSkillIcon()
      {
         super();
         this.addEvent();
      }
      
      public function setSkill(param1:SkillInfo) : void
      {
         DisplayUtil.removeAllChild(this);
         this._skillInfo = param1;
         this._iconURL = ClientConfig.getSkillIcon(param1.id);
         SwfCache.getSwfInfo(this._iconURL,this.onLoad);
      }
      
      private function onLoad(param1:SwfInfo) : void
      {
         var _loc2_:Sprite = param1.content as Sprite;
         _loc2_.x = 4;
         _loc2_.y = 4;
         addChild(_loc2_);
      }
      
      private function addEvent() : void
      {
         addEventListener(MouseEvent.MOUSE_OVER,this.showTips);
         addEventListener(MouseEvent.MOUSE_OUT,this.hideTips);
      }
      
      private function showTips(param1:MouseEvent) : void
      {
         var _loc2_:SkillConfigInfo = SkillXMLInfo.getInfo(this._skillInfo.id);
         var _loc3_:SkillLevelInfo = _loc2_.levels.getValue(this._skillInfo.lv);
         var _loc4_:SkillInfo = new SkillInfo();
         _loc4_.id = this._skillInfo.id;
         _loc4_.lv = this._skillInfo.lv;
         SummonSkillInfoTip.summonShow(_loc4_,this._skillInfo.lv.toString(),_loc3_.desc,_loc3_.mp + CoreLanguageDefine.SKILL_TIPS_ARR[7]);
      }
      
      private function hideTips(param1:MouseEvent) : void
      {
         SummonSkillInfoTip.hide();
      }
      
      private function removeEvent() : void
      {
         removeEventListener(MouseEvent.MOUSE_OVER,this.showTips);
         removeEventListener(MouseEvent.MOUSE_OUT,this.hideTips);
      }
      
      public function get skillInfo() : SkillInfo
      {
         return this._skillInfo;
      }
      
      public function get skillID() : uint
      {
         return this._skillInfo.id;
      }
      
      public function destroy() : void
      {
         if(this._iconURL != null)
         {
            SwfCache.cancel(this._iconURL,this.onLoad);
            this._iconURL = null;
         }
         this.removeEvent();
      }
   }
}

