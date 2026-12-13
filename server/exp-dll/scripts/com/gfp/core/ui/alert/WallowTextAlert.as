package com.gfp.core.ui.alert
{
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.ui.alert.txt.TextAlertLine;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import org.taomee.utils.DisplayUtil;
   
   public class WallowTextAlert
   {
      
      private static var _instance:WallowTextAlert;
      
      private var txtline:TextAlertLine = new TextAlertLine();
      
      private var timeOutId:int;
      
      public function WallowTextAlert()
      {
         super();
      }
      
      public static function get instance() : WallowTextAlert
      {
         if(_instance == null)
         {
            _instance = new WallowTextAlert();
         }
         return _instance;
      }
      
      public function show(param1:String, param2:uint = 16776960, param3:uint = 0) : void
      {
         this.txtline.init(param1,param2,param3);
         this.txtline.y = 86;
         LayerManager.root.addChild(this.txtline);
         clearTimeout(this.timeOutId);
         this.timeOutId = setTimeout(this.onTimeOut,50000);
      }
      
      private function onTimeOut() : void
      {
         DisplayUtil.removeForParent(this.txtline);
         clearTimeout(this.timeOutId);
      }
   }
}

