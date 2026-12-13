package com.gfp.core.ui
{
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.manager.UIManager;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class Tuan100Icon extends Sprite
   {
      
      private var _back:Sprite;
      
      private var _info:UserInfo;
      
      public function Tuan100Icon(param1:UserInfo)
      {
         super();
         this._info = param1;
         this.updateView();
      }
      
      public function updateView() : void
      {
         if(this._back)
         {
            DisplayUtil.removeForParent(this._back);
         }
         if(this._info.isJoinTuan100 && !this._info.isWorldBoss)
         {
            this._back = UIManager.getSprite("Icon_Tuan100");
            addChild(this._back);
         }
         else if(this._info.isJoinTuan100 && this._info.isWorldBoss)
         {
            this._back = UIManager.getSprite("Icon_WorldBoss");
            addChild(this._back);
         }
      }
      
      public function destory() : void
      {
         DisplayUtil.removeForParent(this._back);
         this._back = null;
         this._info = null;
      }
   }
}

