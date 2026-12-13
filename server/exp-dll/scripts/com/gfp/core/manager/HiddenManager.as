package com.gfp.core.manager
{
   import com.gfp.core.action.BaseAction;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.events.HiddenEvent;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.model.HiddenModel;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.utils.HiddenState;
   import com.gfp.core.utils.SpriteType;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.geom.Point;
   import org.taomee.ds.HashMap;
   
   public class HiddenManager
   {
      
      private static var _ed:EventDispatcher;
      
      private static const DISTANCE:uint = 50;
      
      private static var _map:HashMap = new HashMap();
      
      private static var _enabled:Boolean = false;
      
      public function HiddenManager()
      {
         super();
      }
      
      public static function addMoveEventForStandMap() : void
      {
         removeMoveEventForStandMap();
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_ENTER,onActorMoveForStandMap);
      }
      
      public static function removeMoveEventForStandMap() : void
      {
         if(MainManager.actorModel.hasEventListener(MoveEvent.MOVE_ENTER))
         {
            MainManager.actorModel.removeEventListener(MoveEvent.MOVE_ENTER,onActorMoveForStandMap);
         }
      }
      
      public static function creatCmdListener() : void
      {
         addListener();
         _enabled = true;
      }
      
      public static function removeCmdListener() : void
      {
         removeListener();
         _enabled = false;
      }
      
      private static function addListener() : void
      {
         MainManager.actorModel.addEventListener(MoveEvent.MOVE_ENTER,onActorMove);
      }
      
      private static function removeListener() : void
      {
         MainManager.actorModel.removeEventListener(MoveEvent.MOVE_ENTER,onActorMove);
      }
      
      private static function onActorMoveForStandMap(param1:MoveEvent) : void
      {
         var e:MoveEvent = param1;
         _map.eachValue(function(param1:HiddenModel):void
         {
            if(RoleXMLInfo.isKeyboardType(param1.info.roleType))
            {
               if(param1.state == HiddenState.STATE_HIDDEN)
               {
                  if(Point.distance(e.pos,getModelPos(param1)) <= DISTANCE && checkModelDisplay(param1))
                  {
                     param1.showOverHeadSprite();
                  }
                  else
                  {
                     param1.hideOverHeadSprite();
                  }
               }
            }
         });
      }
      
      public static function checkModelDisplay(param1:HiddenModel) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         if(param1.info.roleType == 30053)
         {
            return FireTestManager.instance.show;
         }
         if(TeamFight3v3CityManager.isRoleType(param1.info.roleType))
         {
            if(param1.info.roleType == 30041)
            {
               if(MainManager.actorModel.info.troop == TeamFight3v3CityManager.getInstance().fengTeamId)
               {
                  return false;
               }
            }
            if(param1.info.roleType == 30042)
            {
               if(MainManager.actorModel.info.troop == TeamFight3v3CityManager.getInstance().shuiTeamId)
               {
                  return false;
               }
            }
            if(param1.info.roleType == 30046)
            {
               if(MainManager.actorModel.info.troop == TeamFight3v3CityManager.getInstance().jiTanTeamId)
               {
                  return false;
               }
            }
            if(param1.info.roleType == 30043)
            {
               if(MainManager.actorModel.info.troop == 1)
               {
                  return false;
               }
            }
            if(param1.info.roleType == 30044)
            {
               if(MainManager.actorModel.info.troop == 2)
               {
                  return false;
               }
            }
         }
         return true;
      }
      
      private static function getModelPos(param1:HiddenModel) : Point
      {
         var _loc2_:Point = null;
         return param1.pos;
      }
      
      private static function onActorMove(param1:MoveEvent) : void
      {
         var e:MoveEvent = param1;
         _map.eachValue(function(param1:HiddenModel):void
         {
            var _loc2_:int = 0;
            if(param1.spriteType == SpriteType.Z_HIDDEN_STOP || param1.spriteType == SpriteType.Z_HIDDEN_ANIMAT || param1.spriteType == SpriteType.TREASURE_BOX || param1.spriteType == SpriteType.CARRIER)
            {
               if(param1.state == HiddenState.STATE_HIDDEN || param1.info.roleType == 30053 && FireTestManager.instance.show)
               {
                  _loc2_ = param1.height;
                  if(Point.distance(e.pos,getModelPos(param1)) <= DISTANCE)
                  {
                     if(param1.ableFlag && checkModelDisplay(param1) && param1.info.roleType != 30053)
                     {
                        param1.showOverHeadSprite();
                     }
                  }
                  else
                  {
                     param1.hideOverHeadSprite();
                  }
               }
            }
         });
      }
      
      public static function getOperateOpendList(param1:IActionSprite) : Array
      {
         var opens:Array = null;
         var actorModel:IActionSprite = param1;
         opens = [];
         _map.eachValue(function(param1:HiddenModel):void
         {
            if(param1.spriteType == SpriteType.Z_HIDDEN_STOP || param1.spriteType == SpriteType.Z_HIDDEN_ANIMAT || param1.spriteType == SpriteType.CARRIER)
            {
               if(Point.distance(actorModel.pos,getModelPos(param1)) <= DISTANCE)
               {
                  if((param1.state == HiddenState.STATE_HIDDEN || param1.info.roleType == 30053 && FireTestManager.instance.show) && _enabled)
                  {
                     opens.push(param1);
                  }
               }
            }
         });
         return opens;
      }
      
      public static function getTreasureList(param1:IActionSprite) : Array
      {
         var opens:Array = null;
         var actorModel:IActionSprite = param1;
         opens = [];
         _map.eachValue(function(param1:HiddenModel):void
         {
            if(param1.spriteType == SpriteType.TREASURE_BOX)
            {
               if(Point.distance(actorModel.pos,getModelPos(param1)) <= DISTANCE)
               {
                  if(param1.state == HiddenState.STATE_HIDDEN && _enabled)
                  {
                     opens.push(param1);
                  }
               }
            }
         });
         return opens;
      }
      
      public static function getKeyBoardOpenList() : Array
      {
         var opens:Array = null;
         opens = [];
         _map.eachValue(function(param1:HiddenModel):void
         {
            if(RoleXMLInfo.isKeyboardType(param1.info.roleType))
            {
               if(Point.distance(MainManager.actorModel.pos,getModelPos(param1)) <= DISTANCE)
               {
                  if(param1.state == HiddenState.STATE_HIDDEN)
                  {
                     opens.push(param1);
                  }
               }
            }
         });
         return opens;
      }
      
      public static function executeAction(param1:uint, param2:BaseAction) : void
      {
         var userID:uint = param1;
         var actoin:BaseAction = param2;
         _map.eachValue(function(param1:HiddenModel):void
         {
            if(param1.info.userID == userID)
            {
               param1.execAction(actoin);
            }
         });
      }
      
      public static function executeStateChange(param1:uint, param2:uint) : void
      {
         var userID:uint = param1;
         var state:uint = param2;
         _map.eachValue(function(param1:HiddenModel):void
         {
            if(param1.info.userID == userID)
            {
               if(param1.info.roleType != 30045)
               {
                  param1.state = state;
               }
               if(state == HiddenState.STATE_HIDDEN)
               {
                  dispatchEvent(new HiddenEvent(HiddenEvent.HIDE,state,param1));
               }
               else
               {
                  dispatchEvent(new HiddenEvent(HiddenEvent.OPEN,state,param1));
               }
               dispatchEvent(new HiddenEvent(HiddenEvent.STATE_CHANGE,state,param1));
            }
         });
      }
      
      public static function executeOpenByUserID(param1:uint) : void
      {
         var userID:uint = param1;
         _map.eachValue(function(param1:HiddenModel):void
         {
            if(param1.info.userID == userID)
            {
               executeOpen(param1);
            }
         });
      }
      
      public static function executeOpen(param1:HiddenModel) : void
      {
         param1.execOpen();
      }
      
      public static function add(param1:uint, param2:HiddenModel) : void
      {
         _map.add(param1,param2);
      }
      
      public static function remove(param1:uint) : void
      {
         _map.remove(param1);
      }
      
      public static function clear() : void
      {
         _map.clear();
      }
      
      public static function destroy() : void
      {
         _map.clear();
         removeListener();
      }
      
      public static function checkTreasure(param1:HiddenModel) : Boolean
      {
         return param1.spriteType == SpriteType.TREASURE_BOX;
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
      
      public static function getAllHiddenModule() : Array
      {
         var arr:Array = null;
         arr = new Array();
         _map.eachValue(function(param1:HiddenModel):void
         {
            arr.push(param1);
         });
         return arr;
      }
      
      public static function getModuleById(param1:uint) : HiddenModel
      {
         var _loc2_:HiddenModel = null;
         for each(_loc2_ in getAllHiddenModule())
         {
            if(_loc2_.info.userID == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}

