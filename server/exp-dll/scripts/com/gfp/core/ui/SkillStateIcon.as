package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.SkillStateEvent;
   import com.gfp.core.formula.OperatorManager;
   import com.gfp.core.info.SkillStateInfo;
   import com.gfp.core.manager.SkillStateManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.manager.ToolTipManager;
   import org.taomee.utils.DisplayUtil;
   
   public class SkillStateIcon extends Sprite
   {
      
      private var _skill:SkillStateInfo;
      
      private var _icon:MovieClip;
      
      public function SkillStateIcon(param1:SkillStateInfo)
      {
         super();
         this._skill = param1;
         SkillStateManager.getInstance().addEventListener(SkillStateEvent.CHANGE,this.changeHandle);
         SwfCache.getSwfInfo(ClientConfig.getSkillStateIcon(this._skill.id),this.onLoaded);
      }
      
      private function onLoaded(param1:SwfInfo) : void
      {
         this._icon = param1.content as MovieClip;
         addChild(this._icon);
         this.update();
      }
      
      protected function changeHandle(param1:SkillStateEvent) : void
      {
         if(param1.skillID == this._skill.id)
         {
            this.update();
         }
      }
      
      private function update() : void
      {
         var _loc1_:int = 0;
         if(this._icon)
         {
            _loc1_ = SkillStateManager.getInstance().getValue(this._skill.id);
            this._icon.gotoAndStop(this._skill.iconFrame.calc({"value":_loc1_}));
            ToolTipManager.add(this._icon,OperatorManager.substitute(this._skill.iconTips,{"value":_loc1_}));
            if(this._icon["label"])
            {
               this._icon["label"].text = OperatorManager.substitute(this._skill.labelValue,{"value":_loc1_});
            }
         }
      }
      
      public function destroy() : void
      {
         if(this._icon)
         {
            ToolTipManager.remove(this._icon);
            DisplayUtil.removeForParent(this._icon);
         }
         SwfCache.cancel(ClientConfig.getSkillStateIcon(this._skill.id),this.onLoaded);
         SkillStateManager.getInstance().removeEventListener(SkillStateEvent.CHANGE,this.changeHandle);
      }
   }
}

