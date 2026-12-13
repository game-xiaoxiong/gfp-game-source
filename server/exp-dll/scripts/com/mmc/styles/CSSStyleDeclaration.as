package com.mmc.styles
{
   import flash.utils.Dictionary;
   
   public class CSSStyleDeclaration
   {
      
      public static const MAX_COLOR:uint = 4294967295;
      
      private var _length:int;
      
      private var _content:Dictionary;
      
      public function CSSStyleDeclaration()
      {
         super();
         this._length = 0;
         this._content = new Dictionary();
      }
      
      public function get length() : int
      {
         return this._length;
      }
      
      public function getStyle(param1:String) : *
      {
         var _loc2_:* = this._content[param1];
         return _loc2_ === undefined ? null : _loc2_;
      }
      
      public function setStyle(param1:String, param2:*) : void
      {
         if(param1 == "" && param1 == null)
         {
            return;
         }
         if(param2 === undefined)
         {
            return;
         }
         if(!(param1 in this._content))
         {
            ++this._length;
         }
         this._content[param1] = param2;
      }
      
      public function clearStyle(param1:String) : Boolean
      {
         if(param1 in this._content)
         {
            --this._length;
            delete this._content[param1];
            return true;
         }
         return false;
      }
      
      public function clearAll() : void
      {
         this._length = 0;
         this._content = new Dictionary();
      }
      
      public function hasStyle(param1:String) : Boolean
      {
         return param1 in this._content;
      }
      
      public function get styleNames() : Array
      {
         var _loc2_:String = null;
         var _loc1_:Array = [];
         for(_loc2_ in this._content)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function forEach(param1:Function) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in this._content)
         {
            param1(_loc2_,this._content[_loc2_]);
         }
      }
      
      public function eachName(param1:Function) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in this._content)
         {
            param1(_loc2_);
         }
      }
      
      public function eachValue(param1:Function) : void
      {
         var _loc2_:* = undefined;
         for each(_loc2_ in this._content)
         {
            param1(_loc2_);
         }
      }
      
      public function clone() : CSSStyleDeclaration
      {
         var _loc2_:String = null;
         var _loc1_:CSSStyleDeclaration = new CSSStyleDeclaration();
         for(_loc2_ in this._content)
         {
            _loc1_.setStyle(_loc2_,this._content[_loc2_]);
         }
         return _loc1_;
      }
   }
}

