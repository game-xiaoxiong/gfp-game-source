package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.ui.tips.SummonTips;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class SummonIconTip extends Sprite
   {
      
      private const DEFAULT_W:Number = 44;
      
      private const DEFAULT_H:Number = 44;
      
      private var _info:SummonInfo;
      
      private var _sizeW:Number;
      
      private var _sizeH:Number;
      
      private var _obj:Sprite;
      
      public function SummonIconTip(param1:Number = 44, param2:Number = 44)
      {
         super();
         this._sizeW = param1;
         this._sizeH = param2;
      }
      
      public function setInfo(param1:SummonInfo) : void
      {
         this.clear();
         if(param1)
         {
            this._info = param1;
            SwfCache.getSwfInfo(ClientConfig.getRoleIcon(param1.roleID),this.onLoad);
            if(this._info.uniqueID != 0)
            {
               TipsManager.addTip(this,new SummonTips(param1));
            }
         }
      }
      
      private function onLoad(param1:SwfInfo) : void
      {
         this._obj = param1.content as Sprite;
         this._obj.scaleX = this._sizeW / this.DEFAULT_W;
         this._obj.scaleY = this._sizeH / this.DEFAULT_H;
         addChild(this._obj);
      }
      
      public function get info() : SummonInfo
      {
         return this._info;
      }
      
      public function clear() : void
      {
         if(this._info)
         {
            SwfCache.cancel(ClientConfig.getRoleIcon(this._info.roleID),this.onLoad);
         }
         TipsManager.removeTip(this);
         if(this._obj)
         {
            DisplayUtil.removeForParent(this._obj);
            this._obj = null;
         }
         this._info = null;
      }
      
      public function destroy() : void
      {
         this.clear();
         DisplayUtil.removeForParent(this);
      }
   }
}

