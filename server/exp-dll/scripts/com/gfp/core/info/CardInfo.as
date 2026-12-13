package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class CardInfo
   {
      
      public var uniqId:uint;
      
      public var cardId:uint;
      
      public var cateId:uint;
      
      public function CardInfo(param1:IDataInput)
      {
         super();
         if(param1)
         {
            this.uniqId = param1.readUnsignedInt();
            this.cardId = param1.readUnsignedInt();
            this.cateId = param1.readUnsignedInt();
         }
      }
   }
}

