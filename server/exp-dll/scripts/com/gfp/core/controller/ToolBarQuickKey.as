package com.gfp.core.controller
{
   import com.gfp.core.manager.FocusManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import flash.display.InteractiveObject;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import flash.utils.getDefinitionByName;
   import org.taomee.ds.HashMap;
   import org.taomee.manager.ToolTipManager;
   
   public class ToolBarQuickKey
   {
      
      private static var _keyMap:HashMap = new HashMap();
      
      private static var _tipMap:HashMap = new HashMap();
      
      private static var _keyType1:HashMap = new HashMap();
      
      private static var _tipType1:HashMap = new HashMap();
      
      private static var _isTextFieldFocus:Boolean = false;
      
      _keyType1.add(78,1);
      _keyType1.add(85,2);
      _keyType1.add(76,3);
      _keyType1.add(82,4);
      _keyType1.add(72,5);
      _keyType1.add(89,6);
      _keyType1.add(80,7);
      _keyType1.add(79,8);
      _keyType1.add(74,9);
      _keyType1.add(77,10);
      _keyType1.add(66,11);
      _keyType1.add(70,12);
      _keyType1.add(86,13);
      _keyType1.add(71,14);
      _keyType1.add(73,15);
      _keyType1.add(81,16);
      _keyType1.add(84,17);
      _tipType1.add(1,"功夫快报(N)");
      _tipType1.add(2,"飞鸽传书(U)");
      _tipType1.add(3,"功夫生涯(L)");
      _tipType1.add(4,"任务簿(R)");
      _tipType1.add(5,"活动推荐(H)");
      _tipType1.add(6,"功夫家园(Y)");
      _tipType1.add(7,"商城(P)");
      _tipType1.add(8,"每日宝箱(O)");
      _tipType1.add(9,"功夫宝典(J)");
      _tipType1.add(10,"地图(M)");
      _tipType1.add(11,"(B)");
      _tipType1.add(12,"(F)");
      _tipType1.add(13,"(V)");
      _tipType1.add(14,"(G)");
      _tipType1.add(15,"(I)");
      _tipType1.add(16,"(Q)");
      _tipType1.add(17,"十六强争霸对阵");
      _tipType1.add(18,"红蓝师父对决");
      _tipType1.add(19,"众神祝福");
      _tipType1.add(20,"重建功夫城");
      _tipType1.add(21,"五一大礼包");
      _tipType1.add(22,"寻找火灵犬");
      setup();
      
      public function ToolBarQuickKey()
      {
         super();
      }
      
      public static function setup() : void
      {
         LayerManager.stage.addEventListener(KeyboardEvent.KEY_UP,onKeyUp);
      }
      
      private static function onFocusIn(param1:FocusEvent) : void
      {
         if(param1.relatedObject is TextField)
         {
            _isTextFieldFocus = true;
         }
         else
         {
            _isTextFieldFocus = false;
         }
      }
      
      private static function onMouseFocusChange(param1:FocusEvent) : void
      {
         LayerManager.stage.focus = param1.relatedObject;
         if(param1.relatedObject is TextField)
         {
            _isTextFieldFocus = true;
         }
         else
         {
            _isTextFieldFocus = false;
         }
      }
      
      private static function isQuickKeyCanUse() : Boolean
      {
         if(KeyController.instance.isTextFieldFocus)
         {
            return false;
         }
         return true;
      }
      
      private static function onKeyUp(param1:KeyboardEvent) : void
      {
         var _loc3_:Function = null;
         if(FocusManager.getFocus() !== null && FocusManager.getFocus() is TextField)
         {
            return;
         }
         if(!MapManager.currentMap)
         {
            return;
         }
         if(MapManager.currentMap.info.mapType != MapType.STAND)
         {
            return;
         }
         if(getDefinitionByName("com.gfp.app.fight.PvpEntry")["instance"].isStart)
         {
            return;
         }
         var _loc2_:uint = param1.keyCode;
         if(_keyType1.containsKey(_loc2_))
         {
            _loc2_ = _keyType1.getValue(_loc2_);
            if(_keyMap.containsKey(_loc2_))
            {
               if(!isQuickKeyCanUse())
               {
                  return;
               }
               _loc3_ = _keyMap.getValue(_loc2_) as Function;
               _loc3_();
            }
         }
      }
      
      public static function registQuickKey(param1:uint, param2:Function) : void
      {
         _keyMap.add(param1,param2);
      }
      
      public static function unRegistQuickKey(param1:uint) : void
      {
         _keyMap.remove(param1);
      }
      
      public static function addTip(param1:InteractiveObject, param2:uint) : void
      {
         var _loc3_:InteractiveObject = null;
         if(_tipMap.containsKey(param2))
         {
            _loc3_ = _tipMap.getValue(param2) as InteractiveObject;
            ToolTipManager.remove(_loc3_);
         }
         _tipMap.add(param2,param1);
         ToolTipManager.add(param1,String(_tipType1.getValue(param2)),180,false);
      }
      
      public static function removeTip(param1:InteractiveObject) : void
      {
         var _loc2_:uint = 0;
         if(_tipMap.containsValue(param1))
         {
            _loc2_ = _tipMap.getKey(param1) as uint;
            _tipMap.remove(_loc2_);
         }
         ToolTipManager.remove(param1);
      }
      
      public static function unsetup() : void
      {
         LayerManager.stage.removeEventListener(KeyboardEvent.KEY_UP,onKeyUp);
      }
   }
}

