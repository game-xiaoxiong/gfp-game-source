package com.gfp.core.ui.tips
{
   import com.gfp.core.manager.UIManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class ArrowTip extends Sprite
   {
      
      private var _sprite:MovieClip;
      
      private var _owner:DisplayObjectContainer;
      
      public function ArrowTip(param1:Class = null)
      {
         super();
         if(param1)
         {
            this._sprite = new param1();
         }
         else if(UIManager.loader)
         {
            this._sprite = UIManager.getMovieClip("UI_ArrowDirectPanel");
         }
         else
         {
            this._sprite = new MovieClip();
         }
         addChild(this._sprite);
         this.mouseEnabled = false;
         this.mouseChildren = false;
         this._sprite.play();
      }
      
      public function show(param1:int, param2:Number, param3:Number, param4:DisplayObjectContainer) : void
      {
         param4.addChild(this);
         this.x = param2;
         this.y = param3;
         this.rotation = param1;
      }
      
      public function rotate(param1:int) : void
      {
         this.rotation = param1;
      }
      
      public function destory() : void
      {
         if(Boolean(this._sprite) && this._sprite.parent == this)
         {
            this.removeChild(this._sprite);
         }
         if(this.parent)
         {
            DisplayUtil.removeForParent(this);
         }
         this._sprite = null;
         this._owner = null;
      }
   }
}

