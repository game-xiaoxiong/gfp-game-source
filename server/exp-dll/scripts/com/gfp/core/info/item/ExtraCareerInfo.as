package com.gfp.core.info.item
{
   public class ExtraCareerInfo
   {
      
      public var id:uint;
      
      public var subCareerType:uint;
      
      public var productList:Array;
      
      public var productRatio:Vector.<SingleItemInfo>;
      
      public var materialList:Array;
      
      public var name:String = "";
      
      public var energy:uint;
      
      public var needLv:int;
      
      public var addExp:int;
      
      public var outId:int;
      
      public var useLv:int;
      
      public var data:Object;
      
      public var levelLimit:int;
      
      public function ExtraCareerInfo()
      {
         super();
      }
   }
}

