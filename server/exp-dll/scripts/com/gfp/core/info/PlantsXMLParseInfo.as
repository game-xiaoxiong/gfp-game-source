package com.gfp.core.info
{
   public class PlantsXMLParseInfo
   {
      
      public var id:uint;
      
      public var resID:uint;
      
      public var seedID:uint;
      
      public var name:String = "";
      
      public var fruitID:uint;
      
      public var userLv:uint;
      
      public var stepList:XMLList;
      
      public var uniquePos:uint;
      
      public var func:String;
      
      public function PlantsXMLParseInfo(param1:XML)
      {
         super();
         this.id = uint(param1.@ID);
         if("@ResID" in param1)
         {
            this.resID = uint(param1.@ResID);
         }
         else
         {
            this.resID = this.id;
         }
         this.seedID = uint(param1.@SeedID);
         this.name = String(param1.@Name);
         this.stepList = param1.elements("Step");
         this.fruitID = uint(XML(this.stepList[2]).@Fruit);
      }
   }
}

