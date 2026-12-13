package com.gfp.core.info
{
   public class MohunInfo
   {
      
      public static const MOHUN_ATK:int = 0;
      
      public static const MOHUN_DEF:int = 1;
      
      public static const MOHUN_DODGE:int = 2;
      
      public static const MOHUN_CRIT:int = 3;
      
      public static const MOHUN_HP:int = 4;
      
      public static const MOHUN_MP:int = 5;
      
      public static const MOHUN_HIT:int = 6;
      
      public var levelType:int;
      
      public var type:Vector.<int> = new Vector.<int>();
      
      public var value:Vector.<int> = new Vector.<int>();
      
      public function MohunInfo()
      {
         super();
      }
      
      public function getName(param1:int) : String
      {
         if(this.type.length > param1)
         {
            switch(this.type[param1])
            {
               case MOHUN_ATK:
                  return "攻击";
               case MOHUN_DEF:
                  return "防御";
               case MOHUN_DODGE:
                  return "闪避";
               case MOHUN_CRIT:
                  return "致命";
               case MOHUN_HP:
                  return "HP";
               case MOHUN_MP:
                  return "MP";
               case MOHUN_HIT:
                  return "命中";
            }
         }
         return "";
      }
   }
}

