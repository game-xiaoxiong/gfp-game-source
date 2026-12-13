package org.taomee.text.utils
{
   import flash.display.DisplayObject;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   
   public class EmbedMap
   {
      
      private var _map:Dictionary = new Dictionary(true);
      
      public function EmbedMap()
      {
         super();
      }
      
      public function addEmbed(param1:String, param2:Object) : void
      {
         var _loc3_:Class = null;
         if(param2 is DisplayObject)
         {
            _loc3_ = getDefinitionByName(getQualifiedClassName(DisplayObject(param2))) as Class;
            if(_loc3_)
            {
               this._map[param1] = _loc3_;
            }
         }
         else if(param2 is Class)
         {
            this._map[param1] = param2;
         }
      }
      
      public function removeEmbed(param1:String) : void
      {
         if(param1 in this._map)
         {
            delete this._map[param1];
         }
      }
      
      public function getEmbed(param1:String) : Class
      {
         return this._map[param1];
      }
      
      public function hasEmbed(param1:String) : Boolean
      {
         return param1 in this._map;
      }
      
      public function clear() : void
      {
         this._map = new Dictionary(true);
      }
   }
}

