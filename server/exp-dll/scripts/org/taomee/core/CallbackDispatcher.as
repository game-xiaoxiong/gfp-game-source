package org.taomee.core
{
   import flash.utils.Dictionary;
   
   public class CallbackDispatcher
   {
      
      private var _map:Dictionary = new Dictionary();
      
      public function CallbackDispatcher()
      {
         super();
      }
      
      public function addListener(param1:String, param2:Function) : void
      {
         var _loc3_:Dictionary = this._map[param1];
         if(_loc3_ == null)
         {
            _loc3_ = new Dictionary(true);
         }
         _loc3_[param2] = true;
      }
      
      public function removeListener(param1:String, param2:Function) : void
      {
         var _loc3_:Dictionary = null;
         if(param1 in this._map)
         {
            _loc3_ = this._map[param1];
            delete _loc3_[param2];
         }
      }
      
      public function dispatch(param1:String, ... rest) : void
      {
         var _loc3_:Dictionary = null;
         var _loc4_:* = undefined;
         if(param1 in this._map)
         {
            _loc3_ = this._map[param1];
            for(_loc4_ in _loc3_)
            {
               if(_loc4_ != null)
               {
                  _loc4_.apply(null,rest);
               }
            }
         }
      }
      
      public function hasListener(param1:String) : Boolean
      {
         return param1 in this._map;
      }
   }
}

