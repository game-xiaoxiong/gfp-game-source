package com.gfp.core.info.item
{
   public class ItemNorInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var SetID:int;
      
      public var subType:int;
      
      public var summonID:int;
      
      public var summonLv:int;
      
      public var qualityLevel:int;
      
      public var equipPart:int;
      
      public var viewLevel:String;
      
      public var useLv:int;
      
      public var price:int;
      
      public var repairPrice:int;
      
      public var exploitValue:int;
      
      public var honorLevel:int;
      
      public var suitGroup:int;
      
      public var gainMethod:int;
      
      public var sellPrice:int;
      
      public var descript:String;
      
      public var rule:String;
      
      public var atk:String;
      
      public var def:String;
      
      public var duration:int;
      
      public var strength:String;
      
      public var agility:String;
      
      public var bodyQuality:int;
      
      public var stamina:String;
      
      public var hpAdtion:String;
      
      public var mpAdtion:String;
      
      public var addHp:int;
      
      public var addPerHp:int;
      
      public var addMp:int;
      
      public var addPerMp:int;
      
      public var hit:String;
      
      public var dodge:String;
      
      public var crit:String;
      
      public var useEffect:int;
      
      public var url:String;
      
      public var lifeTime:int;
      
      public var hp:int;
      
      public var pp:int;
      
      public var fun:int;
      
      public var isCom:int;
      
      public var disabledDir:int;
      
      public var disabledStatus:int;
      
      public var skillID:int;
      
      public var publicCD:int;
      
      public var cd:int;
      
      public var play:int;
      
      public var addPower:int;
      
      public var addIQ:int;
      
      public var useAI:int;
      
      public var vipOnly:int;
      
      public var vipName:String;
      
      public var isConsume:int;
      
      public var useEnergy:int;
      
      public var sound:String;
      
      public var pkFireRange:int;
      
      public var tradable:int;
      
      public var tradability:int;
      
      public var vipTradability:int;
      
      public var shortcut:int;
      
      public var availableMap:String;
      
      public var decompose:int;
      
      public var dailyId:int;
      
      public var swapId:int;
      
      public var unDrop:int;
      
      public var role:int;
      
      public var shop:int;
      
      public var resID:int;
      
      public var isCanDestory:int;
      
      public var isCanUse:int;
      
      public var scoreExchange:String;
      
      public var batchUse:int;
      
      public var rideID:int;
      
      public var unStorage:int;
      
      public var equipRole:int;
      
      public var catID:int;
      
      public var itemMax:int;
      
      public var batSwapID:int;
      
      public var isTurnBack:Boolean;
      
      public var itemSwapID:int;
      
      public var itemSwapPrice:String;
      
      public var godId:uint;
      
      public var gfdTradeTax:Number;
      
      public var ypTradeTax:Number;
      
      public var Gradation:int;
      
      public var ComposeNextId:int;
      
      public var MaxLv:int;
      
      public var expiredTime:String;
      
      public var cotID:int;
      
      public var replace:Boolean;
      
      public var isFumoable:Boolean;
      
      public var isRonglianable:Boolean;
      
      public var isNewForgeable:int;
      
      public var classPoint:int;
      
      public var classId:int;
      
      public var orangeType:int;
      
      public var legendValue1:int;
      
      public var legendValue2:int;
      
      public var legendValue3:int;
      
      public var Open:int;
      
      public function ItemNorInfo()
      {
         super();
      }
      
      public function calcRoleById() : int
      {
         if(this.id <= 0)
         {
            return 0;
         }
         if(this.role > 0)
         {
            return this.role;
         }
         var _loc1_:int = this.id;
         while(int(_loc1_ / 10) != 0)
         {
            _loc1_ /= 10;
         }
         return _loc1_;
      }
   }
}

