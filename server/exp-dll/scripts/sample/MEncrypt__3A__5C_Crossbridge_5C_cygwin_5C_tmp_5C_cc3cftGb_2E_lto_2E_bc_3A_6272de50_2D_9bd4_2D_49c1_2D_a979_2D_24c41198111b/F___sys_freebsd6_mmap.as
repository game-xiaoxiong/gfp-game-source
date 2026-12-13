package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   
   public function F___sys_freebsd6_mmap() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc3_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc2_ -= 32;
      si32(0,_loc2_ + 24);
      si32(0,_loc2_ + 20);
      _loc3_ = li32(_loc1_ + 16);
      si32(_loc3_,_loc2_ + 16);
      _loc3_ = li32(_loc1_ + 12);
      si32(_loc3_,_loc2_ + 12);
      _loc3_ = li32(_loc1_ + 8);
      si32(_loc3_,_loc2_ + 8);
      _loc3_ = li32(_loc1_ + 4);
      si32(_loc3_,_loc2_ + 4);
      _loc3_ = li32(_loc1_);
      si32(_loc3_,_loc2_);
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_mmap();
      _loc2_ += 32;
      _loc3_ = sample.MEncrypt.eax;
      sample.MEncrypt.eax = _loc3_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

