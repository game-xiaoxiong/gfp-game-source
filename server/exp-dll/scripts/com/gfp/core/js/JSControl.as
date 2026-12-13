package com.gfp.core.js
{
   import com.gfp.core.utils.Logger;
   import flash.external.ExternalInterface;
   
   public class JSControl
   {
      
      private static var instance:JSControl;
      
      private var jsList:Array = [];
      
      public function JSControl(param1:privateClass)
      {
         super();
      }
      
      public static function getInstance() : JSControl
      {
         if(instance == null)
         {
            instance = new JSControl(new privateClass());
         }
         return instance;
      }
      
      public function registerJS(param1:JsItem) : void
      {
         if(ExternalInterface.available)
         {
            ExternalInterface.addCallback(param1.name,param1.fun);
            this.jsList.push(param1);
         }
      }
      
      public function callJS(param1:String, param2:uint, param3:String, param4:String) : void
      {
         if(ExternalInterface.available)
         {
            ExternalInterface.call(param1,param2,param3,param4);
         }
      }
      
      public function removeJS(param1:JsItem) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this.jsList.length)
         {
            if(this.jsList[_loc2_] == param1)
            {
               this.jsList.splice(_loc2_,1);
            }
            _loc2_++;
         }
      }
      
      public function toString() : void
      {
         var _loc1_:uint = 0;
         while(_loc1_ < this.jsList.length)
         {
            Logger.debug(this,"js名:" + (this.jsList[_loc1_] as JsItem).name + "js方法:" + (this.jsList[_loc1_] as JsItem).fun);
            _loc1_++;
         }
      }
   }
}

class privateClass
{
   
   public function privateClass()
   {
      super();
   }
}
