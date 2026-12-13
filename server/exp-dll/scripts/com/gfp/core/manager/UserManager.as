package com.gfp.core.manager
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.behavior.IBehavior;
   import com.gfp.core.buff.IBuff;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.HiddenModel;
   import com.gfp.core.model.PeopleModel;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.utils.Direction;
   import com.gfp.core.utils.StringConstants;
   import com.gfp.core.utils.TroopType;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import org.taomee.ds.HashMap;
   import org.taomee.utils.InvalidateDispatcher;
   
   public class UserManager
   {
      
      private static var _inved:InvalidateDispatcher;
      
      public static var filterActor:Boolean = true;
      
      private static var _map:HashMap = new HashMap();
      
      private static var _ed:EventDispatcher = new EventDispatcher();
      
      public function UserManager()
      {
         super();
      }
      
      public static function destroy() : void
      {
         _map.eachValue(function(param1:UserModel):void
         {
            param1.destroy();
            param1 = null;
         });
         _map.clear();
      }
      
      public static function get length() : int
      {
         return _map.length;
      }
      
      public static function add(param1:uint, param2:UserModel) : UserModel
      {
         return _map.add(param1,param2);
      }
      
      public static function remove(param1:uint) : UserModel
      {
         return _map.remove(param1);
      }
      
      public static function getModel(param1:uint) : UserModel
      {
         if(param1 == MainManager.actorID && filterActor)
         {
            return MainManager.actorModel;
         }
         return _map.getValue(param1);
      }
      
      public static function getModelByUid(param1:uint) : UserModel
      {
         var m:UserModel = null;
         var uid:uint = param1;
         _map.eachValue(function(param1:UserModel):void
         {
            if(param1.info.createTime == uid)
            {
               m = param1;
            }
         });
         return m;
      }
      
      public static function getModelByRoleType(param1:uint) : UserModel
      {
         var m:UserModel = null;
         var typeID:uint = param1;
         _map.eachValue(function(param1:UserModel):void
         {
            if(param1.info.roleType == typeID)
            {
               m = param1;
            }
         });
         return m;
      }
      
      public static function clear() : void
      {
         _map.clear();
      }
      
      public static function getIDs() : Array
      {
         return _map.getKeys();
      }
      
      public static function getModels() : Array
      {
         return _map.getValues();
      }
      
      public static function contains(param1:uint) : Boolean
      {
         return _map.containsKey(param1);
      }
      
      public static function eachModel(param1:Function) : void
      {
         _map.eachValue(param1);
      }
      
      public static function forEach(param1:Function) : void
      {
         _map.forEach(param1);
      }
      
      public static function execAction(param1:uint, param2:BaseAction) : void
      {
         var _loc3_:UserModel = null;
         if(_map.containsKey(param1))
         {
            _loc3_ = _map.getValue(param1);
            if(_loc3_)
            {
               _loc3_.execAction(param2);
            }
         }
      }
      
      public static function endPvpMoveAction(param1:uint) : void
      {
         var _loc2_:UserModel = null;
         if(_map.containsKey(param1))
         {
            _loc2_ = _map.getValue(param1);
            if(_loc2_)
            {
               _loc2_.endPvpMoveAction();
            }
         }
      }
      
      public static function isTeammate(param1:uint) : Boolean
      {
         var _loc2_:UserModel = getModel(param1);
         if(_loc2_)
         {
            if(_loc2_.info.troop == MainManager.actorInfo.troop || _loc2_.info.troop == TroopType.NEUTRAL_PLAYER)
            {
               return true;
            }
         }
         return false;
      }
      
      public static function isVip(param1:uint) : Boolean
      {
         var _loc2_:UserModel = getModel(param1);
         if(Boolean(_loc2_) && Boolean(_loc2_.info))
         {
            return _loc2_.info.isVip;
         }
         return false;
      }
      
      public static function execBehavior(param1:uint, param2:IBehavior, param3:Boolean = false) : void
      {
         var _loc4_:UserModel = null;
         if(param3)
         {
            if(param1 == MainManager.actorID)
            {
               MainManager.actorModel.execBehavior(param2);
               return;
            }
         }
         if(_map.containsKey(param1))
         {
            _loc4_ = _map.getValue(param1);
            if(_loc4_)
            {
               _loc4_.execBehavior(param2);
            }
         }
      }
      
      public static function execBuff(param1:uint, param2:IBuff, param3:Boolean = false) : void
      {
         var _loc4_:UserModel = null;
         if(param3)
         {
            if(param1 == MainManager.actorID)
            {
               MainManager.actorModel.execBuff(param2);
               return;
            }
         }
         if(_map.containsKey(param1))
         {
            _loc4_ = _map.getValue(param1);
            if(_loc4_)
            {
               _loc4_.execBuff(param2);
            }
         }
      }
      
      public static function endBuff(param1:uint, param2:uint) : void
      {
         var _loc3_:UserModel = null;
         if(param1 == MainManager.actorID)
         {
            MainManager.actorModel.endBuff(param2);
            return;
         }
         if(_map.containsKey(param1))
         {
            _loc3_ = _map.getValue(param1);
            if(_loc3_)
            {
               _loc3_.endBuff(param2);
            }
         }
      }
      
      public static function endKeyBuff(param1:uint, param2:uint) : void
      {
         var _loc3_:UserModel = null;
         if(param1 == MainManager.actorID)
         {
            MainManager.actorModel.endKeyBuff(param2);
            return;
         }
         if(_map.containsKey(param1))
         {
            _loc3_ = _map.getValue(param1);
            if(_loc3_)
            {
               _loc3_.endKeyBuff(param2);
            }
         }
      }
      
      public static function execFilters(param1:uint, param2:Array) : void
      {
         var _loc3_:UserModel = null;
         if(param1 == MainManager.actorID)
         {
            MainManager.actorModel.player.filters = param2;
            return;
         }
         if(_map.containsKey(param1))
         {
            _loc3_ = _map.getValue(param1);
            if(_loc3_)
            {
               _loc3_.player.filters = param2;
            }
         }
      }
      
      public static function radiusHit(param1:Number, param2:Number, param3:uint, param4:int = 1) : Boolean
      {
         var model:UserModel;
         var b:Boolean;
         var x:Number = param1;
         var y:Number = param2;
         var troop:uint = param3;
         var radius:int = param4;
         if(!MapManager.isInMap)
         {
            return false;
         }
         model = MainManager.actorModel;
         if(_radiusHitFun(model,x,y,troop,radius))
         {
            return true;
         }
         b = _map.some(function(param1:uint, param2:UserModel):Boolean
         {
            if(param2)
            {
               return _radiusHitFun(param2,x,y,troop,radius);
            }
            return false;
         });
         return b;
      }
      
      private static function _radiusHitFun(param1:UserModel, param2:Number, param3:Number, param4:uint, param5:int = 1) : Boolean
      {
         if(param1.getTroop() == 0)
         {
            return false;
         }
         if(param1.getTroop() == param4)
         {
            return false;
         }
         if(Math.abs(param1.x - param2) < param1.length / 2 + param5 && Math.abs(param1.y - param3) < param1.width / 2 + param5)
         {
            return true;
         }
         return false;
      }
      
      public static function regionHit(param1:Number, param2:Number, param3:uint, param4:int, param5:int, param6:String) : Boolean
      {
         var model:UserModel;
         var b:Boolean;
         var x:Number = param1;
         var y:Number = param2;
         var troop:uint = param3;
         var regionX:int = param4;
         var regionY:int = param5;
         var dir:String = param6;
         if(!MapManager.isInMap)
         {
            return false;
         }
         model = MainManager.actorModel;
         if(_regionHitFun(model,x,y,troop,regionX,regionY,dir))
         {
            return true;
         }
         b = _map.some(function(param1:uint, param2:UserModel):Boolean
         {
            if(param2)
            {
               return _regionHitFun(param2,x,y,troop,regionX,regionY,dir);
            }
            return false;
         });
         return b;
      }
      
      private static function _regionHitFun(param1:UserModel, param2:Number, param3:Number, param4:uint, param5:int, param6:int, param7:String) : Boolean
      {
         if(param1.getTroop() == 0)
         {
            return false;
         }
         if(param1.getTroop() == param4)
         {
            return false;
         }
         var _loc8_:Number = param1.length / 2;
         var _loc9_:Number = param1.width / 2;
         param6 /= 2;
         if(param7 == Direction.RIGHT)
         {
            if(param1.x <= param2 - _loc8_)
            {
               return false;
            }
            if(param1.x - _loc8_ < param2 + param5)
            {
               if(param1.y - _loc9_ < param3 + param6 && param1.y + _loc9_ > param3 - param6)
               {
                  return true;
               }
            }
         }
         else
         {
            if(param1.x >= param2 + _loc8_)
            {
               return false;
            }
            if(param1.x + _loc8_ > param2 - param5)
            {
               if(param1.y - _loc9_ < param3 + param6 && param1.y + _loc9_ > param3 - param6)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public static function isAtkForAuto(param1:Number, param2:Number, param3:uint, param4:int, param5:int, param6:String) : Boolean
      {
         var b:Boolean;
         var x:Number = param1;
         var y:Number = param2;
         var troop:uint = param3;
         var regionX:int = param4;
         var regionY:int = param5;
         var dir:String = param6;
         if(!MapManager.isInMap)
         {
            return false;
         }
         b = _map.some(function(param1:uint, param2:UserModel):Boolean
         {
            if(Boolean(param2) && !(param2 is HiddenModel))
            {
               return _regionHitFun(param2,x,y,troop,regionX,regionY,dir);
            }
            return false;
         });
         return b;
      }
      
      public static function checkViewVisible() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:UserModel = null;
         if(MapManager.mapInfo.mapType == MapType.STAND)
         {
            _loc1_ = getModels();
            _loc2_ = int(_loc1_.length);
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc4_ = _loc1_[_loc3_] as UserModel;
               _loc4_.checkViewVisible();
               _loc3_++;
            }
         }
      }
      
      private static function getED() : EventDispatcher
      {
         return _ed;
      }
      
      private static function getInvED() : InvalidateDispatcher
      {
         if(_inved == null)
         {
            _inved = new InvalidateDispatcher(_ed);
         }
         return _inved;
      }
      
      public static function addUserListener(param1:String, param2:uint, param3:Function) : void
      {
         _ed.addEventListener(param1 + StringConstants.SIGN + param2.toString(),param3);
      }
      
      public static function removeUserListener(param1:String, param2:uint, param3:Function) : void
      {
         _ed.removeEventListener(param1 + StringConstants.SIGN + param2.toString(),param3);
      }
      
      public static function dispatchUser(param1:String, param2:uint, param3:*) : void
      {
         if(_ed.hasEventListener(param1 + StringConstants.SIGN + param2.toString()))
         {
            _ed.dispatchEvent(new UserEvent(param1 + StringConstants.SIGN + param2.toString(),param3));
         }
      }
      
      public static function hasUserListener(param1:String, param2:uint) : Boolean
      {
         return _ed.hasEventListener(param1 + StringConstants.SIGN + param2.toString());
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         _ed.addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         _ed.removeEventListener(param1,param2);
      }
      
      public static function dispatchEvent(param1:Event) : void
      {
         if(_ed.hasEventListener(param1.type))
         {
            _ed.dispatchEvent(param1);
         }
      }
      
      public static function addDispatcher(param1:Event) : void
      {
         if(_ed.hasEventListener(param1.type))
         {
            getInvED().addEvent(param1);
         }
      }
      
      public static function hasEventListener(param1:String) : Boolean
      {
         return _ed.hasEventListener(param1);
      }
      
      public static function checkCurMapHaveUser() : Boolean
      {
         return getCurMapPlayerNum() >= 1;
      }
      
      public static function getCurMapPlayerNum() : int
      {
         var _loc1_:int = 0;
         var _loc3_:UserModel = null;
         var _loc2_:Array = _map.getValues();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ is PeopleModel)
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      public static function setAllPeopleNoAnimat() : void
      {
         var _loc1_:int = 0;
         var _loc3_:UserModel = null;
         var _loc2_:Array = _map.getValues();
         for each(_loc3_ in _loc2_)
         {
            _loc3_.execNoAnimatAction();
         }
      }
   }
}

