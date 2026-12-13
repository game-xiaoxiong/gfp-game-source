package com.gfp.core.info.item
{
   public class RongLianInfo
   {
      
      public var id:int;
      
      public var quality:Array;
      
      public var parts:Array;
      
      public var lvs:Array;
      
      public var items:Vector.<SingleItemInfo>;
      
      public function RongLianInfo()
      {
         super();
         this.items = new Vector.<SingleItemInfo>();
      }
      
      public function contains(param1:int, param2:int, param3:int) : Boolean
      {
         if(!this.quality || !this.parts || !this.lvs)
         {
            return false;
         }
         if(this.quality.indexOf(param3) != -1 && this.lvs.indexOf(param2) != -1 && this.parts.indexOf(param1) != -1)
         {
            return true;
         }
         return false;
      }
   }
}

