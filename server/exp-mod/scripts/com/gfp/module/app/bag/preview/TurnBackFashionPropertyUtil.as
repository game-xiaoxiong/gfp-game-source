package com.gfp.module.app.bag.preview
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.utils.StrengthenNumUtil;
   import com.gfp.core.utils.TextFormatUtil;
   import org.taomee.ds.HashMap;
   
   public class TurnBackFashionPropertyUtil
   {
      
      public function TurnBackFashionPropertyUtil()
      {
         super();
      }
      
      public static function getEquipPropertyDes(info:SingleEquipInfo) : String
      {
         var equipBase:String = getEquipBaseInfo(info);
         return (equipBase == "" ? "" : equipBase + "\n") + getEquipAttributeInfo(info);
      }
      
      private static function getEquipBaseInfo(info:SingleEquipInfo) : String
      {
         var strengthenAtkAdd:uint = 0;
         var atkArr:Array = null;
         var atkMin:uint = 0;
         var atkMax:uint = 0;
         var strengthenDefAdd:uint = 0;
         var baseStr:String = "";
         var attack:String = ItemXMLInfo.getAttack(info.itemID);
         if(attack != "" && attack != "0 0")
         {
            strengthenAtkAdd = uint(StrengthenNumUtil.getEquiptStrengthenAtkAdd(info));
            atkArr = attack.split(" ");
            if(uint(atkArr[0]) != 0 || uint(atkArr[1]) != 0)
            {
               atkMin = uint(atkArr[0]) + strengthenAtkAdd;
               atkMax = uint(atkArr[1]) + strengthenAtkAdd;
               baseStr += CoreLanguageDefine.ITEM_INFO_TIP_ARR[11] + "+" + atkArr[0];
               baseStr += "\n";
            }
         }
         var defense:String = ItemXMLInfo.getDefense(info.itemID);
         if(uint(defense) != 0)
         {
            strengthenDefAdd = uint(StrengthenNumUtil.getClothDefAdd(info));
            baseStr += CoreLanguageDefine.ITEM_INFO_TIP_ARR[12] + "：" + defense;
            baseStr += "\n";
         }
         return baseStr.substr(0,baseStr.length - 1);
      }
      
      private static function getEquipAttributeInfo(info:SingleEquipInfo) : String
      {
         var map:HashMap = null;
         var bodyQualityAdd:uint = 0;
         var hpAdd:uint = 0;
         var dodgeAdd:uint = 0;
         var agilityAdd:uint = 0;
         var strengthAdd:uint = 0;
         var liqiAdd:uint = 0;
         var hitAdd:uint = 0;
         var type:int = 0;
         var attributeStr:String = "";
         var strength:String = ItemXMLInfo.getStrength(info.itemID);
         if(ItemXMLInfo.getEquipPart(info.itemID) == ItemXMLInfo.EQUIPT_PART_WEAPON)
         {
            map = StrengthenNumUtil.getWeaponSubjoinAdd(info.itemID,info.strengthenLV);
            agilityAdd = map.getKey("agility") == null ? 0 : uint(map.getKey("agility"));
            strengthAdd = map.getKey("strength") == null ? 0 : uint(map.getKey("strength"));
            hitAdd = map.getKey("hit") == null ? 0 : uint(map.getKey("hit"));
         }
         else
         {
            map = StrengthenNumUtil.getClothoesSubjoinAdd(info.itemID,info.strengthenLV);
            bodyQualityAdd = map.getKey("bodyQuality") == null ? 0 : uint(map.getKey("bodyQuality"));
            hpAdd = map.getKey("hp") == null ? 0 : uint(map.getKey("hp"));
            dodgeAdd = map.getKey("dodge") == null ? 0 : uint(map.getKey("dodge"));
            liqiAdd = uint(map.getKey("liqi"));
         }
         if(uint(strength) != 0)
         {
            strengthAdd += uint(strength);
            attributeStr += CoreLanguageDefine.ITEM_INFO_TIP_ARR[3] + " + " + strengthAdd + "\n";
         }
         var agility:String = ItemXMLInfo.getAgility(info.itemID);
         if(uint(agility) != 0)
         {
            agilityAdd += uint(agility);
            attributeStr += CoreLanguageDefine.ITEM_INFO_TIP_ARR[4] + " + " + agilityAdd + "\n";
         }
         var bodyQuality:String = ItemXMLInfo.getBodyQuality(info.itemID);
         if(uint(bodyQuality) != 0)
         {
            bodyQualityAdd += uint(bodyQuality);
            attributeStr += CoreLanguageDefine.ITEM_INFO_TIP_ARR[5] + " + " + bodyQualityAdd + "\n";
         }
         var stamina:String = ItemXMLInfo.getStamina(info.itemID);
         if(uint(stamina) != 0)
         {
            attributeStr += CoreLanguageDefine.ITEM_INFO_TIP_ARR[18] + " + " + stamina + "\n";
         }
         var hp:String = ItemXMLInfo.getHPAddition(info.itemID);
         if(uint(hp) != 0)
         {
            attributeStr += "HP + " + hp + "\n";
         }
         var mp:String = ItemXMLInfo.getMPAddition(info.itemID);
         if(uint(mp) != 0)
         {
            attributeStr += "MP + " + mp + "\n";
         }
         var hpr:int = int(ItemXMLInfo.getHPRecover(info.itemID));
         if(hpr > 0)
         {
            hpAdd += uint(hpr);
            attributeStr += CoreLanguageDefine.ITEM_INFO_TIP_ARR[6] + " + " + hpAdd + "\n";
         }
         var mpr:int = int(ItemXMLInfo.getMPRecover(info.itemID));
         if(mpr > 0)
         {
            attributeStr += CoreLanguageDefine.ITEM_INFO_TIP_ARR[7] + " + " + mpr + "\n";
         }
         var hit:String = ItemXMLInfo.getHitRate(info.itemID);
         if(uint(hit) != 0)
         {
            hitAdd += uint(hit);
            attributeStr += CoreLanguageDefine.ITEM_INFO_TIP_ARR[8] + " + " + hitAdd + "\n";
         }
         var dodge:String = ItemXMLInfo.getDodge(info.itemID);
         if(uint(dodge) != 0)
         {
            dodgeAdd += uint(dodge);
            attributeStr += CoreLanguageDefine.ITEM_INFO_TIP_ARR[9] + " + " + dodgeAdd + "\n";
         }
         var crit:String = ItemXMLInfo.getCrit(info.itemID);
         if(uint(crit) != 0)
         {
            attributeStr += "暴击 + " + crit + "\n";
         }
         var qili:String = ItemXMLInfo.getStamina(info.itemID,info.level);
         if(uint(qili) != 0)
         {
            liqiAdd += uint(qili);
            attributeStr += CoreLanguageDefine.ITEM_INFO_TIP_ARR[25] + " + " + liqiAdd + "\n";
         }
         if(info.skillID != 0 && info.skillRate != 0)
         {
            type = int(SkillXMLInfo.getType(info.skillID));
            if(type == 1)
            {
               attributeStr += TextFormatUtil.substitute(CoreLanguageDefine.ITEM_INFO_TIP_ARR[24],SkillXMLInfo.getName(info.skillID),info.skillRate) + "\n";
            }
            else
            {
               attributeStr += TextFormatUtil.substitute(CoreLanguageDefine.ITEM_INFO_TIP_ARR[23],SkillXMLInfo.getName(info.skillID),info.skillRate) + "\n";
            }
         }
         return attributeStr.substr(0,attributeStr.length - 1);
      }
   }
}

