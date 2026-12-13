package com.gfp.core.ui.component
{
   import com.gfp.core.info.GuideRectInfo;
   import flash.display.BlendMode;
   import flash.display.Sprite;
   
   public class HighLightSprite extends Sprite
   {
      
      public var info:GuideRectInfo;
      
      public function HighLightSprite(param1:GuideRectInfo)
      {
         super();
         this.info = param1;
         this.blendMode = BlendMode.ERASE;
         this.useHandCursor = true;
         this.buttonMode = true;
         this.refresh();
      }
      
      public function refresh() : void
      {
         this.graphics.clear();
         this.graphics.lineStyle(1);
         this.graphics.beginFill(0,1);
         this.graphics.drawRect(0,0,this.info.width,this.info.height);
         this.graphics.endFill();
         this.x = this.info.x;
         this.y = this.info.y;
      }
   }
}

