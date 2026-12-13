package com.gfp.core.manager
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class CustomEventMananger
   {
      
      public static const TURN_BACK_AWARDS_PANEL_CLOSE:String = "turnBackAwardsPanelClose";
      
      public static const TEAM_GOLD_SCORE_CHANGED:String = "teamGoldScoreChanged";
      
      public static const ZHI_SHANG_YUN_XIAO_GAME_OVER:String = "zhiShangYunXiaoGameOver";
      
      public static const CAO_CHUAN_JIE_JIAN_GAME_OVER:String = "caoChuanJieJianGameOver";
      
      public static const YI_JI_DANG_QIAN_GAME_OVER:String = "yiJiDangQianGameOver";
      
      public static const QING_LONG_XIAN_SHI_GAME_OVER:String = "qingLongXianShiGameOver";
      
      public static const PEER_LESS_XUAN_WU_GAME_OVER:String = "peerLessXuanWuGameOver";
      
      public static const SHOOTER_GAME_OVER:String = "shooterGameOver";
      
      public static const STUPID_ZHU_QUE_GAME_OVER:String = "stupidZhuQueGameOver";
      
      public static const ZHI_SHANG_SCROE_SWAP:String = "zhiShangScroeSwap";
      
      public static const SAN_GUO_SCROE_SWAP:String = "sanGuoScroeSwap";
      
      public static const SAN_GUO_CHI_BI_START_TAKE:String = "sanGuoChiBiStartTake";
      
      public static const FIGHT_WAIT_CLOSE:String = "fightWaitClose";
      
      public static const SELF_TEAM_FIGHT_IMAGE_CHANGED:String = "selfTeamFightImageChanged";
      
      public static const SHARP_THEETH_CHOOSEN:String = "sharpTheethChoosen";
      
      public static const MINI_GAME_OVER:String = "miniGameOver";
      
      private static var _ed:EventDispatcher = new EventDispatcher();
      
      public function CustomEventMananger()
      {
         super();
      }
      
      public static function addEventLisnter(param1:String, param2:Function) : void
      {
         _ed.addEventListener(param1,param2);
      }
      
      public static function removeEventLisnter(param1:String, param2:Function) : void
      {
         _ed.removeEventListener(param1,param2);
      }
      
      public static function dispatchEvent(param1:Event) : void
      {
         _ed.dispatchEvent(param1);
      }
   }
}

