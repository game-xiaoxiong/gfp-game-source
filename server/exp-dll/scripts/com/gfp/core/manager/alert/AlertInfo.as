package com.gfp.core.manager.alert
{
   import flash.display.DisplayObjectContainer;
   
   public class AlertInfo
   {
      
      public var title:String = "";
      
      public var str:String = "";
      
      public var iconURL:String = "";
      
      public var parant:DisplayObjectContainer = null;
      
      public var applyFun:Function = null;
      
      public var cancelFun:Function = null;
      
      public var linkFun:Function = null;
      
      public var disMouse:Boolean = true;
      
      public var isGC:Boolean = true;
      
      public var isBreak:Boolean = false;
      
      public var data:Object;
      
      public var maxInputChar:int;
      
      public var classItem:Class;
      
      public var isNumberInput:Boolean;
      
      public var isNextNotShow:Boolean;
      
      public var enableAjust:Boolean;
      
      public var priority:uint = 1;
      
      private var _type:String = "";
      
      public var forceMaxCount:int;
      
      public function AlertInfo()
      {
         super();
      }
      
      public function set type(param1:String) : void
      {
         if(param1 == AlertType.ITEM_GET_ALARM_FLY)
         {
            this.priority = 0;
         }
         this._type = param1;
      }
      
      public function get type() : String
      {
         return this._type;
      }
   }
}

