package com.gfp.core.ui
{
   import com.gfp.core.manager.UIManager;
   import flash.display.Sprite;
   import flash.utils.getDefinitionByName;
   import org.taomee.utils.DisplayUtil;
   
   public class KillIcon extends Sprite
   {
      
      private var _back:Sprite;
      
      private var _killPoint:int;
      
      private var _id:int;
      
      private var _level:int;
      
      public function KillIcon(param1:int)
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this._id = param1;
      }
      
      public function get killPoint() : int
      {
         return this._killPoint;
      }
      
      public function set killPoint(param1:int) : void
      {
         if(this._killPoint != param1)
         {
            this._killPoint = param1;
            this.updateIcon();
         }
      }
      
      private function updateIcon() : void
      {
         if(this._level != this.getLevel(this._killPoint))
         {
            this._level = this.getLevel(this._killPoint);
            DisplayUtil.removeForParent(this._back);
            if(this._level != 0)
            {
               this._back = UIManager.getSprite("Icon_PvpKillIcon" + this._level);
               addChild(this._back);
            }
         }
      }
      
      private function getLevel(param1:int) : int
      {
         if(getDefinitionByName("com.gfp.app.manager.PvpKillPointManager")["isUserInTop10Bad"](this._id))
         {
            return 3;
         }
         if(param1 > 10 && param1 <= 100)
         {
            return 1;
         }
         if(param1 > 100)
         {
            return 2;
         }
         return 0;
      }
   }
}

