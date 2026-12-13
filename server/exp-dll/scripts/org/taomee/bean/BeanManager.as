package org.taomee.bean
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class BeanManager
   {
      
      private static var _dataList:Array;
      
      private static var _beanMap:Dictionary;
      
      private static var _current:int;
      
      private static var _total:int;
      
      private static var _ed:EventDispatcher;
      
      private static const ID_NODE:String = "id";
      
      private static const CLASS_NODE:String = "class";
      
      public function BeanManager()
      {
         super();
      }
      
      public static function config(param1:XML) : void
      {
         var _loc3_:BeanNodeInfo = null;
         var _loc4_:XML = null;
         _dataList = [];
         var _loc2_:XMLList = param1.elements();
         for each(_loc4_ in _loc2_)
         {
            _loc3_ = new BeanNodeInfo();
            _loc3_.id = _loc4_.attribute(ID_NODE).toString();
            _loc3_.className = _loc4_.attribute(CLASS_NODE).toString();
            _dataList.push(_loc3_);
         }
         _total = _dataList.length;
      }
      
      public static function start() : void
      {
         _beanMap = new Dictionary(true);
         dispatchEvent(new BeanEvent(BeanEvent.OPEN,_current,_total));
         initClasses();
      }
      
      public static function getBeanInstance(param1:String) : *
      {
         return _beanMap[param1];
      }
      
      internal static function initClasses() : void
      {
         var _loc1_:BeanNodeInfo = null;
         var _loc2_:Class = null;
         var _loc3_:* = undefined;
         if(_dataList.length > 0)
         {
            _loc1_ = _dataList.shift();
            _loc2_ = getDefinitionByName(_loc1_.className) as Class;
            _loc3_ = new _loc2_();
            _beanMap[_loc1_.id] = _loc3_;
            trace(_loc3_,"实例化完成");
            dispatchEvent(new BeanEvent(BeanEvent.PROGRESS,_current,_total));
            ++_current;
            _loc3_.start();
         }
         else
         {
            dispatchEvent(new BeanEvent(BeanEvent.COMPLETE,_current,_total));
         }
      }
      
      private static function getED() : EventDispatcher
      {
         if(_ed == null)
         {
            _ed = new EventDispatcher();
         }
         return _ed;
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         getED().addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         getED().removeEventListener(param1,param2);
      }
      
      public static function dispatchEvent(param1:Event) : void
      {
         if(hasEventListener(param1.type))
         {
            getED().dispatchEvent(param1);
         }
      }
      
      public static function hasEventListener(param1:String) : Boolean
      {
         return getED().hasEventListener(param1);
      }
      
      public static function willTrigger(param1:String) : Boolean
      {
         return getED().willTrigger(param1);
      }
   }
}

