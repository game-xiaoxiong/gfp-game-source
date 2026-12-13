package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.Constant;
   import com.gfp.core.events.ChatEvent;
   import com.gfp.core.events.GfpEvent;
   import com.gfp.core.info.ChatInfo;
   import com.gfp.core.info.CustomMessageInfo;
   import com.gfp.core.info.FightTeamBeInviteInfo;
   import com.gfp.core.info.FriendInviteInfo;
   import com.gfp.core.info.InformInfo;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import org.taomee.ds.HashMap;
   
   public class MessageManager
   {
      
      private static var _ed:EventDispatcher;
      
      public static const SYS_TYPE:uint = 1;
      
      public static const VIP_NOTICE_TYPE:uint = 4;
      
      public static const SYS_FRIEND_INVITE:uint = 5;
      
      public static const SYS_PK_INVITE:uint = 6;
      
      public static const BECAME_YEAR_VIP_TYPE:uint = 7;
      
      public static const GF_CARD_NOTICE_TYPE:uint = 8;
      
      public static const FIGHT_TEAM_INVITE:uint = 9;
      
      public static const FIGHT_APPLY_NOTICE:uint = 10;
      
      public static const MASTER_REC_RELATION_REQUEST:uint = 11;
      
      public static const MASTER_REC_RELATION_RESPONSE:uint = 12;
      
      public static const CUSTOM_MEEAGE_INFO:uint = 13;
      
      public static const GUARANTEE_TRADE_APPLY_REQUEST:uint = 14;
      
      public static const APPLY_GLORY_FIGHT:uint = 15;
      
      public static const FIGHT_GROUP_APPLY_REQUEST:uint = 16;
      
      public static const FIGHT_GROUP_WAIT_REQUEST:uint = 17;
      
      public static const FIGHT_GROUP_KING_FIGHT_NOTIFY:uint = 18;
      
      public static const TEAM_FIGHT_WAIT_REQUEST:uint = 19;
      
      public static const STUDENT_REC_RELATION_REQUEST:uint = 20;
      
      public static const STUDENT_REC_RELATION_RESPONSE:uint = 21;
      
      public static const FLY_LANTERNS_FRIEND_RESPONSE:uint = 22;
      
      private static const MAX:int = 300;
      
      private static var _userMap:HashMap = new HashMap();
      
      private static var _unReadList:Array = [];
      
      private static var _chatList:Array = [];
      
      private static var _teamMap:HashMap = new HashMap();
      
      public function MessageManager()
      {
         super();
      }
      
      public static function addChatInfo(param1:ChatInfo) : void
      {
         if(RelationManager.isBlack(param1.senderID))
         {
            return;
         }
         var _loc2_:String = ChatEvent.TALK + param1.talkID.toString();
         if(hasEventListener(_loc2_))
         {
            dispatchEvent(new ChatEvent(_loc2_,param1));
         }
         else
         {
            if(_chatList.indexOf(param1.talkID) == -1)
            {
               _chatList.push(param1.talkID);
            }
            dispatchEvent(new ChatEvent(ChatEvent.CHAT_CHANGE));
         }
         var _loc3_:Array = _userMap.getValue(param1.talkID);
         if(_loc3_ == null)
         {
            _loc3_ = [];
            _userMap.add(param1.talkID,_loc3_);
         }
         _loc3_.push(param1);
         if(_loc3_.length > MAX)
         {
            _loc3_.shift();
         }
      }
      
      public static function addInformInfo(param1:InformInfo) : void
      {
         var _loc2_:Object = null;
         if(param1.type == CommandID.FRIEND_ADD)
         {
            if(RelationManager.friendLength >= RelationManager.F_MAX)
            {
               return;
            }
            for each(_loc2_ in _unReadList)
            {
               if(_loc2_.id == SYS_TYPE)
               {
                  if(_loc2_.data.userID == param1.userID)
                  {
                     return;
                  }
               }
            }
         }
         else
         {
            if(param1.type == CommandID.VIP_NOTICE)
            {
               _unReadList.push({
                  "id":VIP_NOTICE_TYPE,
                  "data":param1
               });
               dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
               return;
            }
            if(param1.type == CommandID.BECAME_YEAR_VIP)
            {
               _unReadList.push({
                  "id":BECAME_YEAR_VIP_TYPE,
                  "data":param1
               });
               dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
               return;
            }
            if(param1.type == CommandID.GF_CARD_NOTICE)
            {
               _unReadList.push({
                  "id":GF_CARD_NOTICE_TYPE,
                  "data":param1
               });
               dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
               return;
            }
            if(param1.type == CommandID.GLORY_FIGHT_APPLY)
            {
               _unReadList.push({
                  "id":APPLY_GLORY_FIGHT,
                  "data":param1
               });
               dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
               return;
            }
            if(param1.type == CommandID.FLY_LANTERNS)
            {
               _unReadList.push({
                  "id":FLY_LANTERNS_FRIEND_RESPONSE,
                  "data":param1
               });
               dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
               return;
            }
         }
         _unReadList.push({
            "id":SYS_TYPE,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function addCustomMessageInfo(param1:CustomMessageInfo) : void
      {
         param1.type = MessageManager.CUSTOM_MEEAGE_INFO;
         _unReadList.push({
            "id":CUSTOM_MEEAGE_INFO,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function addFriendInviteInform(param1:FriendInviteInfo) : void
      {
         if(param1.type == FriendInviteInfo.GUARANTEE_TRADE)
         {
            _unReadList.push({
               "id":GUARANTEE_TRADE_APPLY_REQUEST,
               "data":param1
            });
         }
         else if(param1.type == FriendInviteInfo.PVP)
         {
            _unReadList.push({
               "id":SYS_PK_INVITE,
               "data":param1
            });
         }
         else
         {
            _unReadList.push({
               "id":SYS_FRIEND_INVITE,
               "data":param1
            });
         }
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function addFightTeamInviteInfo(param1:FightTeamBeInviteInfo) : void
      {
         _unReadList.push({
            "id":FIGHT_TEAM_INVITE,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function addFightApplyInfo(param1:InformInfo = null) : void
      {
         _unReadList.push({
            "id":FIGHT_APPLY_NOTICE,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function removeUnUserID(param1:uint) : void
      {
         var userID:uint = param1;
         _unReadList = _unReadList.filter(function(param1:Object, param2:int, param3:Array):Boolean
         {
            if(param1.id == userID)
            {
               return false;
            }
            return true;
         });
      }
      
      public static function getChatInfo(param1:uint) : Array
      {
         return _userMap.getValue(param1);
      }
      
      public static function getChatNum() : uint
      {
         return _chatList.length;
      }
      
      public static function getFirstTalk() : uint
      {
         return _chatList.shift();
      }
      
      public static function getInformInfo() : InformInfo
      {
         var info:InformInfo = null;
         _unReadList.some(function(param1:Object, param2:int, param3:Array):Boolean
         {
            if(param1.id == SYS_TYPE)
            {
               info = param1.data;
               param3.splice(param2,1);
               return true;
            }
            return false;
         });
         return info;
      }
      
      public static function getInformInfoById(param1:int) : InformInfo
      {
         var info:InformInfo = null;
         var id:int = param1;
         _unReadList.some(function(param1:Object, param2:int, param3:Array):Boolean
         {
            if(param1.id == id)
            {
               info = param1.data;
               param3.splice(param2,1);
               return true;
            }
            return false;
         });
         return info;
      }
      
      public static function getInformsByID(param1:int) : Array
      {
         var id:int = param1;
         var arr:Array = _unReadList.filter(function(param1:Object, param2:int, param3:Array):Boolean
         {
            if(param1.id == id)
            {
               return true;
            }
            return false;
         });
         return arr;
      }
      
      public static function getCustomMessageInfo() : CustomMessageInfo
      {
         var info:CustomMessageInfo = null;
         _unReadList.some(function(param1:Object, param2:int, param3:Array):Boolean
         {
            if(param1.id == CUSTOM_MEEAGE_INFO)
            {
               info = param1.data;
               param3.splice(param2,1);
               return true;
            }
            return false;
         });
         return info;
      }
      
      public static function getFriendInviteInformInfo() : FriendInviteInfo
      {
         var info:FriendInviteInfo = null;
         _unReadList.some(function(param1:Object, param2:int, param3:Array):Boolean
         {
            if(param1.id == SYS_FRIEND_INVITE)
            {
               info = param1.data;
               param3.splice(param2,1);
               return true;
            }
            return false;
         });
         return info;
      }
      
      public static function getFightTeamInviteInfO() : FightTeamBeInviteInfo
      {
         var info:FightTeamBeInviteInfo = null;
         _unReadList.some(function(param1:Object, param2:int, param3:Array):Boolean
         {
            if(param1.id == FIGHT_TEAM_INVITE)
            {
               info = param1.data;
               param3.splice(param2,1);
               return true;
            }
            return false;
         });
         return info;
      }
      
      public static function getFriendPKInviteInfo() : FriendInviteInfo
      {
         var info:FriendInviteInfo = null;
         _unReadList.some(function(param1:Object, param2:int, param3:Array):Boolean
         {
            if(param1.id == SYS_PK_INVITE)
            {
               info = param1.data;
               param3.splice(param2,1);
               return true;
            }
            return false;
         });
         return info;
      }
      
      public static function getFristUnReadID() : uint
      {
         if(_unReadList.length > 0)
         {
            return _unReadList[0].id;
         }
         return 0;
      }
      
      public static function unReadLength() : int
      {
         return _unReadList.length;
      }
      
      public static function getTeamChatInfo(param1:uint) : Array
      {
         return _teamMap.getValue(param1);
      }
      
      public static function addMasterRelationRequest(param1:Object) : void
      {
         _unReadList.push({
            "id":MASTER_REC_RELATION_REQUEST,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function addMasterRelationResponse(param1:Object) : void
      {
         _unReadList.push({
            "id":MASTER_REC_RELATION_RESPONSE,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function addStudentRelationRequest(param1:Object) : void
      {
         _unReadList.push({
            "id":STUDENT_REC_RELATION_REQUEST,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function addStudentRelationResponse(param1:Object) : void
      {
         _unReadList.push({
            "id":STUDENT_REC_RELATION_RESPONSE,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function addFightGroupInviteRequest(param1:Object) : void
      {
         _unReadList.push({
            "id":FIGHT_GROUP_APPLY_REQUEST,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function addFIghtGroupWaitRequest(param1:Object) : void
      {
         _unReadList.push({
            "id":FIGHT_GROUP_WAIT_REQUEST,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function addGroupKingFightNotify(param1:Object) : void
      {
         _unReadList.push({
            "id":FIGHT_GROUP_KING_FIGHT_NOTIFY,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function addTeamFightWaitRequest(param1:Object) : void
      {
         _unReadList.push({
            "id":TEAM_FIGHT_WAIT_REQUEST,
            "data":param1
         });
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function popUnReadMessage() : Object
      {
         var _loc1_:Object = _unReadList[0];
         _unReadList.splice(0,1);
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
      
      public static function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
         getED().addEventListener(param1,param2,param3,param4,param5);
      }
      
      public static function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
         getED().removeEventListener(param1,param2,param3);
      }
      
      public static function dispatchEvent(param1:Event) : void
      {
         getED().dispatchEvent(param1);
      }
      
      public static function hasEventListener(param1:String) : Boolean
      {
         return getED().hasEventListener(param1);
      }
      
      public static function willTrigger(param1:String) : Boolean
      {
         return getED().willTrigger(param1);
      }
      
      public static function removeMsgByType(param1:uint) : void
      {
         var _loc3_:Object = null;
         var _loc2_:* = 0;
         while(_loc2_ < _unReadList.length)
         {
            _loc3_ = _unReadList[_loc2_];
            if(_loc3_.id == param1)
            {
               _unReadList.splice(_loc2_,1);
               _loc2_--;
            }
            _loc2_++;
         }
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function removeFightGroupWaitMsg(param1:uint) : void
      {
         var _loc3_:Object = null;
         var _loc2_:* = 0;
         while(_loc2_ < _unReadList.length)
         {
            _loc3_ = _unReadList[_loc2_];
            if(_loc3_.id == FIGHT_GROUP_WAIT_REQUEST && _loc3_.data.type == param1)
            {
               _unReadList.splice(_loc2_,1);
               _loc2_--;
            }
            _loc2_++;
         }
         dispatchEvent(new GfpEvent(GfpEvent.MESSAGE));
      }
      
      public static function showSystemChatMsg(param1:String) : void
      {
         var _loc2_:ChatInfo = new ChatInfo(null);
         _loc2_.type = Constant.CHAT_TYPE_SYSTEM;
         _loc2_.msg = param1;
         dispatchEvent(new ChatEvent(ChatEvent.CHAT_COM,_loc2_));
      }
      
      public static function isAutoReply(param1:uint) : Boolean
      {
         return param1 == FriendInviteInfo.VIP_FIGHT_PVP;
      }
   }
}

