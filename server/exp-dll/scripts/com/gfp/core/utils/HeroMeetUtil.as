package com.gfp.core.utils
{
   public class HeroMeetUtil
   {
      
      public function HeroMeetUtil()
      {
         super();
      }
      
      public static function isMatchTime() : Boolean
      {
         var _loc1_:uint = TimeUtil.getSeverMonth();
         var _loc2_:uint = TimeUtil.getSeverDayIndex();
         var _loc3_:uint = TimeUtil.getSeverHours();
         if(_loc1_ == 11)
         {
            if(_loc2_ >= 25 && _loc2_ <= 27)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function getMatchErrTimeTxt() : String
      {
         return "小侠士,还没到比赛时间。比赛时间为11月25日~11月27日";
      }
      
      public static function isWeedoutTime() : Boolean
      {
         var _loc1_:uint = TimeUtil.getSeverMonth();
         var _loc2_:uint = TimeUtil.getSeverDayIndex();
         var _loc3_:uint = TimeUtil.getSeverHours();
         if(_loc1_ == 11)
         {
            if(_loc2_ == 25 && (_loc3_ >= 19 && _loc3_ < 21))
            {
               return true;
            }
            if(_loc2_ >= 25 && _loc2_ <= 27)
            {
               if(_loc3_ >= 19 && _loc3_ < 21)
               {
                  return true;
               }
               if(_loc3_ >= 13 && _loc3_ < 21 && _loc2_ > 25)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public static function getWeedoutErrTimeTxt() : String
      {
         return "小侠士,还没到比赛时间。淘汰赛比赛时间为  周五，周六，周日，19:00~21:00 和 周六，周日 13:00~15:00";
      }
      
      public static function isKingTime() : Boolean
      {
         var _loc1_:uint = TimeUtil.getSeverMonth();
         var _loc2_:uint = TimeUtil.getSeverDayIndex();
         var _loc3_:uint = TimeUtil.getSeverHours();
         if(_loc1_ == 12)
         {
            if(_loc2_ >= 3 && _loc2_ <= 4)
            {
               if(_loc3_ >= 13 && _loc3_ < 15)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public static function getKingErrTimeTxt() : String
      {
         return "小侠士,还没到比赛时间。比赛时间为12月3日~12月4日的13:00~15:00";
      }
   }
}

