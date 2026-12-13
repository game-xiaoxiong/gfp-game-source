package com.gfp.core.manager
{
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.events.CDEvent;
   import com.gfp.core.info.CDInfo;
   import com.gfp.core.utils.SkillType;
   import flash.events.EventDispatcher;
   import org.taomee.ds.HashMap;
   import org.taomee.utils.Tick;
   
   public class CDManager extends EventDispatcher
   {
      
      private static var _skillcd:CDManager;
      
      private static var _itemcd:CDItemManager;
      
      protected var _map:HashMap = new HashMap();
      
      public function CDManager()
      {
         super();
         Tick.instance.addCallback(this.onTick);
      }
      
      public static function get skillCD() : CDManager
      {
         if(_skillcd == null)
         {
            _skillcd = new CDManager();
         }
         return _skillcd;
      }
      
      public static function get itemCD() : CDItemManager
      {
         if(_itemcd == null)
         {
            _itemcd = new CDItemManager();
         }
         return _itemcd;
      }
      
      public function destroy() : void
      {
         Tick.instance.removeCallback(this.onTick);
      }
      
      public function add(param1:CDInfo) : void
      {
         if(this._map.containsKey(param1.id))
         {
            return;
         }
         this._map.add(param1.id,param1);
         dispatchEvent(new CDEvent(CDEvent.START,param1.id,param1.time,param1.cdTime,param1.runTime));
      }
      
      public function remove(param1:uint) : void
      {
         this._map.remove(param1);
      }
      
      public function removeAll() : void
      {
         this._map = new HashMap();
      }
      
      public function getAllCDInfos() : Array
      {
         return this._map.getValues();
      }
      
      public function cdContains(param1:uint) : Boolean
      {
         return this._map.containsKey(param1);
      }
      
      public function runContains() : Boolean
      {
         var b:Boolean = this._map.some(function(param1:uint, param2:CDInfo):Boolean
         {
            if(param2.time < param2.runTime)
            {
               return true;
            }
            return false;
         });
         return b;
      }
      
      public function stopCDBySkillId(param1:int) : void
      {
         var _loc2_:CDInfo = this._map.getValue(param1);
         if(_loc2_)
         {
            this._map.remove(param1);
            dispatchEvent(new CDEvent(CDEvent.CDED,_loc2_.id,_loc2_.time,_loc2_.cdTime,_loc2_.runTime));
            if(this._map.length == 0)
            {
               dispatchEvent(new CDEvent(CDEvent.RUNED,_loc2_.id,_loc2_.time,_loc2_.cdTime,_loc2_.runTime));
            }
         }
      }
      
      public function stopInitiativeCD() : void
      {
         var _loc2_:CDInfo = null;
         var _loc3_:int = 0;
         var _loc1_:Array = this._map.getValues();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = int(_loc2_.id);
            if(SkillXMLInfo.getType(_loc3_) == SkillType.SKILL_TYPE_SELF)
            {
               this._map.remove(_loc3_);
               dispatchEvent(new CDEvent(CDEvent.CDED,_loc2_.id,_loc2_.time,_loc2_.cdTime,_loc2_.runTime));
               if(this._map.length == 0)
               {
                  dispatchEvent(new CDEvent(CDEvent.RUNED,_loc2_.id,_loc2_.time,_loc2_.cdTime,_loc2_.runTime));
               }
            }
         }
      }
      
      private function onTick(param1:int) : void
      {
         var interval:int = param1;
         this._map.eachValue(function(param1:CDInfo):void
         {
            if(param1)
            {
               param1.time += interval;
               if(param1.time >= param1.runTime)
               {
                  dispatchEvent(new CDEvent(CDEvent.RUNED,param1.id,param1.time,param1.cdTime,param1.runTime));
               }
               else
               {
                  dispatchEvent(new CDEvent(CDEvent.RUNING,param1.id,param1.time,param1.cdTime,param1.runTime));
               }
               if(param1.time >= param1.cdTime)
               {
                  _map.remove(param1.id);
                  dispatchEvent(new CDEvent(CDEvent.CDED,param1.id,param1.time,param1.cdTime,param1.runTime));
               }
               else
               {
                  dispatchEvent(new CDEvent(CDEvent.CDING,param1.id,param1.time,param1.cdTime,param1.runTime));
               }
            }
         });
      }
   }
}

