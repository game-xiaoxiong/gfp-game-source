package org.taomee.core
{
   public class DragSource
   {
      
      private var _dataHolder:Object = {};
      
      private var _formatHandlers:Object = {};
      
      private var _formats:Array = [];
      
      public function DragSource()
      {
         super();
      }
      
      public function get formats() : Array
      {
         return this._formats;
      }
      
      public function addData(param1:*, param2:String) : void
      {
         this._formats.push(param2);
         this._dataHolder[param2] = param1;
      }
      
      public function addHandler(param1:Function, param2:String) : void
      {
         this._formats.push(param2);
         this._formatHandlers[param2] = param1;
      }
      
      public function dataForFormat(param1:String) : *
      {
         var _loc2_:Object = this._dataHolder[param1];
         if(_loc2_)
         {
            return _loc2_;
         }
         if(this._formatHandlers[param1])
         {
            return this._formatHandlers[param1]();
         }
         return null;
      }
      
      public function hasFormat(param1:String) : Boolean
      {
         var format:String = param1;
         var b:Boolean = this._formats.some(function(param1:String, param2:int, param3:Array):Boolean
         {
            if(param1 == format)
            {
               return true;
            }
            return false;
         });
         return b;
      }
   }
}

