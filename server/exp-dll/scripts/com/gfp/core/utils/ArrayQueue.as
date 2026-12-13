package com.gfp.core.utils
{
   public class ArrayQueue
   {
      
      private var _lastJoin:String = "";
      
      private var _arr:Array;
      
      private var _maxLen:uint;
      
      private var _point:uint = 0;
      
      private var _needJoin:Boolean = true;
      
      public function ArrayQueue(param1:uint = 50)
      {
         super();
         this._arr = [];
         this._maxLen = param1;
      }
      
      public function join() : String
      {
         var _loc2_:uint = 0;
         var _loc3_:int = 0;
         var _loc1_:String = "";
         if(this._needJoin)
         {
            _loc2_ = 0;
            _loc3_ = this._arr.length < this._maxLen ? int(this._arr.length) : int(this._maxLen);
            while(_loc2_ < _loc3_)
            {
               _loc1_ += this._arr[_loc2_];
               _loc2_ += 1;
            }
            this._lastJoin = _loc1_;
            this._needJoin = false;
         }
         return this._lastJoin;
      }
      
      public function clear() : void
      {
         this._point = 0;
         this._arr = [];
         this._lastJoin = "";
         this._needJoin = true;
      }
      
      public function get isDataUpdated() : Boolean
      {
         return this._needJoin;
      }
      
      public function push(param1:String) : void
      {
         if(this._arr.length >= this._maxLen)
         {
            this._arr.shift();
         }
         this._arr.push(param1);
         this._needJoin = true;
      }
   }
}

