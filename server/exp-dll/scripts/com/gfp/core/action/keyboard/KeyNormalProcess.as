package com.gfp.core.action.keyboard
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.action.normal.JumpAction;
   import com.gfp.core.action.normal.MoveAction;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.effect.skill.SkillLiYaRotate;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.model.IActionSprite;
   
   public class KeyNormalProcess
   {
      
      public function KeyNormalProcess()
      {
         super();
      }
      
      public static function exec(param1:IActionSprite, param2:uint, param3:String, param4:Boolean = true) : void
      {
         switch(param2)
         {
            case 10002:
               exec_10002(param1,param2,param3,param4);
               break;
            case 10003:
               exec_10003(param1,param2,param3,param4);
               break;
            case 11001:
            case 11003:
               exec_11001(param1,param2,param3,param4);
         }
      }
      
      private static function exec_10002(param1:IActionSprite, param2:uint, param3:String, param4:Boolean = true) : void
      {
         var _loc5_:ActionInfo = null;
         var _loc6_:uint = 0;
         var _loc7_:BaseAction = null;
         var _loc8_:SkillLiYaRotate = null;
         _loc5_ = ActionXMLInfo.getInfo(param2);
         if(_loc5_)
         {
            switch(param3)
            {
               case "1":
                  _loc6_ = 2;
                  break;
               case "2":
                  _loc6_ = 3;
                  break;
               case "3":
                  _loc6_ = 1;
                  break;
               case "4":
                  _loc6_ = 0;
                  break;
               case "1_3":
                  _loc6_ = 4;
                  break;
               case "2_3":
                  _loc6_ = 5;
                  break;
               case "1_4":
                  _loc6_ = 6;
                  break;
               case "2_4":
                  _loc6_ = 7;
            }
            _loc7_ = new MoveAction(_loc5_,_loc6_,param4);
            _loc8_ = MainManager.actorModel.effectManager.getEffect("SkillLiYaRotate") as SkillLiYaRotate;
            if(_loc8_)
            {
               _loc8_.syncMoveAction(_loc7_);
               return;
            }
            param1.execAction(_loc7_);
         }
      }
      
      private static function exec_10003(param1:IActionSprite, param2:uint, param3:String, param4:Boolean = true) : void
      {
         var _loc5_:ActionInfo = null;
         var _loc6_:uint = 0;
         var _loc7_:BaseAction = null;
         _loc5_ = ActionXMLInfo.getInfo(param2);
         if(_loc5_)
         {
            switch(param3)
            {
               case "1_1":
                  _loc6_ = 2;
                  break;
               case "2_2":
                  _loc6_ = 3;
                  break;
               case "3_3":
                  _loc6_ = 1;
                  break;
               case "4_4":
                  _loc6_ = 0;
            }
            _loc7_ = new MoveAction(_loc5_,_loc6_,param4);
            param1.execAction(_loc7_);
         }
      }
      
      private static function exec_11001(param1:IActionSprite, param2:uint, param3:String, param4:Boolean = true) : void
      {
         var _loc5_:ActionInfo = null;
         var _loc6_:BaseAction = null;
         _loc5_ = ActionXMLInfo.getInfo(param2);
         if(_loc5_)
         {
            _loc6_ = new JumpAction(_loc5_,param4);
            param1.execAction(_loc6_);
         }
      }
   }
}

