package com.gfp.core.ui
{
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.ui.tips.BaseTips;
   import flash.display.InteractiveObject;
   import flash.events.MouseEvent;
   import flash.utils.clearTimeout;
   import org.taomee.ds.HashMap;
   import org.taomee.utils.DisplayUtil;
   
   public class TipsManager
   {
      
      private static var _intervalCode:uint;
      
      private static var tipsMc:BaseTips;
      
      private static var tips:HashMap = new HashMap();
      
      public function TipsManager()
      {
         super();
      }
      
      public static function addTip(param1:InteractiveObject, param2:BaseTips) : void
      {
         if(tips.containsKey(param1))
         {
            return;
         }
         tips.add(param1,param2);
         param1.addEventListener(MouseEvent.ROLL_OVER,rollOverHandler);
         param1.addEventListener(MouseEvent.ROLL_OUT,rollOutHandler);
      }
      
      public static function removeTip(param1:InteractiveObject) : void
      {
         var _loc2_:BaseTips = null;
         param1.removeEventListener(MouseEvent.ROLL_OVER,rollOverHandler);
         param1.removeEventListener(MouseEvent.ROLL_OUT,rollOutHandler);
         if(tips.containsKey(param1))
         {
            _loc2_ = tips.getValue(param1);
            _loc2_.detory();
            tips.remove(param1);
         }
      }
      
      private static function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:InteractiveObject = param1.currentTarget as InteractiveObject;
         showTips(_loc2_);
      }
      
      private static function showTips(param1:InteractiveObject) : void
      {
         tipsMc = tips.getValue(param1) as BaseTips;
         tipsMc.show();
         LayerManager.topLevel.addChild(tipsMc);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,mouseMoveHandler);
         mouseMoveHandler();
      }
      
      private static function hideTips() : void
      {
         if(_intervalCode != 0)
         {
            clearTimeout(_intervalCode);
            _intervalCode = 0;
         }
         LayerManager.stage.removeEventListener(MouseEvent.MOUSE_MOVE,mouseMoveHandler);
         if(tipsMc)
         {
            tipsMc.hide();
            DisplayUtil.removeForParent(tipsMc);
            tipsMc = null;
         }
      }
      
      private static function rollOutHandler(param1:MouseEvent) : void
      {
         hideTips();
      }
      
      private static function mouseMoveHandler(param1:MouseEvent = null) : void
      {
         if(LayerManager.stage.mouseX + tipsMc.width + 20 >= LayerManager.stageWidth)
         {
            tipsMc.x = LayerManager.stage.mouseX - tipsMc.width;
         }
         else
         {
            tipsMc.x = LayerManager.stage.mouseX + 5;
         }
         if(LayerManager.stage.mouseY + tipsMc.height + 20 >= LayerManager.stageHeight)
         {
            tipsMc.y = LayerManager.stage.mouseY - tipsMc.height;
         }
         else
         {
            tipsMc.y = LayerManager.stage.mouseY + 5;
         }
      }
   }
}

