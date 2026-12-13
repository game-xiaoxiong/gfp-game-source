package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.config.xml.GloryXMLInfo;
   import com.gfp.core.events.GloryEvent;
   import com.gfp.core.honor.HonorXMLInfo;
   import com.gfp.core.info.GloryInfo;
   import com.gfp.core.info.HonorInfo;
   import com.gfp.core.info.TitleInfo;
   import com.gfp.core.info.TitleXmlInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.net.SocketConnection;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import org.taomee.ds.HashMap;
   import org.taomee.net.SocketEvent;
   
   public class GloryManager
   {
      
      public static var _otherZong:uint;
      
      public static var point:uint;
      
      public static var _userId:uint;
      
      public static var _creatTime:uint;
      
      private static var _newChengJiuPoint:int;
      
      private static var _ed:EventDispatcher;
      
      private static var _honorMap:HashMap = new HashMap();
      
      private static var _otherHonorMap:HashMap = new HashMap();
      
      private static var _titleMap:HashMap = new HashMap();
      
      private static var _lastHonorMap:HashMap = new HashMap();
      
      public function GloryManager()
      {
         super();
      }
      
      public static function addHonor(param1:HonorInfo) : void
      {
         var _loc2_:GloryInfo = GloryXMLInfo.getHonorInfo(param1.id);
         if(_loc2_)
         {
            _loc2_.hasGet = param1.hasGet;
            point += _loc2_.point;
            _loc2_.creatTime = param1.creatTime;
            _honorMap.add(_loc2_.id,_loc2_);
         }
      }
      
      public static function resetInfo() : void
      {
         var _loc2_:GloryInfo = null;
         var _loc1_:Array = GloryXMLInfo.getAllHonor();
         for each(_loc2_ in _loc1_)
         {
            _loc2_.creatTime = 0;
         }
      }
      
      public static function getHonorListByType(param1:int) : Array
      {
         var _loc4_:GloryInfo = null;
         var _loc2_:Array = getHonorList();
         var _loc3_:Array = [];
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_.type == param1)
            {
               _loc3_.push(_loc4_);
            }
         }
         return _loc3_;
      }
      
      public static function getHonorList() : Array
      {
         return _honorMap.getValues().sort(function(param1:GloryInfo, param2:GloryInfo):int
         {
            if(param1.id < param2.id)
            {
               return -1;
            }
            if(param1.id > param2.id)
            {
               return 1;
            }
            return 0;
         });
      }
      
      public static function setOtherZong(param1:uint) : void
      {
         _otherZong = param1;
         _ed.dispatchEvent(new GloryEvent(GloryEvent.OTHER_HONOR_GOT));
      }
      
      public static function getHonorSortList(param1:uint, param2:int = 0) : Array
      {
         var type:uint = param1;
         var badgeId:int = param2;
         var all:Array = getHonorList();
         return all.filter(function(param1:GloryInfo, param2:uint, param3:Array):Boolean
         {
            if(param1.type == type || type == 0)
            {
               if(badgeId != 0)
               {
                  if(badgeId == param1.badgeID)
                  {
                     return true;
                  }
                  return false;
               }
               return true;
            }
            return false;
         });
      }
      
      public static function getHonorInfo(param1:uint) : GloryInfo
      {
         return _honorMap.getValue(param1);
      }
      
      public static function getHonorPoint() : uint
      {
         var _loc1_:uint = 0;
         var _loc3_:GloryInfo = null;
         var _loc2_:Array = getHonorList();
         for each(_loc3_ in _loc2_)
         {
            _loc1_ += _loc3_.point;
         }
         return _loc1_;
      }
      
      public static function getLastHonorList() : Array
      {
         return _lastHonorMap.getValues();
      }
      
      public static function addLastHonor(param1:HonorInfo) : void
      {
         var _loc2_:GloryInfo = GloryXMLInfo.getHonorInfo(param1.id);
         if(_loc2_)
         {
            _loc2_.creatTime = param1.creatTime;
            _lastHonorMap.add(_loc2_.id,_loc2_);
         }
      }
      
      public static function removeLastHonor(param1:uint) : void
      {
         if(!_lastHonorMap.getValue(param1))
         {
         }
      }
      
      public static function addPlayerHonor(param1:HonorInfo) : void
      {
         var _loc2_:GloryInfo = GloryXMLInfo.getHonorInfo(param1.id);
         if(_loc2_)
         {
            _loc2_.creatTime = param1.creatTime;
            _otherHonorMap.add(_loc2_.id,_loc2_);
         }
      }
      
      public static function getPlayerHonorList() : Array
      {
         return _otherHonorMap.getValues().sort(function(param1:GloryInfo, param2:GloryInfo):int
         {
            if(param1.id < param2.id)
            {
               return -1;
            }
            if(param1.id > param2.id)
            {
               return 1;
            }
            return 0;
         });
      }
      
      public static function getPlayerHonorSortList(param1:uint) : Array
      {
         var type:uint = param1;
         var all:Array = getPlayerHonorList();
         return all.filter(function(param1:GloryInfo, param2:uint, param3:Array):Boolean
         {
            if(param1.type == type)
            {
               return true;
            }
            return false;
         });
      }
      
      public static function getPlayerHonorPoint() : uint
      {
         var _loc1_:uint = 0;
         var _loc3_:GloryInfo = null;
         var _loc2_:Array = getPlayerHonorList();
         for each(_loc3_ in _loc2_)
         {
            _loc1_ += _loc3_.point;
         }
         return _loc1_;
      }
      
      public static function clearPlayerHonorMap() : void
      {
         _otherHonorMap.clear();
      }
      
      public static function addTitle(param1:TitleInfo) : void
      {
         var _loc2_:TitleXmlInfo = GloryXMLInfo.getTitleDetail(param1.id);
         if(_loc2_)
         {
            _loc2_.creatTime = param1.creatTime;
            _titleMap.add(param1.id,_loc2_);
         }
      }
      
      public static function getTitleList() : Array
      {
         var result:Array = _titleMap.getValues();
         var wsInfo:TitleXmlInfo = getWushiTitle();
         if(wsInfo.name != "")
         {
            result.push(wsInfo);
         }
         return result.sort(function(param1:TitleXmlInfo, param2:TitleXmlInfo):int
         {
            if(param1.id < param2.id)
            {
               return -1;
            }
            if(param1.id > param2.id)
            {
               return 1;
            }
            return 0;
         });
      }
      
      private static function getWushiTitle() : TitleXmlInfo
      {
         var _loc1_:UserInfo = MainManager.actorModel.info;
         var _loc2_:TitleXmlInfo = new TitleXmlInfo();
         _loc2_.id = 0;
         _loc2_.type = 2;
         _loc2_.name = HonorXMLInfo.getTitle(_loc1_.honor,_loc1_.lv);
         _loc2_.desc = GloryXMLInfo.getTitleDetail(0).desc;
         return _loc2_;
      }
      
      public static function getTitleTypeList(param1:int) : Array
      {
         var type:int = param1;
         var list:Array = getTitleList();
         return list.filter(function(param1:TitleXmlInfo, param2:uint, param3:Array):Boolean
         {
            if(param1.type == type)
            {
               return true;
            }
            return false;
         });
      }
      
      public static function clear() : void
      {
         _honorMap.clear();
         _titleMap.clear();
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
      
      public static function getNewChengJiuPoint() : void
      {
         SocketConnection.send(CommandID.HONOR_LIST,MainManager.actorInfo.userID,MainManager.actorInfo.createTime);
         SocketConnection.addCmdListener(CommandID.HONOR_PERCENT,onGetHonorPercentList);
      }
      
      private static function onGetHonorPercentList(param1:SocketEvent) : void
      {
         SocketConnection.removeCmdListener(CommandID.HONOR_PERCENT,onGetHonorPercentList);
         var _loc2_:ByteArray = param1.data as ByteArray;
         _loc2_.position = 0;
         var _loc3_:uint = _loc2_.readUnsignedInt();
         _newChengJiuPoint = _loc3_;
         _ed.dispatchEvent(new GloryEvent(GloryEvent.HONOR_ZONG_GOT));
      }
      
      public static function get newChengJiuPoint() : int
      {
         return _newChengJiuPoint;
      }
   }
}

