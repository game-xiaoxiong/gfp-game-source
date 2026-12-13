package com.gfp.core.info.master
{
   import flash.utils.IDataInput;
   
   public class MasterRelationResponse
   {
      
      public var apprenticeInfo:ApprenticeInfo;
      
      public var masterRelationState:uint;
      
      public function MasterRelationResponse(param1:IDataInput)
      {
         super();
         this.masterRelationState = param1.readUnsignedInt();
         this.apprenticeInfo = new ApprenticeInfo(param1);
      }
   }
}

