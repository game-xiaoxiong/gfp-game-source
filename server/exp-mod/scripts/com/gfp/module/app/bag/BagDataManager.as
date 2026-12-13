package com.gfp.module.app.bag
{
   import com.gfp.app.bag.BagEvent;
   import com.gfp.core.Constant;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.ActivityExchangeTimesManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.MainManager;
   import flash.events.EventDispatcher;
   import org.taomee.net.SocketEvent;
   
   public class BagDataManager extends EventDispatcher
   {
      
      private static const RECORED_ATTACH_MAGIC_WEAPON:Array = [12425,12426,12427,12428,12429,12430];
      
      private static var instance:BagDataManager = null;
      
      private var _clothData:Array;
      
      private var _fashionData:Array;
      
      private var _wearClothData:Array;
      
      private var _wearFashionData:Array;
      
      private var _itemData:Array;
      
      private var _materialsData:Array;
      
      public function BagDataManager()
      {
         super();
      }
      
      public static function getInstance() : BagDataManager
      {
         if(instance == null)
         {
            instance = new BagDataManager();
         }
         return instance;
      }
      
      public static function addCmdListener(cmd:String, func:Function) : void
      {
         getInstance().addEventListener(cmd,func);
      }
      
      public static function hasCmdListener(cmd:String) : Boolean
      {
         return getInstance().hasEventListener(cmd);
      }
      
      public static function removeCmdListener(cmd:String, func:Function) : void
      {
         getInstance().removeEventListener(cmd,func);
      }
      
      public static function requestBagCloths() : void
      {
         var info:SingleEquipInfo = null;
         var magicUniqueID:Array = [];
         for(var j:int = 0; j < RECORED_ATTACH_MAGIC_WEAPON.length; j++)
         {
            magicUniqueID.push(ActivityExchangeTimesManager.getTimes(RECORED_ATTACH_MAGIC_WEAPON[j]));
         }
         for(j = 0; j < MainManager.actorInfo.clothes.length; j++)
         {
            if(magicUniqueID.indexOf(MainManager.actorInfo.clothes[j].leftTime) != -1)
            {
               MainManager.actorInfo.clothes.splice(j,1);
               j--;
            }
         }
         ItemManager.updateEquipDurability();
         getInstance()._clothData = new Array();
         getInstance()._wearClothData = new Array();
         pickUpWearCloth(ItemManager.getPropertyEquipList(),MainManager.actorInfo.clothes,getInstance()._wearClothData,getInstance()._clothData);
         getInstance()._fashionData = new Array();
         getInstance()._wearFashionData = new Array();
         var temp:Array = [];
         pickUpWearCloth(ItemManager.getFashionEquipList(),MainManager.actorInfo.fashionClothes,getInstance()._wearFashionData,temp);
         for(var i:int = 0; i < temp.length; i++)
         {
            info = temp[i];
            if(ItemXMLInfo.getEquipRole(info.itemID) != Constant.ROLE_MAGIC)
            {
               getInstance()._fashionData.push(info);
            }
         }
      }
      
      private static function pickUpWearCloth(totalArr:Array, pickArr:Vector.<SingleEquipInfo>, wearData:Array, otherData:Array) : void
      {
         totalArr.forEach(function(info:SingleEquipInfo, index:int, arr:Array):void
         {
            var wInfo:SingleEquipInfo = null;
            var bEquip:Boolean = false;
            for each(wInfo in pickArr)
            {
               if(info.leftTime == wInfo.leftTime)
               {
                  bEquip = true;
                  break;
               }
            }
            if(bEquip)
            {
               wearData.push(info);
            }
            else
            {
               otherData.push(info);
            }
         });
      }
      
      private static function onGetEquips(e:SocketEvent) : void
      {
      }
      
      public static function requestBagItems() : void
      {
         getInstance()._itemData = ItemManager.itemList;
      }
      
      public static function requestBagMaterials() : void
      {
         getInstance()._materialsData = ItemManager.materialsList;
      }
      
      private static function onGetItems(e:SocketEvent) : void
      {
      }
      
      public static function putOnCloth(equip:SingleEquipInfo) : void
      {
         if(ItemXMLInfo.isFashionEquip(equip.itemID))
         {
            putOnWearFashion(equip);
         }
         else
         {
            putOnWearProperty(equip);
         }
      }
      
      public static function putOnWearProperty(equip:SingleEquipInfo) : void
      {
         getInstance()._clothData.splice(getInstance()._clothData.indexOf(equip),1);
         getInstance()._wearClothData.push(equip);
         getInstance().dispatchEvent(new BagEvent(BagEvent.EQUIP_CHANGE));
      }
      
      public static function putOnWearFashion(equip:SingleEquipInfo) : void
      {
         getInstance()._fashionData.splice(getInstance()._fashionData.indexOf(equip),1);
         getInstance()._wearFashionData.push(equip);
         getInstance().dispatchEvent(new BagEvent(BagEvent.EQUIP_CHANGE));
      }
      
      public static function putOffCloth(equip:SingleEquipInfo) : void
      {
         if(ItemXMLInfo.isFashionEquip(equip.itemID))
         {
            putOffWearFashion(equip);
         }
         else
         {
            putOffWearProperty(equip);
         }
      }
      
      public static function putOffWearProperty(equip:SingleEquipInfo) : void
      {
         getInstance()._wearClothData.splice(getInstance()._wearClothData.indexOf(equip),1);
         getInstance()._clothData.unshift(equip);
         getInstance().dispatchEvent(new BagEvent(BagEvent.EQUIP_CHANGE));
      }
      
      public static function putOffWearFashion(equip:SingleEquipInfo) : void
      {
         getInstance()._wearFashionData.splice(getInstance()._wearFashionData.indexOf(equip),1);
         getInstance()._fashionData.unshift(equip);
         getInstance().dispatchEvent(new BagEvent(BagEvent.EQUIP_CHANGE));
      }
      
      public static function get wearDataVec() : Vector.<SingleEquipInfo>
      {
         var arr:Array = getInstance()._wearClothData;
         var vector:Vector.<SingleEquipInfo> = new Vector.<SingleEquipInfo>();
         for(var i:uint = 0; i < arr.length; i++)
         {
            vector.push(arr[i] as SingleEquipInfo);
         }
         return vector;
      }
      
      public static function get clothData() : Array
      {
         return getInstance()._clothData;
      }
      
      public static function get fashionData() : Array
      {
         return getInstance()._fashionData;
      }
      
      public static function get wearClothData() : Array
      {
         return getInstance()._wearClothData;
      }
      
      public static function get wearFashionData() : Array
      {
         return getInstance()._wearFashionData;
      }
      
      public static function get wearAllEquip() : Array
      {
         return getInstance()._wearFashionData.concat(getInstance()._wearClothData);
      }
      
      public static function get itemData() : Array
      {
         return getInstance()._itemData;
      }
      
      public static function get materialsData() : Array
      {
         return getInstance()._materialsData;
      }
   }
}

