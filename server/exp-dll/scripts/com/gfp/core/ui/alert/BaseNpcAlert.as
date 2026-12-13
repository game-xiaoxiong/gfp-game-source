package com.gfp.core.ui.alert
{
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.display.Sprite;
   import flash.text.TextField;
   import org.taomee.utils.DisplayUtil;
   
   public class BaseNpcAlert extends BaseAlert
   {
      
      private var _nameTxt:TextField;
      
      public function BaseNpcAlert(param1:AlertInfo, param2:String)
      {
         super(param1,param2);
         this._nameTxt = _sprite["nameTxt"];
         this._nameTxt.text = param1.title;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this._nameTxt = null;
      }
      
      override protected function onLoadIcon(param1:SwfInfo) : void
      {
         _icon = param1.content as Sprite;
         _icon.mouseChildren = false;
         _icon.mouseEnabled = false;
         DisplayUtil.uniformScale(_icon,90);
         _icon.x = -_icon.width / 2;
         _icon.y = -20;
         _sprite.addChild(_icon);
      }
   }
}

