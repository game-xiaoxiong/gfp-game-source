package com.gfp.core.ui
{
   import com.gfp.core.manager.UIManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   
   public class FightBloodBar extends Sprite
   {
      
      public static const COLOR_ENEMY:uint = 1;
      
      public static const COLOR_SELF:uint = 2;
      
      private var _main:MovieClip;
      
      protected var _blood:MovieClip;
      
      protected var _mask:Sprite;
      
      private var _bloodTotal:uint;
      
      private var _bloodCurrent:uint;
      
      public function FightBloodBar(param1:uint = 1)
      {
         super();
         mouseChildren = false;
         mouseEnabled = false;
         cacheAsBitmap = true;
         this._mask = new Sprite();
         if(param1 == COLOR_ENEMY)
         {
            this._main = UIManager.getMovieClip("Fight_BloodBar_Red");
         }
         else
         {
            this._main = UIManager.getMovieClip("Fight_BloodBar_Green");
         }
         addChild(this._main);
         this._main.addChild(this._mask);
         this._blood = this._main["mc_blood"] as MovieClip;
         this._blood.gotoAndStop(param1);
         this._mask.x = this._blood.x;
         this._mask.y = this._blood.y;
         this._blood.mask = this._mask;
      }
      
      public function destroy() : void
      {
         cacheAsBitmap = false;
         this._main = null;
         this._blood = null;
         this._mask = null;
      }
      
      public function init(param1:uint) : void
      {
         this._bloodTotal = param1;
         this._bloodCurrent = param1;
         if(this._bloodTotal != 0)
         {
            this.percent = this._bloodCurrent / this._bloodTotal;
         }
      }
      
      public function get bloodTotal() : uint
      {
         return this._bloodTotal;
      }
      
      public function set bloodTotal(param1:uint) : void
      {
         this._bloodTotal = param1;
         if(this._bloodTotal != 0)
         {
            this.percent = this._bloodCurrent / this._bloodTotal;
         }
      }
      
      public function get bloodCurrent() : uint
      {
         return this._bloodCurrent;
      }
      
      public function set bloodCurrent(param1:uint) : void
      {
         this._bloodCurrent = param1;
         if(this._bloodTotal != 0)
         {
            this.percent = this._bloodCurrent / this._bloodTotal;
         }
      }
      
      public function set percent(param1:Number) : void
      {
         this._mask.graphics.clear();
         if(param1 != 0)
         {
            this._mask.graphics.beginFill(0);
            this._mask.graphics.drawRect(0,0,this._blood.width * param1,this._blood.height);
            this._mask.graphics.endFill();
         }
      }
   }
}

