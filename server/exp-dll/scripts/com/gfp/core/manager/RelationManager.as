package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.info.OnLineInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.net.SocketLoader;
   import flash.net.SharedObject;
   import flash.utils.ByteArray;
   import org.taomee.data.HashMapProvider;
   import org.taomee.ds.HashSet;
   import org.taomee.net.SocketEvent;
   
   public class RelationManager
   {
      
      private static var _friendOnLineLength:uint;
      
      private static var _so:SharedObject;
      
      private static var _relSO:SharedObject;
      
      private static var _soFriendTimePokeSet:HashSet;
      
      private static const SO_FRIEND:String = "friend";
      
      private static const SO_BLACK:String = "black";
      
      private static var _friendDataTable:HashMapProvider = new HashMapProvider();
      
      private static var _blackDataTable:HashMapProvider = new HashMapProvider();
      
      private static var _allowAdd:Boolean = true;
      
      private static var _isFriendInfo:Boolean = true;
      
      private static var _isBlackInfo:Boolean = true;
      
      public function RelationManager()
      {
         super();
      }
      
      public static function setup() : void
      {
         if("allowAdd" in getSo().data)
         {
            _allowAdd = getSo().data["allowAdd"];
         }
      }
      
      public static function get F_MAX() : int
      {
         if(MainManager.actorInfo == null)
         {
            return 100 + 100;
         }
         if(MainManager.actorInfo.isVip)
         {
            return 200 + 100;
         }
         return 100 + 100;
      }
      
      private static function getSo() : SharedObject
      {
         if(_so == null)
         {
            _so = SOManager.getUserSO(SOManager.INFO);
         }
         return _so;
      }
      
      public static function get allowAdd() : Boolean
      {
         return _allowAdd;
      }
      
      public static function set allowAdd(param1:Boolean) : void
      {
         _allowAdd = param1;
         getSo().data["allowAdd"] = param1;
         SOManager.flush(getSo());
      }
      
      public static function getFriendInfos(param1:Boolean = true) : Array
      {
         var prior:Boolean = param1;
         var arr:Array = _friendDataTable.getValues();
         if(prior)
         {
            arr.forEach(function(param1:UserInfo, param2:int, param3:Array):void
            {
               param1.priorLevel = 0;
               if(param1.vip)
               {
                  param1.priorLevel += 2;
               }
               if(param1.serverID)
               {
                  param1.priorLevel += 3;
               }
            });
            arr.sortOn("priorLevel",Array.DESCENDING | Array.NUMERIC);
         }
         return arr;
      }
      
      public static function get friendIDs() : Array
      {
         return _friendDataTable.getKeys();
      }
      
      public static function get blackInfos() : Array
      {
         return _blackDataTable.getValues();
      }
      
      public static function get blackIDs() : Array
      {
         return _blackDataTable.getKeys();
      }
      
      public static function get friendLength() : int
      {
         return _friendDataTable.length;
      }
      
      public static function get blackLength() : int
      {
         return _blackDataTable.length;
      }
      
      public static function get friendOnLineLength() : int
      {
         return _friendOnLineLength;
      }
      
      public static function init(param1:Array, param2:Array) : void
      {
         var _loc5_:UserInfo = null;
         _friendDataTable.autoUpdate = false;
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = UserInfoManager.creatInfo(param1[_loc4_],true);
            _friendDataTable.add(_loc5_.userID,_loc5_);
            _loc4_++;
         }
         _friendDataTable.autoUpdate = true;
         _blackDataTable.autoUpdate = false;
         _loc3_ = int(param2.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = UserInfoManager.creatInfo(param2[_loc4_],true);
            _blackDataTable.add(_loc5_.userID,_loc5_);
            _loc4_++;
         }
         _blackDataTable.autoUpdate = true;
         soInit();
      }
      
      private static function soInit() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:UserInfo = null;
         var _loc4_:Boolean = false;
         var _loc5_:Object = null;
      }
      
      private static function initUserClothesData(param1:UserInfo, param2:Object) : void
      {
         var _loc3_:Vector.<Object> = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:SingleEquipInfo = null;
         if(param2.clothes is Array)
         {
            _loc3_ = Vector.<Object>(param2.clothes);
         }
         else if(param2.clothes is Vector.<Object>)
         {
            _loc3_ = param2.clothes;
         }
         if(_loc3_ != null)
         {
            _loc4_ = int(_loc3_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = param2.clothes[_loc5_];
               _loc7_ = new SingleEquipInfo();
               _loc7_.itemID = _loc6_.itemID;
               _loc7_.gotTimeInSecond = _loc6_.gotTimeInSecond;
               _loc7_.endTimeInSecond = _loc6_.endTimeInSecond;
               param1.clothes.push(_loc7_);
               _loc5_++;
            }
         }
      }
      
      public static function isFriend(param1:uint) : Boolean
      {
         return _friendDataTable.containsKey(param1);
      }
      
      public static function isBlack(param1:uint) : Boolean
      {
         return _blackDataTable.containsKey(param1);
      }
      
      public static function getFriendInfo(param1:uint) : UserInfo
      {
         return _friendDataTable.getValue(param1) as UserInfo;
      }
      
      public static function getBlackInfo(param1:uint) : UserInfo
      {
         return _blackDataTable.getValue(param1) as UserInfo;
      }
      
      public static function requestAddFriend(param1:uint) : void
      {
         if(MainManager.actorID == param1)
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.RELATIONMANAGER_CHARACTER_COLLECTION[0]);
            return;
         }
         if(friendLength >= F_MAX)
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.RELATIONMANAGER_CHARACTER_COLLECTION[1]);
            return;
         }
         if(_friendDataTable.containsKey(param1))
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.RELATIONMANAGER_CHARACTER_COLLECTION[2]);
            return;
         }
         SocketConnection.send(CommandID.FRIEND_ADD,param1);
      }
      
      public static function addFriend(param1:UserInfo) : void
      {
         if(MainManager.actorID == param1.userID)
         {
            return;
         }
         if(friendLength >= F_MAX)
         {
            return;
         }
         if(_friendDataTable.containsKey(param1.userID))
         {
            return;
         }
         _blackDataTable.remove(param1.userID);
         param1.fixedCache = true;
         _friendDataTable.add(param1.userID,param1);
         if(ActivityExchangeTimesManager.getTimes(12726) == 2)
         {
            if(ActivityExchangeTimesManager.getTimes(12708) < 5)
            {
               ActivityExchangeCommander.exchange(12708);
            }
         }
      }
      
      public static function removeFriend(param1:uint) : void
      {
         if(!_friendDataTable.containsKey(param1))
         {
            return;
         }
         var _loc2_:SocketLoader = new SocketLoader(CommandID.FRIEND_REMOVE);
         _loc2_.addEventListener(SocketLoader.COMPLETE,onRemoveFriend);
         _loc2_.extData = param1;
         _loc2_.load(param1);
      }
      
      private static function onRemoveFriend(param1:SocketEvent) : void
      {
         var _loc2_:SocketLoader = param1.target as SocketLoader;
         _loc2_.removeEventListener(SocketLoader.COMPLETE,onRemoveFriend);
         var _loc3_:uint = _loc2_.extData as uint;
         _loc2_.destroy();
         _friendDataTable.remove(_loc3_);
      }
      
      public static function addBlack(param1:uint) : void
      {
         if(MainManager.actorID == param1)
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.RELATIONMANAGER_CHARACTER_COLLECTION[3]);
            return;
         }
         if(_blackDataTable.containsKey(param1))
         {
            AlertManager.showSimpleAlarm(CoreLanguageDefine.RELATIONMANAGER_CHARACTER_COLLECTION[4]);
            return;
         }
         var _loc2_:SocketLoader = new SocketLoader(CommandID.BLACK_ADD);
         _loc2_.addEventListener(SocketLoader.COMPLETE,onAddBlack);
         _loc2_.load(param1);
      }
      
      private static function onAddBlack(param1:SocketEvent) : void
      {
         var _loc2_:SocketLoader = param1.target as SocketLoader;
         _loc2_.removeEventListener(SocketLoader.COMPLETE,onAddBlack);
         _loc2_.destroy();
         var _loc3_:ByteArray = param1.data as ByteArray;
         var _loc4_:uint = _loc3_.readUnsignedInt();
         var _loc5_:UserInfo = new UserInfo();
         _loc5_.userID = _loc4_;
         _loc5_.timePoke = 0;
         _friendDataTable.remove(_loc4_);
         _blackDataTable.add(_loc4_,_loc5_);
         upDateInfo(_loc4_);
      }
      
      public static function addBlackInfo(param1:UserInfo) : void
      {
         if(MainManager.actorID == param1.userID)
         {
            return;
         }
         if(_blackDataTable.containsKey(param1.userID))
         {
            return;
         }
         _friendDataTable.remove(param1.userID);
         _blackDataTable.add(param1.userID,param1);
      }
      
      public static function removeBlack(param1:uint) : void
      {
         if(!_blackDataTable.containsKey(param1))
         {
            return;
         }
         var _loc2_:SocketLoader = new SocketLoader(CommandID.BLACK_REMOVE);
         _loc2_.addEventListener(SocketLoader.COMPLETE,onRemoveBlack);
         _loc2_.extData = param1;
         _loc2_.load(param1);
      }
      
      private static function onRemoveBlack(param1:SocketEvent) : void
      {
         var _loc2_:SocketLoader = param1.target as SocketLoader;
         _loc2_.removeEventListener(SocketLoader.COMPLETE,onRemoveBlack);
         var _loc3_:uint = _loc2_.extData as uint;
         _loc2_.destroy();
         _blackDataTable.remove(_loc3_);
      }
      
      public static function answerFriend(param1:uint, param2:Boolean) : void
      {
         SocketConnection.send(CommandID.FRIEND_ANSWER,param1,uint(param2));
      }
      
      public static function setOnLineFriend() : void
      {
         var info:UserInfo = null;
         var arr:Array = _friendDataTable.getKeys();
         var arrLen:int = int(arr.length);
         var k:int = 0;
         while(k < arrLen)
         {
            info = _friendDataTable.getValue(arr[k]) as UserInfo;
            info.serverID = 0;
            k++;
         }
         UserInfoManager.seeOnLine(arr,function(param1:Array):void
         {
            var data:Array = param1;
            _friendOnLineLength = data.length;
            if(_friendOnLineLength == 0)
            {
               _friendDataTable.refresh();
               setFriendInfo();
               return;
            }
            data.forEach(function(param1:OnLineInfo, param2:int, param3:Array):void
            {
               var _loc4_:UserInfo = _friendDataTable.getValue(param1.userID) as UserInfo;
               if(_loc4_)
               {
                  _loc4_.mapID = param1.mapID;
                  _loc4_.serverID = param1.serverID;
                  _loc4_.roleType = param1.roleType;
                  _loc4_.lv = param1.roleLv;
                  _loc4_.createTime = param1.roleTime;
                  _loc4_.vip = param1.vip;
                  if(_loc4_.vip > 0)
                  {
                     _loc4_.isVip = true;
                     _loc4_.vipLevel = _loc4_.vip;
                  }
               }
            });
            _friendDataTable.refresh();
            setFriendInfo();
         });
      }
      
      public static function getOnlineFriendArr() : Array
      {
         var _loc5_:UserInfo = null;
         var _loc1_:Array = new Array();
         var _loc2_:Array = _friendDataTable.getValues();
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = _loc2_[_loc4_] as UserInfo;
            if(_loc5_.serverID != 0)
            {
               _loc1_.push(_loc5_);
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      public static function isFriendOnline(param1:int) : Boolean
      {
         var _loc3_:UserInfo = null;
         var _loc2_:Array = getOnlineFriendArr();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.userID == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function setFriendInfo() : void
      {
         var _fInfos:Array = null;
         var _fKeyLen:int = 0;
         var loopInfo:Function = function(param1:int):void
         {
            var i:int = param1;
            if(i == _fKeyLen)
            {
               clearDeadUser();
               _friendDataTable.refresh();
               _fInfos = null;
               _fKeyLen = NaN;
               if(_relSO)
               {
                  _relSO.data[SO_FRIEND] = _friendDataTable.getValues();
                  SOManager.flush(_relSO);
               }
               return;
            }
            UserInfoManager.upDateSimpleInfo(_fInfos[i],function(param1:UserInfo):void
            {
               ++i;
               loopInfo(i);
            });
         };
         if(!_isFriendInfo)
         {
            return;
         }
         _isFriendInfo = false;
         if(_soFriendTimePokeSet == null)
         {
            _fInfos = _friendDataTable.getValues();
         }
         else
         {
            _fInfos = _soFriendTimePokeSet.toArray();
         }
         _fKeyLen = int(_fInfos.length);
         if(_fKeyLen == 0)
         {
            return;
         }
         loopInfo(0);
      }
      
      private static function clearDeadUser() : void
      {
         var _loc4_:uint = 0;
         var _loc5_:UserInfo = null;
         var _loc1_:Array = _friendDataTable.getKeys();
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:* = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc4_ = uint(_loc1_[_loc3_]);
            _loc5_ = _friendDataTable.getValue(_loc4_);
            if(_loc5_)
            {
               if(_loc5_.userID == 0)
               {
                  _friendDataTable.remove(_loc4_);
                  _loc1_.splice(_loc3_,1);
                  _loc3_--;
               }
            }
            _loc3_++;
         }
      }
      
      public static function setBlackInfo() : void
      {
         var _fInfos:Array = null;
         var _fKeyLen:int = 0;
         var loopInfo:Function = function(param1:int):void
         {
            var i:int = param1;
            if(i == _fKeyLen)
            {
               _blackDataTable.refresh();
               _fInfos = null;
               _fKeyLen = NaN;
               return;
            }
            UserInfoManager.upDateSimpleInfo(_fInfos[i],function(param1:UserInfo):void
            {
               ++i;
               loopInfo(i);
            });
         };
         if(!_isBlackInfo)
         {
            return;
         }
         _isBlackInfo = false;
         _fInfos = _blackDataTable.getValues();
         _fKeyLen = int(_fInfos.length);
         loopInfo(0);
      }
      
      public static function upDateInfo(param1:uint) : void
      {
         var _loc2_:UserInfo = _friendDataTable.getValue(param1) as UserInfo;
         if(_loc2_ == null)
         {
            _loc2_ = _blackDataTable.getValue(param1) as UserInfo;
         }
         if(_loc2_)
         {
            UserInfoManager.upDateSimpleInfo(_loc2_,onUpDateInfo);
         }
      }
      
      private static function onUpDateInfo(param1:UserInfo) : void
      {
         if(_friendDataTable.containsKey(param1.userID))
         {
            _friendDataTable.upDateForKey(param1.userID,param1);
         }
         else if(_blackDataTable.containsKey(param1.userID))
         {
            _blackDataTable.upDateForKey(param1.userID,param1);
         }
      }
      
      public static function addFriendListener(param1:String, param2:Function) : void
      {
         _friendDataTable.addEventListener(param1,param2);
      }
      
      public static function removeFriendListener(param1:String, param2:Function) : void
      {
         _friendDataTable.removeEventListener(param1,param2);
      }
      
      public static function addBlackListener(param1:String, param2:Function) : void
      {
         _blackDataTable.addEventListener(param1,param2);
      }
      
      public static function removeBlackListener(param1:String, param2:Function) : void
      {
         _blackDataTable.removeEventListener(param1,param2);
      }
   }
}

