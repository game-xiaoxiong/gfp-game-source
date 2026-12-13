package com.gfp.core.utils
{
   import com.gfp.core.manager.ModuleManager;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   
   public class SummonIntroAndBuyHandle
   {
      
      private var _monsterArr:Array;
      
      private var _buyFunc:Function;
      
      private var _introBtn:SimpleButton;
      
      private var _buyBtn:SimpleButton;
      
      public function SummonIntroAndBuyHandle(param1:SimpleButton, param2:SimpleButton, param3:Array, param4:Function)
      {
         super();
         this._introBtn = param1;
         this._buyBtn = param2;
         this._monsterArr = param3;
         this._buyFunc = param4;
         if(this._introBtn)
         {
            this._introBtn.addEventListener(MouseEvent.CLICK,this.onIntro);
         }
         if(this._buyBtn)
         {
            this._buyBtn.addEventListener(MouseEvent.CLICK,this._buyFunc);
         }
      }
      
      protected function onIntro(param1:MouseEvent) : void
      {
         ModuleManager.turnAppModule("SkillShowPanel","正在加载...",{
            "monster":this._monsterArr,
            "newOpen":true
         });
      }
      
      public function destory() : void
      {
         if(this._introBtn)
         {
            this._introBtn.removeEventListener(MouseEvent.CLICK,this.onIntro);
            this._introBtn = null;
         }
         if(this._buyBtn)
         {
            this._buyBtn.removeEventListener(MouseEvent.CLICK,this._buyFunc);
            this._buyBtn = null;
         }
         this._monsterArr = null;
         this._buyFunc = null;
      }
   }
}

