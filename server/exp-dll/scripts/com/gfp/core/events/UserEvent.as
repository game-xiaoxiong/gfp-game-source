package com.gfp.core.events
{
   import flash.events.Event;
   
   public class UserEvent extends Event
   {
      
      public static const ADD_TO_STAGE:String = "add_to_stage";
      
      public static const REMOVE_FROM_STAGE:String = "remove_from_stage";
      
      public static const MOVE_OUT_MAP:String = "move_out_map";
      
      public static const CLICK:String = "userClick";
      
      public static const PLANT_CLICK:String = "plantClick";
      
      public static const GROW_CHANGE:String = "growChange";
      
      public static const COINS_OVERFLOW:String = "cons_overflow";
      
      public static const GFD_CHANGE:String = "GFD_CHANGE";
      
      public static const LVL_CHANGE:String = "lvl_change";
      
      public static const ASSET_CHANGE:String = "assetChange";
      
      public static const COIN_CHANGE:String = "coin_change";
      
      public static const DELETE_ITEM:String = "delete_item";
      
      public static const SKILL_CHANGE:String = "skillChange";
      
      public static const HP_CHANGE:String = "hpChange";
      
      public static const MP_CHANGE:String = "mpChange";
      
      public static const DIE:String = "die";
      
      public static const BUFF:String = "buff";
      
      public static const EXPLODED:String = "exploded";
      
      public static const BORN:String = "born";
      
      public static const LEAVE:String = "leave";
      
      public static const RECYCLE:String = "recycle";
      
      public static const CLOTH_CHANGE:String = "clothChange";
      
      public static const ROLE_VIEW_CHANGE:String = "roleViewChange";
      
      public static const ROLE_VIEW_CHANGE_OVER:String = "roleViewChange_OVER";
      
      public static const NICK_CHANGE:String = "nickChange";
      
      public static const FIght_POWER_CHANGE:String = "fight_power_change";
      
      public static const FIGHT_TEAM_INFO_CHANGE:String = "fightTeamInfoChange";
      
      public static const ADD_ITEM_QUICK:String = "addItemQuick";
      
      public static const SUMMONE_INFO:String = "summonInfo";
      
      public static const SUMMONE_RAGE_CHANGE:String = "summone_rage_change";
      
      public static const SUMMONE_REVIVE:String = "summone_Revive";
      
      public static const ACHIEVEPOINT_CHANGE:String = "achievePoint_change";
      
      public static const TITLE_CHANGE:String = "title_change";
      
      public static const TITLE_PRE_CHANGE:String = "TITLE_PRE_CHANGE";
      
      public static const PVP_CHANGE:String = "pvp_change";
      
      public static const BOARD_CLOSE:String = "board_close";
      
      public static const USER_CHAT_CLICK:String = "user_chat_Click";
      
      public static const FIGHT_POWER_CHANGED:String = "fightPowerChanged";
      
      public static const FIGHT_RAGE_CHANGED:String = "fight_Rage_Changed";
      
      public static const MOHUA_PRO_CHANGE:String = "mohuaPorChange";
      
      public static const TURN_BACK:String = "userTurnBack";
      
      public static const SECOND_TURN_BACK:String = "second_turnback";
      
      public static const ACTIVE_NEW_LV:String = "activeNewLv";
      
      public static const USER_DPS_HIT:String = "userDpsHit";
      
      public static const JOIN_PVP_SUCCESS:String = "joinPvpSucess";
      
      public static const USER_SIDE_CHANGED:String = "userSideChanged";
      
      public static const USER_KILL_POINT_CHANGED:String = "userKillPointChanged";
      
      public static const USER_TUAN100_CHANGED:String = "userTuan100Changed";
      
      public static const USER_FAMOUSE_PEOPLE_CHANGED:String = "userFamousePeopleChanged";
      
      public static const USER_COUNTRY_CHANGED:String = "userCountryChanged";
      
      public static const NICK_NAME_CHANGED:String = "userNickChanged";
      
      public static const RE_BORN:String = "useReBorn";
      
      public static const CHANGCHANNEL:String = "changeChannel";
      
      private var _data:*;
      
      public function UserEvent(param1:String, param2:* = null)
      {
         super(param1);
         this._data = param2;
      }
      
      public function get data() : *
      {
         return this._data;
      }
      
      override public function clone() : Event
      {
         return new UserEvent(type,this.data);
      }
   }
}

