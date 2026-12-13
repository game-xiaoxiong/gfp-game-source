package com.gfp.core.events
{
   import com.gfp.core.utils.StringConstants;
   import flash.events.Event;
   
   public class TaskActionEvent extends Event
   {
      
      public static const TASK_SIMPLEACTION:String = "simpleAction";
      
      public static const TASK_TALKTO:String = "talkTo";
      
      public static const TASK_COLLECT:String = "collect";
      
      public static const TASK_EQUIPCOLLECT:String = "equipCollect";
      
      public static const TASK_MAPCOLLECT:String = "mapCollect";
      
      public static const TASK_MONSTERWANTED:String = "monsterWanted";
      
      public static const TASK_MINIGAMEPLAY:String = "minigamePlay";
      
      public static const TASK_ANIMATION_START:String = "animationStart";
      
      public static const TASK_ANIMATION_FINISH:String = "animationFinish";
      
      public static const TASK_ITEMUSE:String = "itemUse";
      
      public static const TASK_TOLLGATE_DIFFICLTY:String = "tollgateDifficlty";
      
      public static const TASK_DIFFICULTY_MONSTERWANTED:String = "difficltyMonsterWanted";
      
      public static const TASK_TOLLGATE_PASSED:String = "tollgatePassed";
      
      public static const TASK_ALL_TOLLGATE_DIFFICLTY:String = "allTollgateDifficlty";
      
      public static const TASK_PVP_WIN:String = "pvpWin";
      
      public static const TASK_PVP_UNWIN:String = "pvpUnWin";
      
      public static const TASK_PUZZLE_RIGHT:String = "puzzleRight";
      
      public static const TASK_PUZZLE_RIGHT_CUSTOM:String = "puzzleRightCustom";
      
      public static const TASK_CUSTOM_FINISH:String = "customFinish";
      
      public static const TASK_ENTERAREA:String = "task_enterArea";
      
      public static const TASK_FIGHT_TEAMMAJOR:String = "task_fightTeamMajor";
      
      public static const TASK_TOLLGATE_ENTER_STATUS:String = "tollgateEnterStatus";
      
      public static const TASK_TOLLGATE_DETAIL_INFO:String = "tollgateDetailInfo";
      
      public static const TASK_OPEN_SECRET_BOX:String = "openSecretBox";
      
      public static const TASK_FRIEND_ADD:String = "task_friend_add";
      
      public static const TASK_HIT_HAPPENED:String = "taskHitHappened";
      
      public static const TASK_AUTO_FIGHT_START:String = "taskAutoFightStart";
      
      public static const TASK_GREEN_DRAGON_WISH:String = "taskGreenDragonWish";
      
      public static const TASK_GO_SOMEWHERE:String = "taskGoSomeWhere";
      
      public static const TASK_AUTO_LOOT_MONSTER_WANTED:String = "auto_loot_monster_wanted";
      
      public static const TASK_TOLLGATE_AUTO_PASSED:String = "tollgate_auto_passed";
      
      public var param:Object;
      
      public function TaskActionEvent(param1:String, param2:Object = "")
      {
         var _loc3_:String = null;
         if(param2)
         {
            this.param = param2;
            _loc3_ = param1 + StringConstants.SIGN + param2.toString();
         }
         else
         {
            _loc3_ = param1;
         }
         super(_loc3_);
      }
   }
}

