package com.gfp.core.utils
{
   import flash.system.ApplicationDomain;
   import flash.utils.getQualifiedClassName;
   
   public class DomainUtil
   {
      
      public function DomainUtil()
      {
         super();
      }
      
      public static function getVector(param1:Class, param2:ApplicationDomain = null) : *
      {
         var _loc3_:String = getQualifiedClassName(param1);
         var _loc4_:String = "Vector.<" + _loc3_ + ">";
         param2 ||= ApplicationDomain.currentDomain;
         if(param2.hasDefinition(_loc4_))
         {
            return param2.getDefinition(_loc4_);
         }
         return null;
      }
   }
}

