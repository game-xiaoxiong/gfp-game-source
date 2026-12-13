package com.gfp.core.info
{
   public class GodSummonGuardInfo
   {
      
      public static const SUMMON_TYPE:uint = 0;
      
      public static const GOD_TYPE:uint = 1;
      
      public var id:uint;
      
      public var type:uint;
      
      public var name:String;
      
      public var desc:String;
      
      public var atk:Number;
      
      public var def:Number;
      
      public var hp:Number;
      
      public var mp:Number;
      
      public var hit:Number;
      
      public var dodge:Number;
      
      public var crit:Number;
      
      public var fightPower:int;
      
      public var featureType:int;
      
      public var featureValue:int;
      
      public var recommendType:int;
      
      public var rank:int;
      
      public function GodSummonGuardInfo(param1:XML, param2:uint)
      {
         super();
         this.id = uint(param1.@ID);
         this.type = param2;
         this.name = param1.@Name;
         this.desc = param1.@Desc;
         this.fightPower = int(param1.@Power);
         var _loc3_:XML = XML(param1.Quality);
         this.atk = Number(_loc3_.@Atk);
         this.def = Number(_loc3_.@Def);
         this.hp = Number(_loc3_.@Hp);
         this.mp = Number(_loc3_.@Mp);
         this.hit = Number(_loc3_.@Hit);
         this.dodge = Number(_loc3_.@Dodge);
         this.crit = Number(_loc3_.@Crit);
         this.featureType = Number(_loc3_.@FeatureType);
         this.featureValue = Number(_loc3_.@FeatureValue);
         this.recommendType = int(_loc3_.@RecommendType);
         this.rank = int(_loc3_.@Rank);
      }
   }
}

