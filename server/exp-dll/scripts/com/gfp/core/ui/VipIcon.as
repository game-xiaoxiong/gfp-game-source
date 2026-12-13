package com.gfp.core.ui
{
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.UIManager;
   import flash.display.Sprite;
   import org.taomee.manager.ToolTipManager;
   import org.taomee.utils.DisplayUtil;
   
   public class VipIcon extends Sprite
   {
      
      protected var _bg:Sprite;
      
      private var _numSp:Sprite;
      
      public function VipIcon(param1:UserInfo, param2:Boolean = true)
      {
         super();
         var _loc3_:uint = param1.vipLevel;
         if(!param1.isYearVip)
         {
            this._bg = UIManager.getSprite(this.vipBgLink);
            addChild(this._bg);
            if(_loc3_ >= 1 && _loc3_ <= 10)
            {
               this._numSp = UIManager.getSprite("UI_VipNum_" + _loc3_.toString());
               this._numSp.x = 26;
               this._numSp.y = 26;
               addChild(this._numSp);
               if(param2)
               {
                  ToolTipManager.add(this,_loc3_.toString() + CoreLanguageDefine.TOOL_TIP_MSG_ARR[0]);
               }
            }
         }
         else
         {
            this._bg = UIManager.getSprite(this.yearVipBgLink);
            addChild(this._bg);
            if(param2)
            {
               ToolTipManager.add(this,CoreLanguageDefine.TOOL_TIP_MSG_ARR[1]);
            }
         }
         cacheAsBitmap = true;
      }
      
      protected function get vipBgLink() : String
      {
         return "UI_VipIconBack";
      }
      
      protected function get yearVipBgLink() : String
      {
         return "UI_Vip_Year";
      }
      
      override public function get width() : Number
      {
         if(visible)
         {
            return super.width;
         }
         return 0;
      }
      
      override public function get height() : Number
      {
         if(visible)
         {
            return super.height;
         }
         return 0;
      }
      
      public function destroy() : void
      {
         while(numChildren > 0)
         {
            removeChildAt(0);
         }
         ToolTipManager.remove(this);
         DisplayUtil.removeForParent(this);
      }
      
      public function setVisible(param1:Boolean) : void
      {
         visible = param1;
      }
   }
}

