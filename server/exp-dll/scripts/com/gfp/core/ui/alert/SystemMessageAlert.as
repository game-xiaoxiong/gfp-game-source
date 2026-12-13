package com.gfp.core.ui.alert
{
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.manager.FocusManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.alert.AlertInfo;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import org.taomee.manager.ToolTipManager;
   import org.taomee.utils.AlignType;
   import org.taomee.utils.DisplayUtil;
   
   public class SystemMessageAlert extends BaseAlert
   {
      
      public function SystemMessageAlert(param1:AlertInfo, param2:String = "UI_SystemMessage_Alert")
      {
         super(param1,param2);
      }
      
      override public function show() : void
      {
         LayerManager.topLevel.addChild(_sprite);
         DisplayUtil.align(_sprite,null,AlignType.MIDDLE_CENTER);
         _txt.htmlText = _info.str;
         ToolTipManager.remove(_txt);
         if(_info.str.length > 120)
         {
            ToolTipManager.add(_txt,_info.str);
         }
         _bgmc.addEventListener(MouseEvent.MOUSE_DOWN,onDragDown);
         _bgmc.addEventListener(MouseEvent.MOUSE_DOWN,onDragUp);
         _applyBtn.addEventListener(MouseEvent.CLICK,onApply);
         if(_info.disMouse)
         {
            LayerManager.closeMouseEvent();
         }
         if(_info.linkFun != null)
         {
            _txt.addEventListener(TextEvent.LINK,onLink);
         }
         if(_info.iconURL != "" && _info.iconURL != null)
         {
         }
         FocusManager.setFocus(_sprite);
         _sprite.addEventListener(KeyboardEvent.KEY_UP,onKeyUp);
      }
      
      override protected function onLoadIcon(param1:SwfInfo) : void
      {
      }
   }
}

