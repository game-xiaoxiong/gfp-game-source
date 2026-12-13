package com.gfp.core.info
{
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import flash.utils.IDataInput;
   
   public class StagePassGradeInfo
   {
      
      public static const GRADE_S:int = 1;
      
      public static const GRADE_A:int = 2;
      
      public static const GRADE_B:int = 3;
      
      public static const GRADE_C:int = 4;
      
      public static const GRADE_D:int = 5;
      
      public static const GRADE_E:int = 6;
      
      public static const GRADE_SSS:int = 7;
      
      public static const DIFFICULTY_TOTAL_NUM:int = 4;
      
      public static const DIFFICULTY_SIMPLE:int = 0;
      
      public static const DIFFICULTY_NORMAL:int = 1;
      
      public static const DIFFICULTY_HARD:int = 2;
      
      public static const DIFFICULTY_SUPER:int = 3;
      
      public static const DIFFICULTY_HERO:int = 4;
      
      public static const DIFFICULTY_EPIC:int = 5;
      
      public var valueArr:Array;
      
      public function StagePassGradeInfo(param1:IDataInput)
      {
         super();
         this.valueArr = new Array(DIFFICULTY_TOTAL_NUM);
         this.valueArr[DIFFICULTY_SIMPLE] = 0;
         this.valueArr[DIFFICULTY_NORMAL] = 0;
         this.valueArr[DIFFICULTY_HARD] = 0;
         this.valueArr[DIFFICULTY_SUPER] = 0;
         this.valueArr[DIFFICULTY_HERO] = 0;
         this.valueArr[DIFFICULTY_EPIC] = 0;
         if(param1 != null)
         {
            this.valueArr[DIFFICULTY_SIMPLE] = param1.readUnsignedByte();
            this.valueArr[DIFFICULTY_NORMAL] = param1.readUnsignedByte();
            this.valueArr[DIFFICULTY_HARD] = param1.readUnsignedByte();
            this.valueArr[DIFFICULTY_SUPER] = param1.readUnsignedByte();
            this.valueArr[DIFFICULTY_HERO] = param1.readUnsignedByte();
            this.valueArr[DIFFICULTY_EPIC] = param1.readUnsignedByte();
         }
      }
      
      public function getTopLevel() : uint
      {
         var _loc1_:uint = this.valueArr.length - 1;
         while(_loc1_ >= 0)
         {
            if(this.valueArr[_loc1_] != 0)
            {
               return _loc1_ + 1;
            }
            _loc1_--;
         }
         return 1;
      }
      
      public function getNextLevel(param1:uint) : uint
      {
         var _loc2_:uint = 0;
         _loc2_ = this.getTopLevel() + 1;
         var _loc3_:uint = TollgateXMLInfo.getMaxDifficultStep(param1) + 1;
         if(_loc2_ > _loc3_)
         {
            _loc2_ = _loc3_;
         }
         return _loc2_;
      }
   }
}

