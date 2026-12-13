package com.gfp.core.ui
{
   import com.gfp.core.config.xml.MapXMLInfo;
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.UIManager;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.clearInterval;
   import org.taomee.utils.DisplayUtil;
   
   public class MapTollgateTip
   {
      
      private static var _tipMC:Sprite;
      
      private static var _intervalCode:int;
      
      private static var _tolldateArr:Array;
      
      setup();
      
      public function MapTollgateTip()
      {
         super();
      }
      
      public static function setup() : void
      {
      }
      
      public static function showTollgate(param1:int, param2:Boolean = false, param3:Boolean = false) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:MapTollgateItem = null;
         hide();
         if(!_tipMC)
         {
            if(param2)
            {
               _tipMC = UIManager.getSprite("Tips_mapTollgate_wordMap");
            }
            else
            {
               _tipMC = UIManager.getSprite("Tips_mapTollgate");
            }
            _tipMC.mouseChildren = false;
            _tipMC.mouseEnabled = false;
         }
         var _loc4_:TextField = _tipMC["mapNameTxt"];
         _loc4_.text = MapXMLInfo.getName(param1);
         _tolldateArr = TollgateXMLInfo.getMainMapAllTollgate(param1);
         var _loc5_:int = int(_tolldateArr.length);
         if(_loc5_ > 3)
         {
            _tipMC["bgMC"].height += 15;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = int(_tolldateArr[_loc6_]);
            if(!(!param3 && (_loc7_ == 927 || _loc7_ == 928 || _loc7_ == 929 || _loc7_ == 930 || _loc7_ == 932)))
            {
               _loc8_ = new MapTollgateItem(_loc7_,param2);
               _loc8_.x = param2 ? 4 : 22;
               _loc8_.y = _loc6_ * 17.5 + 24;
               _tipMC.addChild(_loc8_);
               if(_loc6_ > 3)
               {
                  _tipMC["bgMC"].height += 20;
               }
            }
            _loc6_++;
         }
         LayerManager.topLevel.addChild(_tipMC);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
         onMouseMove();
      }
      
      public static function hide() : void
      {
         if(_intervalCode != 0)
         {
            clearInterval(_intervalCode);
            _intervalCode = 0;
         }
         LayerManager.stage.removeEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
         if(_tipMC)
         {
            DisplayUtil.removeForParent(_tipMC);
            _tipMC = null;
         }
      }
      
      private static function onMouseMove(param1:MouseEvent = null) : void
      {
         if(LayerManager.stage.mouseX + _tipMC.width + 20 >= LayerManager.stageWidth)
         {
            _tipMC.x = LayerManager.stageWidth - _tipMC.width - 10;
         }
         else
         {
            _tipMC.x = LayerManager.stage.mouseX + 10;
         }
         if(LayerManager.stage.mouseY + _tipMC.height + 20 >= LayerManager.stageHeight)
         {
            _tipMC.y = LayerManager.stageHeight - _tipMC.height - 10;
         }
         else
         {
            _tipMC.y = LayerManager.stage.mouseY + 20;
         }
      }
   }
}

