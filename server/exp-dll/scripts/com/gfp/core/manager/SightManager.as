package com.gfp.core.manager
{
   import com.gfp.core.events.FightEvent;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.sensemodels.SightModel;
   import com.gfp.core.utils.SpriteType;
   import flash.system.ApplicationDomain;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import org.taomee.ds.HashSet;
   import org.taomee.utils.DisplayUtil;
   
   public class SightManager
   {
      
      private static var tempTime:uint;
      
      private static var _set:HashSet = new HashSet();
      
      public function SightManager()
      {
         super();
      }
      
      public static function get length() : int
      {
         return _set.length;
      }
      
      public static function add(param1:SightModel) : void
      {
         _set.add(param1);
      }
      
      public static function remove(param1:SightModel) : Boolean
      {
         return _set.remove(param1);
      }
      
      public static function clear() : void
      {
         _set.clear();
      }
      
      public static function destroy() : void
      {
         _set.forEach(function(param1:SightModel):void
         {
            DisplayUtil.removeForParent(param1);
            param1.destroy();
            param1 = null;
         });
         _set.clear();
      }
      
      public static function getSightModelList() : Array
      {
         return _set.toArray();
      }
      
      public static function getSightModel(param1:uint) : SightModel
      {
         var sight:SightModel = null;
         var id:uint = param1;
         _set.some(function(param1:SightModel):Boolean
         {
            if(param1.info.id == id)
            {
               sight = param1;
               return true;
            }
            return false;
         });
         return sight;
      }
      
      public static function getSightModelByName(param1:String) : SightModel
      {
         var sight:SightModel = null;
         var name:String = param1;
         _set.some(function(param1:SightModel):Boolean
         {
            if(param1.info.name == name)
            {
               sight = param1;
               return true;
            }
            return false;
         });
         return sight;
      }
      
      public static function contains(param1:SightModel) : Boolean
      {
         return _set.contains(param1);
      }
      
      public static function show(param1:int) : void
      {
         var type:int = param1;
         if(MapManager.currentMap.info.id == 1102701 || MapManager.currentMap.info.id == 1102702)
         {
            try
            {
               if(ApplicationDomain.currentDomain.getDefinition("com.gfp.app.manager.MengJinManager").instance.currentFightLayer == 100)
               {
                  clearTimeout(tempTime);
                  tempTime = setTimeout(check,4000);
                  return;
               }
            }
            catch(error:Error)
            {
            }
         }
         _set.forEach(function(param1:SightModel):void
         {
            if(param1.spriteType == type)
            {
               param1.show();
               if(type == SpriteType.TELEPORTER)
               {
                  UserManager.addDispatcher(new FightEvent(FightEvent.STAGETELEPORT_SHOW,param1));
               }
            }
         });
      }
      
      private static function check() : void
      {
         try
         {
            if(ApplicationDomain.currentDomain.getDefinition("com.gfp.app.fight.FightOgreManager").ogreNum <= 0)
            {
               AlertManager.showSimpleAlarm("恭喜小侠士，你已通关经验梦境！");
            }
         }
         catch(error:Error)
         {
         }
      }
      
      public static function hide(param1:int) : void
      {
         var type:int = param1;
         _set.forEach(function(param1:SightModel):void
         {
            if(param1.spriteType == type)
            {
               param1.hide();
            }
         });
      }
      
      public static function refreshTaskSign() : void
      {
         _set.forEach(function(param1:SightModel):void
         {
            param1.refreshTaskSign();
         });
      }
      
      public static function refreshActorOver() : void
      {
         _set.forEach(function(param1:SightModel):void
         {
            param1.refreshActorOver();
         });
      }
      
      public static function hideModelById(param1:uint) : void
      {
         var _loc2_:SightModel = getSightModel(param1);
         if(_loc2_)
         {
            _loc2_.hide();
         }
      }
      
      public static function showModelById(param1:uint) : void
      {
         var _loc2_:SightModel = getSightModel(param1);
         if(_loc2_)
         {
            _loc2_.show();
         }
      }
      
      public static function checkViewVisible() : void
      {
         _set.forEach(function(param1:SightModel):void
         {
            param1.checkViewVisible();
         });
      }
      
      public static function setAllModelNoAnimat() : void
      {
         _set.forEach(function(param1:SightModel):void
         {
            param1.stopAnimation();
         });
      }
      
      public static function get set() : HashSet
      {
         return _set;
      }
   }
}

