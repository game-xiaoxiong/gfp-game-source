package com.gfp.core.ui.alert
{
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.ui.alert.txt.TextAlertLine;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.Tick;
   
   public class TextAlert extends Sprite
   {
      
      private static const POS:int = 130;
      
      private static const MAX:int = 4;
      
      private static var _runList:Array = [];
      
      private static var _backgroundList:Array = [];
      
      public function TextAlert()
      {
         super();
      }
      
      public static function show(param1:String, param2:uint = 16776960, param3:uint = 0) : void
      {
         var _loc4_:TextAlertLine = null;
         var _loc7_:TextAlertLine = null;
         Tick.instance.addCallback(onTick);
         _loc4_ = new TextAlertLine();
         var _loc5_:Shape = new Shape();
         _loc4_.init(param1,param2,param3);
         _loc4_.y = POS;
         var _loc6_:Rectangle = _loc4_.getCharBoundaries(0);
         if(_loc6_)
         {
            _loc5_.graphics.clear();
            _loc5_.graphics.beginFill(5592405);
            _loc5_.graphics.drawRect(_loc6_.x,_loc6_.y,_loc4_.textWidth,_loc6_.height);
            _loc5_.graphics.endFill();
            _loc5_.y = POS - _loc6_.height - 4;
            _loc5_.x = (LayerManager.stageWidth - _loc4_.textWidth) / 2;
            _loc5_.alpha = 0.5;
         }
         if(_runList.length >= MAX)
         {
            _loc7_ = _runList.shift();
            DisplayUtil.removeForParent(_loc7_);
         }
         _runList.push(_loc4_);
         _backgroundList.push(_loc5_);
         realign();
      }
      
      private static function realign() : void
      {
         var _loc2_:TextAlertLine = null;
         var _loc3_:Shape = null;
         var _loc4_:int = 0;
         var _loc1_:int = int(_runList.length);
         _loc4_ = 0;
         while(_loc4_ < _loc1_)
         {
            _loc2_ = _runList[_loc4_];
            _loc2_.y = POS - (_loc1_ - _loc4_) * 22;
            _loc3_ = _backgroundList[_loc4_];
            _loc3_.y = POS - (_loc1_ - _loc4_) * 22;
            if(_loc2_.parent == null)
            {
               LayerManager.topLevel.addChild(_loc3_);
               LayerManager.topLevel.addChild(_loc2_);
            }
            _loc4_++;
         }
      }
      
      private static function onTick(param1:int) : void
      {
         var _loc4_:TextAlertLine = null;
         var _loc5_:Shape = null;
         var _loc2_:int = int(_runList.length);
         if(_loc2_ == 0)
         {
            Tick.instance.removeCallback(onTick);
            return;
         }
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _runList[_loc3_];
            _loc5_ = _backgroundList[_loc3_];
            if(_loc4_)
            {
               if(_loc4_.isFinished)
               {
                  _runList.splice(_loc3_,1);
                  _backgroundList.splice(_loc3_,1);
                  DisplayUtil.removeForParent(_loc5_);
                  DisplayUtil.removeForParent(_loc4_);
                  realign();
               }
               else
               {
                  _loc4_.setInvTime(param1,_loc5_);
               }
            }
            _loc3_++;
         }
      }
   }
}

