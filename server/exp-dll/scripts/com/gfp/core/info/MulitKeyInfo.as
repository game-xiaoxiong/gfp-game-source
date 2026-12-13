package com.gfp.core.info
{
   import com.gfp.core.utils.StringConstants;
   
   public class MulitKeyInfo
   {
      
      public var funcs:Array = [];
      
      public var codes:Array = [];
      
      public var dataID:uint;
      
      public var type:int;
      
      public function MulitKeyInfo()
      {
         super();
      }
      
      public function clone() : MulitKeyInfo
      {
         var _loc1_:MulitKeyInfo = new MulitKeyInfo();
         _loc1_.funcs = this.funcs.concat();
         _loc1_.codes = this.codes.concat();
         _loc1_.dataID = this.dataID;
         _loc1_.type = this.type;
         return _loc1_;
      }
      
      public function get funcID() : String
      {
         if(this.funcs == null)
         {
            return "";
         }
         return this.funcs.join(StringConstants.SIGN);
      }
   }
}

