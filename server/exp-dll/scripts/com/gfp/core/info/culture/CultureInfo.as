package com.gfp.core.info.culture
{
   public class CultureInfo
   {
      
      public var inputID:int;
      
      public var outputID:int;
      
      public var needValue:int;
      
      public var materialInfos:Vector.<CultureMaterialInfo> = new Vector.<CultureMaterialInfo>();
      
      public var breakInfos:Vector.<CultureBreakInfo> = new Vector.<CultureBreakInfo>();
      
      public var breakAssistInfos:Vector.<CultureBreakAssistInfo> = new Vector.<CultureBreakAssistInfo>();
      
      public function CultureInfo()
      {
         super();
      }
   }
}

