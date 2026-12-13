package com.gfp.core.info
{
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   import org.taomee.ds.HashMap;
   
   public class LuckyBoxAwardInfo
   {
      
      public var boxID:int;
      
      public var boxCount:int;
      
      public var boxType:int;
      
      public var awardMap:HashMap = new HashMap();
      
      public var awardInfo:LuckyBoxSingleInfo;
      
      public var getIndex:int;
      
      public function LuckyBoxAwardInfo(param1:IDataInput)
      {
         var _loc3_:LuckyBoxSingleInfo = null;
         var _loc4_:LuckyBoxSingleInfo = null;
         super();
         this.boxType = param1.readByte();
         this.boxID = param1.readByte();
         this.boxCount = param1.readUnsignedShort();
         var _loc2_:int = 1;
         while(_loc2_ <= this.boxCount)
         {
            _loc3_ = new LuckyBoxSingleInfo(param1);
            if(_loc3_.getFlag)
            {
               this.awardInfo = _loc3_;
               this.getIndex = _loc2_;
            }
            this.awardMap.add(_loc2_,_loc3_);
            _loc2_++;
         }
         if(this.boxID != this.getIndex && this.boxCount > 1)
         {
            _loc4_ = this.awardMap.getValue(this.boxID);
            this.awardMap.remove(this.boxID);
            this.awardMap.add(this.boxID,this.awardInfo);
            this.awardMap.add(this.getIndex,_loc4_);
         }
      }
      
      public function initTestData(param1:int) : void
      {
         var _loc3_:LuckyBoxSingleInfo = null;
         this.boxID = this.boxID;
         this.boxType = 1;
         this.boxCount = 4;
         var _loc2_:int = 1;
         while(_loc2_ <= 4)
         {
            _loc3_ = new LuckyBoxSingleInfo(new ByteArray());
            _loc3_.initTestData();
            this.awardMap.add(_loc2_,_loc3_);
            if(_loc2_ == this.boxID)
            {
            }
            _loc2_++;
         }
      }
   }
}

