package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.ActorInfo;
   import com.gfp.core.info.HeroSoulInfo;
   import com.gfp.core.info.OnLineInfo;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.info.SummonPropInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.net.SocketLoader;
   import com.gfp.core.utils.Logger;
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   import org.taomee.net.SocketEvent;
   
   public class UserInfoManager
   {
      
      private static var _ed:EventDispatcher;
      
      public static var cacheMax:uint = 100;
      
      private static var _cacheList:Array = [];
      
      public function UserInfoManager()
      {
         super();
      }
      
      public static function creatInfo(param1:uint = 0, param2:Boolean = false) : UserInfo
      {
         var _loc3_:UserInfo = null;
         var _loc4_:UserInfo = null;
         var _loc6_:int = 0;
         if(param1 > 0)
         {
            for each(_loc4_ in _cacheList)
            {
               if(_loc4_.userID == param1)
               {
                  _loc3_ = _loc4_;
                  break;
               }
            }
         }
         if(_loc3_ == null)
         {
            if(param1 == MainManager.actorID)
            {
               _loc3_ = new ActorInfo();
            }
            else
            {
               _loc3_ = new UserInfo();
            }
            _cacheList.push(_loc3_);
         }
         if(param1 > 0)
         {
            _loc3_.userID = param1;
         }
         _loc3_.fixedCache = param2;
         var _loc5_:int = int(_cacheList.length);
         if(_loc5_ >= cacheMax)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc4_ = _cacheList[_loc6_];
               if(!_loc4_.fixedCache)
               {
                  _cacheList.splice(_loc6_,1);
                  break;
               }
               _loc6_++;
            }
         }
         return _loc3_;
      }
      
      public static function getSimpleInfo(param1:uint, param2:uint, param3:Function, param4:Boolean = false) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:UserInfo = null;
         var _loc7_:UserInfo = null;
         if(param1 == 0)
         {
            param3(new UserInfo());
            return;
         }
         if(!param4)
         {
            for each(_loc6_ in _cacheList)
            {
               if(_loc6_.userID == param1 && _loc6_.hasSimpleInfo)
               {
                  if(param2 == 0 || param2 == _loc6_.createTime)
                  {
                     param3(_loc6_);
                     return;
                  }
               }
            }
         }
         if(param4)
         {
            for each(_loc6_ in _cacheList)
            {
               if(param1 == MainManager.actorID)
               {
                  if(_loc6_.userID == param1 && param2 == _loc6_.createTime)
                  {
                     _loc7_ = _loc6_;
                     break;
                  }
               }
               else if(_loc6_.userID == param1)
               {
                  _loc7_ = _loc6_;
                  break;
               }
            }
         }
         if(_loc7_ == null)
         {
            _loc7_ = creatInfo();
         }
         var _loc8_:SocketLoader = new SocketLoader(CommandID.GET_SIM_USERINFO);
         _loc8_.addEventListener(SocketLoader.COMPLETE,onGetSimInfo);
         _loc8_.extData = new ExtDataInfo(_loc7_,param3);
         _loc8_.load(param1,param2);
      }
      
      private static function onGetSimInfo(param1:SocketEvent) : void
      {
         var _loc2_:SocketLoader = param1.target as SocketLoader;
         _loc2_.removeEventListener(SocketLoader.COMPLETE,onGetSimInfo);
         var _loc3_:ExtDataInfo = _loc2_.extData as ExtDataInfo;
         _loc2_.destroy();
         UserInfo.setForSimpleInfo(_loc3_.userInfo,param1.data as IDataInput);
         if(_loc3_.event != null)
         {
            _loc3_.event(_loc3_.userInfo);
         }
      }
      
      public static function upDateSimpleInfo(param1:UserInfo, param2:Function = null) : void
      {
         if(param1.userID == 0)
         {
            if(param2 != null)
            {
               param2(new UserInfo());
            }
            return;
         }
         var _loc3_:SocketLoader = new SocketLoader(CommandID.GET_SIM_USERINFO);
         _loc3_.addEventListener(SocketLoader.COMPLETE,onGetSimInfo);
         _loc3_.extData = new ExtDataInfo(param1,param2);
         _loc3_.load(param1.userID,param1.createTime);
         Logger.debug(null,"upDateSimpleInfo " + param1.userID);
      }
      
      public static function upDateMoreInfo(param1:UserInfo, param2:Function = null) : void
      {
         if(param1.userID == 0)
         {
            if(param2 != null)
            {
               param2(new UserInfo());
            }
            return;
         }
         var _loc3_:SocketLoader = new SocketLoader(CommandID.GET_MORE_USERINFO);
         _loc3_.addEventListener(SocketLoader.COMPLETE,onGetMoreInfo);
         _loc3_.extData = new ExtDataInfo(param1,param2);
         _loc3_.load(param1.userID,param1.createTime);
      }
      
      private static function onGetMoreInfo(param1:SocketEvent) : void
      {
         var _loc6_:SummonInfo = null;
         var _loc9_:HeroSoulInfo = null;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc13_:int = 0;
         var _loc2_:SocketLoader = param1.target as SocketLoader;
         _loc2_.removeEventListener(SocketLoader.COMPLETE,onGetMoreInfo);
         var _loc3_:ExtDataInfo = _loc2_.extData as ExtDataInfo;
         _loc2_.destroy();
         var _loc4_:ByteArray = param1.data as ByteArray;
         UserInfo.setForMoreInfo(_loc3_.userInfo,_loc4_);
         _loc4_.readUnsignedInt();
         var _loc5_:int = int(_loc4_.readUnsignedInt());
         var _loc7_:int = int(_loc4_.readUnsignedInt());
         if(_loc7_ > 0)
         {
            _loc11_ = int(_loc4_.readUnsignedInt());
            _loc12_ = _loc4_.readUTFBytes(16);
            _loc13_ = int(_loc4_.readUnsignedInt());
            _loc6_ = new SummonInfo();
            _loc6_.nick = _loc12_;
            _loc6_.lv = _loc13_;
            _loc6_.roleID = _loc7_;
            _loc6_.props = new SummonPropInfo();
            _loc6_.props.readForMapIn(_loc4_);
         }
         var _loc8_:int = int(_loc4_.readUnsignedInt());
         var _loc10_:int = int(_loc4_.readUnsignedInt());
         if(_loc10_ > 0)
         {
            _loc11_ = int(_loc4_.readUnsignedInt());
            _loc13_ = int(_loc4_.readUnsignedInt());
            _loc9_ = new HeroSoulInfo();
            _loc9_.lv = _loc13_;
            _loc9_.roleID = _loc10_;
            _loc9_.readProperty(_loc4_);
            _loc9_.readFineSoul(_loc4_);
         }
         if(_loc3_.userInfo.userID == MainManager.actorInfo.userID && _loc3_.userInfo.createTime == MainManager.actorInfo.createTime)
         {
            MainManager.actorModel.initHP(_loc3_.userInfo.hp);
            MainManager.actorModel.initMP(_loc3_.userInfo.mp);
            UserManager.dispatchEvent(new UserEvent(UserEvent.TITLE_PRE_CHANGE));
         }
         if(_loc3_.event != null)
         {
            if(_loc3_.event.length == 1)
            {
               _loc3_.event(_loc3_.userInfo);
            }
            else if(_loc3_.event.length == 5)
            {
               _loc3_.event(_loc3_.userInfo,_loc5_,_loc6_,_loc8_,_loc9_);
            }
         }
      }
      
      public static function seeOnLine(param1:Array, param2:Function) : void
      {
         var _loc3_:Array = [];
         var _loc4_:int = int(param1.length);
         if(_loc4_ == 0)
         {
            param2(_loc3_);
            return;
         }
         var _loc5_:ByteArray = new ByteArray();
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_.writeUnsignedInt(param1[_loc6_]);
            _loc6_++;
         }
         var _loc7_:SocketLoader = new SocketLoader(CommandID.SEE_ONLINE);
         _loc7_.addEventListener(SocketLoader.COMPLETE,onSeeOnline);
         _loc7_.extData = param2;
         _loc7_.load(_loc4_,_loc5_);
      }
      
      private static function onSeeOnline(param1:SocketEvent) : void
      {
         var _loc8_:OnLineInfo = null;
         var _loc2_:SocketLoader = param1.target as SocketLoader;
         _loc2_.removeEventListener(SocketLoader.COMPLETE,onSeeOnline);
         var _loc3_:Function = _loc2_.extData as Function;
         _loc2_.destroy();
         var _loc4_:Array = [];
         var _loc5_:ByteArray = param1.data as ByteArray;
         var _loc6_:uint = _loc5_.readUnsignedInt();
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc8_ = new OnLineInfo(_loc5_);
            _loc4_.push(_loc8_);
            HomeSummonManager.instance.addHomeLvl(_loc8_.userID,_loc8_.roleTime,_loc8_.homeLvl);
            _loc7_++;
         }
         if(_loc3_ != null)
         {
            _loc3_(_loc4_);
         }
      }
      
      public static function get ed() : EventDispatcher
      {
         if(!_ed)
         {
            _ed = new EventDispatcher();
         }
         return _ed;
      }
   }
}

import com.gfp.core.info.UserInfo;

class ExtDataInfo
{
   
   public var userInfo:UserInfo;
   
   public var event:Function;
   
   public function ExtDataInfo(param1:UserInfo, param2:Function = null)
   {
      super();
      this.userInfo = param1;
      this.event = param2;
   }
}
