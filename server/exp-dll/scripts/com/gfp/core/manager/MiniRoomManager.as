package com.gfp.core.manager
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.FieldInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.model.PlantsModel;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import org.taomee.ds.HashMap;
   
   public class MiniRoomManager
   {
      
      private static var _ownerID:uint;
      
      public static var ownerNick:String;
      
      public static var createTime:uint;
      
      public static var helpPoint:uint;
      
      private static var _ed:EventDispatcher;
      
      private static var _fieldMap:HashMap = new HashMap();
      
      private static var _fieldInfoMap:HashMap = new HashMap();
      
      private static var _dataMap:HashMap = new HashMap();
      
      public static var roomLv:uint = 1;
      
      public function MiniRoomManager()
      {
         super();
      }
      
      public static function execStatusChange(param1:uint, param2:uint, param3:uint, param4:uint) : void
      {
         var fieldID:uint = param1;
         var status:uint = param2;
         var stateTime:uint = param3;
         var waterTime:uint = param4;
         _dataMap.eachValue(function(param1:PlantsModel):void
         {
            if(param1.plantsInfo.fieldID == fieldID)
            {
               param1.status = status;
               param1.plantsInfo.stateTime = stateTime;
               param1.plantsInfo.waterTime = waterTime;
            }
         });
      }
      
      public static function execActionByFieldID(param1:uint, param2:BaseAction) : void
      {
         var fieldID:uint = param1;
         var actoin:BaseAction = param2;
         _dataMap.eachValue(function(param1:PlantsModel):void
         {
            if(param1.plantsInfo.fieldID == fieldID)
            {
               param1.execAction(actoin);
            }
         });
      }
      
      public static function getModel(param1:uint) : PlantsModel
      {
         return _dataMap.getValue(param1);
      }
      
      public static function getPlantByField(param1:uint) : PlantsModel
      {
         var m:PlantsModel = null;
         var fieldID:uint = param1;
         _dataMap.eachValue(function(param1:PlantsModel):void
         {
            if(param1.plantsInfo.fieldID == fieldID)
            {
               m = param1;
            }
         });
         return m;
      }
      
      public static function add(param1:uint, param2:PlantsModel) : void
      {
         _dataMap.add(param1,param2);
      }
      
      public static function remove(param1:uint) : void
      {
         _dataMap.remove(param1);
      }
      
      public static function addField(param1:uint, param2:MovieClip) : void
      {
         _fieldMap.add(param1,param2);
      }
      
      public static function addFieldInfo(param1:uint, param2:FieldInfo) : void
      {
         _fieldInfoMap.add(param1,param2);
      }
      
      public static function removeField(param1:uint) : void
      {
         _fieldMap.remove(param1);
      }
      
      public static function removeFieldInfo(param1:uint) : void
      {
         _fieldInfoMap.remove(param1);
      }
      
      public static function getFieldInfo(param1:uint) : FieldInfo
      {
         return _fieldInfoMap.getValue(param1);
      }
      
      public static function getField(param1:uint) : MovieClip
      {
         return _fieldMap.getValue(param1);
      }
      
      public static function execRoomLevel(param1:uint) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < param1 + 5)
         {
            getField(_loc2_ + 1).gotoAndStop(1);
            _loc2_++;
         }
      }
      
      public static function isSowabled(param1:uint, param2:uint) : Boolean
      {
         return param1 <= param2 + 5;
      }
      
      public static function clear() : void
      {
         _dataMap.clear();
         _fieldMap.clear();
         _fieldInfoMap.clear();
      }
      
      public static function destroy() : void
      {
         _dataMap.clear();
         _fieldMap.clear();
         _fieldInfoMap.clear();
      }
      
      public static function get ownerID() : uint
      {
         return _ownerID;
      }
      
      public static function set ownerID(param1:uint) : void
      {
         _ownerID = param1;
      }
      
      public static function isSelfMiniRoom() : Boolean
      {
         return _ownerID == MainManager.actorInfo.userID;
      }
      
      public static function getSeeds() : Vector.<SingleItemInfo>
      {
         var _loc3_:SingleItemInfo = null;
         var _loc1_:Vector.<SingleItemInfo> = new Vector.<SingleItemInfo>();
         var _loc2_:Array = ItemManager.itemList;
         for each(_loc3_ in _loc2_)
         {
            if(ItemXMLInfo.getCatID(_loc3_.itemID) == ItemXMLInfo.PLANTS_SEED_CAT)
            {
               _loc1_.push(_loc3_);
            }
         }
         return _loc1_;
      }
      
      public static function getManures() : Vector.<SingleItemInfo>
      {
         var _loc3_:SingleItemInfo = null;
         var _loc1_:Vector.<SingleItemInfo> = new Vector.<SingleItemInfo>();
         var _loc2_:Array = ItemManager.itemList;
         for each(_loc3_ in _loc2_)
         {
            if(ItemXMLInfo.getCatID(_loc3_.itemID) == ItemXMLInfo.PLANTS_MANURE_CAT)
            {
               _loc1_.push(_loc3_);
            }
         }
         return _loc1_;
      }
      
      public static function getTools() : Vector.<SingleItemInfo>
      {
         var _loc3_:SingleItemInfo = null;
         var _loc1_:Vector.<SingleItemInfo> = new Vector.<SingleItemInfo>();
         var _loc2_:Array = ItemManager.itemList;
         for each(_loc3_ in _loc2_)
         {
            if(ItemXMLInfo.getCatID(_loc3_.itemID) == ItemXMLInfo.PLANTS_TOOL_CAT)
            {
               _loc1_.push(_loc3_);
            }
         }
         return _loc1_;
      }
      
      private static function getED() : EventDispatcher
      {
         if(_ed == null)
         {
            _ed = new EventDispatcher();
         }
         return _ed;
      }
      
      public static function dispatchEvent(param1:Event) : void
      {
         getED().dispatchEvent(param1);
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         getED().addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         getED().removeEventListener(param1,param2);
      }
   }
}

