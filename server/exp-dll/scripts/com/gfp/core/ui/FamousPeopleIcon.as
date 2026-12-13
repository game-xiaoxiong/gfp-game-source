package com.gfp.core.ui
{
   import com.gfp.core.manager.UIManager;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class FamousPeopleIcon extends Sprite
   {
      
      private var _back:Sprite;
      
      private var _isFamousPeople:Boolean;
      
      public function FamousPeopleIcon(param1:Boolean)
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this._isFamousPeople = param1;
         this.updateIcon();
      }
      
      public function get isFamousPeople() : Boolean
      {
         return this._isFamousPeople;
      }
      
      public function set isFamousPeople(param1:Boolean) : void
      {
         if(this._isFamousPeople != param1)
         {
            this._isFamousPeople = param1;
            this.updateIcon();
         }
      }
      
      override public function get height() : Number
      {
         return this._isFamousPeople ? 42 : 0;
      }
      
      private function updateIcon() : void
      {
         if(this._isFamousPeople)
         {
            if(this._back == null)
            {
               this._back = UIManager.getSprite("Icon_FamousPeople");
               addChild(this._back);
            }
         }
         else
         {
            DisplayUtil.removeForParent(this._back);
         }
      }
   }
}

