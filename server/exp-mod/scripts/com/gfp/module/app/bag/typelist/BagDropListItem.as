package com.gfp.module.app.bag.typelist
{
   import flash.display.Sprite;
   
   public class BagDropListItem extends Sprite
   {
      
      private var _bg:UI_DropList_ItemBG;
      
      public function BagDropListItem(sortMC:Sprite)
      {
         super();
         buttonMode = true;
         this._bg = new UI_DropList_ItemBG();
         addChild(this._bg);
         sortMC.x = 5;
         sortMC.y = 2;
         sortMC.mouseEnabled = false;
         sortMC.mouseChildren = false;
         addChild(sortMC);
      }
   }
}

