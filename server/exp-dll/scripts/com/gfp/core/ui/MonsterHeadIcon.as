package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.utils.DisplayObjectFlashUtil;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import org.taomee.utils.DisplayUtil;
   
   public class MonsterHeadIcon extends Sprite
   {
      
      private var _icon:Sprite;
      
      private var _iconURL:String = "";
      
      private var _uniformScale:int;
      
      private var _roleType:int;
      
      public function MonsterHeadIcon()
      {
         super();
      }
      
      public function setRoleType(param1:int, param2:int = 45) : void
      {
         this.destroy();
         this._uniformScale = param2;
         this._roleType = param1;
         if(param1 != 0)
         {
            this._iconURL = ClientConfig.getRoleIcon(param1);
            SwfCache.getSwfInfo(this._iconURL,this.onLoad);
         }
      }
      
      private function onLoad(param1:SwfInfo) : void
      {
         this._icon = param1.content as Sprite;
         var _loc2_:Rectangle = DisplayObjectFlashUtil.getVisibleBounds(this._icon,this._icon);
         if(_loc2_.right >= _loc2_.bottom)
         {
            this._icon.scaleY = this._icon.scaleX = this._uniformScale / _loc2_.right;
         }
         else
         {
            this._icon.scaleY = this._icon.scaleX = this._uniformScale / _loc2_.bottom;
         }
         addChild(this._icon);
      }
      
      public function destroy() : void
      {
         SwfCache.cancel(this._iconURL,this.onLoad);
         if(this._icon)
         {
            DisplayUtil.removeForParent(this._icon);
            this._icon = null;
         }
      }
   }
}

