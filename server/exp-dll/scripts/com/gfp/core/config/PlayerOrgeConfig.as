package com.gfp.core.config
{
   import com.gfp.core.config.xml.PlayerOrgeXMLInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   
   public class PlayerOrgeConfig
   {
      
      private static const MONKEY:Array = [100321,100322,100323,100324,100325,100326,100327];
      
      private static const RABBIT:Array = [200321,200322,200323,200324,200325,200326,200327,200084];
      
      private static const PANDA:Array = [300321,300322,300323,300324,300325,300326,300327,300084];
      
      private static const DRAGON:Array = [400211,400212,400213,400214,400215,400216,400217];
      
      public function PlayerOrgeConfig()
      {
         super();
      }
      
      public static function getUserInfo(param1:UserInfo) : UserInfo
      {
         var _loc4_:SingleEquipInfo = null;
         var _loc2_:Array = [];
         if(PlayerOrgeXMLInfo.isMonkey(param1.roleType))
         {
            _loc2_ = MONKEY;
         }
         else if(PlayerOrgeXMLInfo.isRabbit(param1.roleType))
         {
            _loc2_ = RABBIT;
         }
         else if(PlayerOrgeXMLInfo.isPanda(param1.roleType))
         {
            _loc2_ = PANDA;
         }
         else if(PlayerOrgeXMLInfo.isDragon(param1.roleType))
         {
            _loc2_ = DRAGON;
         }
         param1.clothes.fixed = false;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = new SingleEquipInfo();
            _loc4_.itemID = _loc2_[_loc3_];
            param1.clothes.push(_loc4_);
            _loc3_++;
         }
         return param1;
      }
   }
}

