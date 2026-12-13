package com.gfp.core.info
{
   public class SanGuoCityNodeInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var def:int;
      
      public var isShouDu:Boolean;
      
      public var connectCitys:Vector.<int>;
      
      public var leftDef:int;
      
      public var countryId:int = 3;
      
      public var fightCountry:int = 0;
      
      public function SanGuoCityNodeInfo()
      {
         super();
         this.connectCitys = new Vector.<int>();
      }
   }
}

