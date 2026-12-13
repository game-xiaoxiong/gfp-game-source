package com.gfp.core.action.mouse
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.normal.PosMoveAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.model.IActionSprite;
   import flash.geom.Point;
   
   public class MouseProcess
   {
      
      public function MouseProcess()
      {
         super();
      }
      
      public static function execWalk(param1:IActionSprite, param2:Point, param3:Boolean = true) : void
      {
         var _loc4_:ActionInfo = null;
         param1.actionManager.clear();
         if(param1.h == 0)
         {
            _loc4_ = ActionXMLInfo.getInfo(9001);
            param1.execAction(new PosMoveAction(_loc4_,param2,param3));
         }
      }
      
      public static function execRun(param1:IActionSprite, param2:Point, param3:Boolean = true) : void
      {
         var _loc4_:ActionInfo = null;
         param1.actionManager.clear();
         if(param1.h == 0)
         {
            _loc4_ = ActionXMLInfo.getInfo(9002);
            param1.execAction(new PosMoveAction(_loc4_,param2,param3));
         }
      }
   }
}

