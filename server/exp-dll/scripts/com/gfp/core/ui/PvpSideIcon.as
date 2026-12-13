package com.gfp.core.ui
{
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class PvpSideIcon extends Sprite
   {
      
      private var _back:Sprite;
      
      private var _side:int;
      
      public function PvpSideIcon(param1:int)
      {
         super();
         this.side = param1;
      }
      
      public function set side(param1:int) : void
      {
      }
      
      public function destory() : void
      {
         DisplayUtil.removeForParent(this._back);
         this._back = null;
      }
   }
}

