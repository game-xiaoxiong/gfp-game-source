package org.taomee.component.control
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextFormatAlign;
   import org.taomee.utils.DisplayUtil;
   
   public class MCheckBox extends MButton
   {
      
      private var labelEmptyCls:Class = MCheckBox_labelEmptyCls;
      
      private var labelSelectedCls:Class = MCheckBox_labelSelectedCls;
      
      protected var emptyBox:Sprite;
      
      protected var selectedBox:Sprite;
      
      protected var _selected:Boolean = false;
      
      private var isInitUI:Boolean = false;
      
      protected var gap:uint = 4;
      
      public function MCheckBox(param1:String = "CheckBox")
      {
         super(param1);
         offSetY = 0;
      }
      
      override protected function initUI() : void
      {
         bg = new MovieClip();
         _label.blod = false;
         _label.align = TextFormatAlign.LEFT;
         _label.textField.filters = [];
         _label.textColor = 0;
         containSprite.mouseChildren = false;
         containSprite.mouseEnabled = false;
         this.emptyBox = new this.labelEmptyCls() as Sprite;
         this.selectedBox = new this.labelSelectedCls() as Sprite;
         containSprite.addChild(this.emptyBox);
         label.x = this.emptyBox.width + this.gap;
         containSprite.addChild(label);
         this.emptyBox.y = this.selectedBox.y = (containSprite.height - this.emptyBox.height) / 2;
         label.y = (containSprite.height - label.textField.textHeight) / 2;
         this.isInitUI = true;
         setSizeWH(containSprite.width,containSprite.height);
      }
      
      public function get selected() : Boolean
      {
         return this._selected;
      }
      
      public function set selected(param1:Boolean) : void
      {
         this._selected = param1;
         if(this._selected)
         {
            containSprite.addChild(this.selectedBox);
            DisplayUtil.removeForParent(this.emptyBox);
         }
         else
         {
            containSprite.addChild(this.emptyBox);
            DisplayUtil.removeForParent(this.selectedBox);
         }
      }
      
      override public function set width(param1:Number) : void
      {
         super.width = param1;
         label.width = param1 - this.emptyBox.width - this.gap;
      }
      
      override protected function revalidate() : void
      {
         if(!this.isInitUI)
         {
            return;
         }
         super.revalidate();
         this.emptyBox.y = this.selectedBox.y = (containSprite.height - this.emptyBox.height) / 2;
         label.y = (containSprite.height - label.textField.textHeight) / 2;
      }
      
      override protected function release() : void
      {
         this.selected = !this.selected;
         super.release();
      }
   }
}

