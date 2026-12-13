package org.taomee.text.utils
{
   import flash.utils.Dictionary;
   import org.taomee.text.elements.*;
   
   public class ElementLabel
   {
      
      private static var _mapper:Dictionary = new Dictionary();
      
      setup();
      
      public function ElementLabel()
      {
         super();
      }
      
      private static function setup() : void
      {
         _mapper["img"] = ImgElement;
         _mapper["audio"] = AudioElement;
         _mapper["video"] = VideoElement;
         _mapper["embed"] = EmbedElement;
      }
      
      public static function addElement(param1:String, param2:Class) : void
      {
         _mapper[param1] = param2;
      }
      
      public static function removeElement(param1:String) : void
      {
         if(param1 in _mapper)
         {
            delete _mapper[param1];
         }
      }
      
      public static function getElement(param1:String) : Class
      {
         return _mapper[param1];
      }
      
      public static function hasElement(param1:String) : Boolean
      {
         return param1 in _mapper;
      }
   }
}

