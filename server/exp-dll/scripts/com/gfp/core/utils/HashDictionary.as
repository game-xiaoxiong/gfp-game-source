package com.gfp.core.utils
{
   import flash.utils.Dictionary;
   
   public class HashDictionary
   {
      
      private var _dic:Dictionary;
      
      private var _keyArr:Array;
      
      private var _length:int;
      
      private var _maxSize:int;
      
      private var _isTrace:Boolean = false;
      
      public function HashDictionary(param1:int)
      {
         super();
         this._dic = new Dictionary();
         this._keyArr = new Array();
         this._maxSize = param1;
      }
      
      public function get maxSize() : int
      {
         return this._maxSize;
      }
      
      public function get length() : int
      {
         return this._length;
      }
      
      public function add(param1:Object, param2:Object) : void
      {
         if(this._dic.hasOwnProperty(param1))
         {
            this._dic[param1] = param2;
         }
         else
         {
            if(this.length >= this.maxSize)
            {
               this.shift();
               this.traceMsg("hashdic->addShift  lenght=" + this.length);
            }
            if(this.length < this.maxSize)
            {
               this._dic[param1] = param2;
               this._keyArr.push(param1);
               ++this._length;
               this.traceMsg("hashdic->add  lenght=" + this.length);
            }
         }
      }
      
      public function getValue(param1:Object) : Object
      {
         var _loc2_:Object = null;
         if(this._dic.hasOwnProperty(param1))
         {
            this.traceMsg("hashdic->getValue  key=" + param1);
            _loc2_ = this._dic[param1];
         }
         return _loc2_;
      }
      
      public function remove(param1:Object) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         if(this._dic.hasOwnProperty(param1))
         {
            _loc2_ = this._dic[param1];
            _loc3_ = this._keyArr.indexOf(param1);
            if(_loc3_ != -1)
            {
               this._keyArr.splice(_loc3_,1);
               --this._length;
            }
            delete this._dic[param1];
         }
         return _loc2_;
      }
      
      public function shift() : Object
      {
         var _loc1_:Object = null;
         if(this.length <= 0)
         {
            return null;
         }
         var _loc2_:Object = this._keyArr[0];
         if(_loc2_)
         {
            _loc1_ = this.remove(_loc2_);
         }
         return _loc1_;
      }
      
      public function traceMsg(param1:String) : void
      {
         if(this._isTrace)
         {
         }
      }
   }
}

