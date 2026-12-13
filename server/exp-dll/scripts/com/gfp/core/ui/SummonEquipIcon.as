package com.gfp.core.ui
{
   import com.gfp.core.manager.UIManager;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class SummonEquipIcon extends Sprite
   {
      
      private var _back:Sprite;
      
      private var _isEquip:Boolean;
      
      public function SummonEquipIcon(param1:Boolean)
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this._isEquip = param1;
         this.updateIcon();
      }
      
      public function get isEquip() : Boolean
      {
         return this._isEquip;
      }
      
      public function set isEquip(param1:Boolean) : void
      {
         if(this._isEquip != param1)
         {
            this._isEquip = param1;
            this.updateIcon();
         }
      }
      
      private function updateIcon() : void
      {
         if(this._isEquip)
         {
            if(this._back == null)
            {
               this._back = UIManager.getSprite("Icon_LegendSummon");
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

