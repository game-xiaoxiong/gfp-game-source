package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.ptr2fun;
   
   public function F_applyThunk() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc5_:int = 0;
      var _loc3_:int = 0;
      var _loc6_:int = 0;
      var _loc4_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc2_ -= 16;
      _loc3_ = li32(_loc1_);
      _loc4_ = li32(_loc3_ + 8);
      _loc5_ = li32(_loc3_);
      _loc6_ = li32(_loc3_ + 4);
      _loc6_ = li32(_loc6_);
      _loc2_ -= 16;
      si32(_loc6_,_loc2_ + 8);
      si32(_loc5_,_loc2_ + 4);
      _loc4_ += 3;
      _loc5_ = _loc4_ >> 31;
      _loc5_ = _loc5_ >>> 30;
      _loc4_ += _loc5_;
      _loc4_ = _loc4_ >> 2;
      si32(_loc4_,_loc2_ + 12);
      _loc4_ = _loc1_ - 16;
      si32(_loc4_,_loc2_);
      _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___avm2_apply3;
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt.ptr2fun[_loc5_]();
      _loc2_ += 16;
      _loc5_ = li32(_loc1_ - 4);
      si32(_loc5_,_loc3_ + 28);
      _loc5_ = li32(_loc1_ - 8);
      si32(_loc5_,_loc3_ + 24);
      _loc4_ |= 4;
      _loc4_ = li32(_loc4_);
      si32(_loc4_,_loc3_ + 20);
      _loc4_ = li32(_loc1_ - 16);
      si32(_loc4_,_loc3_ + 16);
      sample.MEncrypt.eax = 0;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

