package sample.MEncrypt
{
   import avm2.intrinsics.memory.li32;
   import flash.utils.ByteArray;
   
   public function F_memmove() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc4_:int = 0;
      var _loc3_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li32(_loc1_ + 8);
      _loc4_ = li32(_loc1_);
      if(_loc3_ != 0)
      {
         var _loc5_:int = li32(_loc1_ + 4);
         var _loc6_:ByteArray = sample.MEncrypt.ram;
         _loc6_.position = _loc4_;
         _loc6_.writeBytes(_loc6_,_loc5_,_loc3_);
      }
      sample.MEncrypt.eax = _loc4_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

