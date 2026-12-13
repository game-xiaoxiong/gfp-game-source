package com.gfp.core.cache
{
   import com.gfp.core.Constant;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.info.ItemViewInfo;
   import com.gfp.core.utils.EquipPart;
   import com.gfp.core.utils.Logger;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import org.taomee.utils.Utils;
   
   public class ClassPreviewCache
   {
      
      private static var MAX:int = 300;
      
      private static var _viewList:Array = [];
      
      private static var _dataList:Array = [];
      
      private static var _loader:PreviewSwfLoader = new PreviewSwfLoader();
      
      public function ClassPreviewCache()
      {
         super();
      }
      
      public static function getDefinedData(param1:uint, param2:uint, param3:Function) : void
      {
         var resID:uint = 0;
         var roleID:uint = param1;
         var itemID:uint = param2;
         var event:Function = param3;
         resID = ItemXMLInfo.getResID(itemID);
         var b:Boolean = _viewList.some(function(param1:ItemViewInfo, param2:int, param3:Array):Boolean
         {
            if(param1.roleID == roleID && param1.resID == resID)
            {
               event(param1.info);
               return true;
            }
            return false;
         });
         if(!b)
         {
            addLoad(roleID,resID,event);
         }
      }
      
      private static function createViewInfo(param1:uint, param2:uint) : ItemViewInfo
      {
         var _loc3_:ItemViewInfo = null;
         var _loc6_:Array = null;
         var _loc7_:Class = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc4_:uint = ItemXMLInfo.getEquipPart(param2);
         if(ItemXMLInfo.isTurnBack(param2) || param1 == Constant.ROLE_TYPE_WOLF)
         {
            _loc9_ = RoleXMLInfo.getTurnBackViewLv(param1);
            if(_loc4_ == EquipPart.FASHION_WEAPON)
            {
               _loc10_ = 0;
            }
            else if(_loc4_ == EquipPart.FASHION_CLOTH)
            {
               _loc10_ = 1;
            }
            else if(_loc4_ == EquipPart.FASHION_WING)
            {
               _loc10_ = 2;
            }
         }
         else if(ItemXMLInfo.isFashionEquip(param2))
         {
            _loc9_ = RoleXMLInfo.getFashionViewLv(param1);
            _loc10_ = _loc4_ - 21;
         }
         if(_loc9_ == null)
         {
            return null;
         }
         var _loc5_:Array = String(_loc9_[_loc10_]).split("|");
         var _loc8_:int = int(_loc5_.length);
         if(_loc8_ > 1)
         {
            _loc6_ = new Array();
            _loc11_ = 0;
            while(_loc11_ < _loc8_)
            {
               _loc7_ = Utils.getClassFromLoader("item" + _loc11_.toString(),_loader.loader);
               _loc6_.push({
                  "level":_loc5_[_loc11_],
                  "iclass":_loc7_
               });
               _loc11_++;
            }
         }
         else if(_loc5_.length == 1)
         {
            if(int(_loc5_[0]) != -1)
            {
               _loc6_ = new Array();
               _loc7_ = Utils.getClassFromLoader("item",_loader.loader);
               _loc6_.push({
                  "level":_loc5_[0],
                  "iclass":_loc7_
               });
            }
         }
         if(_loc6_)
         {
            _loc3_ = new ItemViewInfo();
            _loc3_.resID = param2;
            _loc3_.roleID = param1;
            _loc3_.info = _loc6_;
         }
         return _loc3_;
      }
      
      private static function addIconInfo(param1:ItemViewInfo) : void
      {
         _viewList.push(param1);
         if(_viewList.length > MAX)
         {
            param1 = _viewList.shift();
            param1 = null;
         }
      }
      
      private static function addLoad(param1:uint, param2:uint, param3:Function) : void
      {
         var resID:uint = 0;
         var info:PreviewSwfLoaderInfo = null;
         var roleID:uint = param1;
         var itemID:uint = param2;
         var event:Function = param3;
         resID = ItemXMLInfo.getResID(itemID);
         var isHas:Boolean = _dataList.some(function(param1:PreviewSwfLoaderInfo, param2:int, param3:Array):Boolean
         {
            if(param1.resID == resID)
            {
               param1.events.push(event);
               return true;
            }
            return false;
         });
         if(!isHas)
         {
            info = new PreviewSwfLoaderInfo();
            info.events.push(event);
            info.resID = resID;
            info.itemID = itemID;
            info.roleID = roleID;
            _dataList.push(info);
            if(!_loader.isLoading)
            {
               _loader.load(info);
               _loader.addEventListener(Event.COMPLETE,onLoadComplete);
               _loader.addEventListener(IOErrorEvent.IO_ERROR,onIOError);
            }
         }
      }
      
      public static function cancel(param1:uint, param2:Function) : void
      {
         var info:PreviewSwfLoaderInfo = null;
         var itemID:uint = param1;
         var event:Function = param2;
         var resID:uint = ItemXMLInfo.getResID(itemID);
         info = _loader.info;
         if(info.resID == resID)
         {
            info.events.some(function(param1:Function, param2:int, param3:Array):Boolean
            {
               if(param1 == event)
               {
                  info.events.splice(param2,1);
                  return true;
               }
               return false;
            });
            if(info.events.length > 0)
            {
               return;
            }
            _loader.close();
            removeData(resID);
            nextLoad();
         }
      }
      
      private static function nextLoad() : void
      {
         var _loc1_:int = int(_dataList.length);
         if(_loc1_ > 0)
         {
            _loader.load(_dataList[0]);
         }
      }
      
      private static function removeData(param1:uint) : void
      {
         var resID:uint = param1;
         _dataList.some(function(param1:PreviewSwfLoaderInfo, param2:int, param3:Array):Boolean
         {
            if(param1.resID == resID)
            {
               _dataList.splice(param2,1);
               return true;
            }
            return false;
         });
      }
      
      private static function onLoadComplete(param1:Event) : void
      {
         var info:ItemViewInfo = null;
         var e:Event = param1;
         var loadInfo:PreviewSwfLoaderInfo = _loader.info;
         info = createViewInfo(loadInfo.roleID,loadInfo.itemID);
         if(info)
         {
            addIconInfo(info);
            loadInfo.events.forEach(function(param1:Function, param2:int, param3:Array):void
            {
               param1(info.info);
            });
         }
         removeData(loadInfo.resID);
         _loader.close();
         nextLoad();
      }
      
      private static function onIOError(param1:IOErrorEvent) : void
      {
         var _loc2_:PreviewSwfLoaderInfo = _loader.info;
         Logger.error(null,"previewCache load IOErrorEvent:" + "itemID:" + _loc2_.resID);
         removeData(_loc2_.resID);
         _loader.close();
         nextLoad();
      }
   }
}

