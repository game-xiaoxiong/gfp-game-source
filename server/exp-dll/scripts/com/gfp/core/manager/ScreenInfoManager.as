package com.gfp.core.manager
{
   import com.gfp.core.ui.ComboHitBox;
   import com.gfp.core.ui.TaskCompleteBox;
   
   public class ScreenInfoManager
   {
      
      private static var _comboHitBox:ComboHitBox;
      
      private static var _taskCompleteBox:TaskCompleteBox;
      
      public function ScreenInfoManager()
      {
         super();
      }
      
      public static function showComboHit(param1:uint) : void
      {
         if(_comboHitBox == null)
         {
            _comboHitBox = new ComboHitBox();
            _comboHitBox.x = 760;
            _comboHitBox.y = 160;
         }
         _comboHitBox.showHits(param1);
         if(_comboHitBox.parent != LayerManager.mapLevel)
         {
            LayerManager.mapLevel.addChild(_comboHitBox);
         }
      }
      
      public static function showTaskComplete() : void
      {
         if(_taskCompleteBox == null)
         {
            _taskCompleteBox = new TaskCompleteBox();
            _taskCompleteBox.x = 480 * LayerManager.stageWidth / 960;
            _taskCompleteBox.y = 200 * LayerManager.stageHeight / 560;
         }
         if(_taskCompleteBox.parent != LayerManager.mapLevel)
         {
            LayerManager.mapLevel.addChild(_taskCompleteBox);
         }
         _taskCompleteBox.play();
      }
   }
}

