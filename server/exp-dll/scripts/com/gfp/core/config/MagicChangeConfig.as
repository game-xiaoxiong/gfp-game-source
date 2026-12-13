package com.gfp.core.config
{
   import com.gfp.core.utils.EquipPart;
   import org.taomee.ds.HashMap;
   
   public class MagicChangeConfig
   {
      
      public static const MONK:int = 28;
      
      public static const FUDO:int = 29;
      
      public static const WHITE_DEMON:int = 30;
      
      public static const ZHU_GE_LIANG:int = 31;
      
      public static const ROLE_LIST:Array = [MONK,FUDO,WHITE_DEMON,ZHU_GE_LIANG];
      
      private static var _defMap:HashMap = new HashMap();
      
      setup();
      
      public function MagicChangeConfig()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc1_:HashMap = new HashMap();
         _loc1_ = new HashMap();
         _loc1_.add(EquipPart.FASHION_CLOTH,2800002);
         _loc1_.add(EquipPart.FASHION_WEAPON,2800001);
         _defMap.add(MONK,_loc1_);
         _loc1_ = new HashMap();
         _loc1_.add(EquipPart.FASHION_CLOTH,2800003);
         _loc1_.add(EquipPart.FASHION_WEAPON,2800004);
         _defMap.add(FUDO,_loc1_);
         _loc1_ = new HashMap();
         _loc1_.add(EquipPart.FASHION_CLOTH,2800005);
         _loc1_.add(EquipPart.FASHION_WEAPON,2800006);
         _defMap.add(WHITE_DEMON,_loc1_);
         _loc1_ = new HashMap();
         _loc1_.add(EquipPart.FASHION_CLOTH,2800007);
         _loc1_.add(EquipPart.FASHION_WEAPON,2800008);
         _defMap.add(ZHU_GE_LIANG,_loc1_);
      }
      
      public static function getDefItems(param1:uint) : HashMap
      {
         var defMap:HashMap = null;
         var roleType:uint = param1;
         var map:HashMap = _defMap.getValue(roleType);
         if(map)
         {
            defMap = new HashMap();
            map.forEach(function(param1:uint, param2:*):void
            {
               defMap.add(param1,param2);
            });
            return defMap;
         }
         return null;
      }
   }
}

