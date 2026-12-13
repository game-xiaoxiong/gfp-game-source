package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   
   public function F_abort() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc3_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc2_ -= 32;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___cleanup);
      if(_loc3_ != 0)
      {
         sample.MEncrypt.ESP = _loc2_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F__cleanup();
      }
      si32(-1,_loc1_ - 4);
      si32(-1,_loc1_ - 8);
      si32(-1,_loc1_ - 12);
      si32(-1,_loc1_ - 16);
      si32(-33,_loc1_ - 16);
      _loc2_ -= 16;
      si32(0,_loc2_ + 8);
      var _loc4_:int = _loc1_ - 24;
      _loc3_ = _loc4_ + 8;
      si32(_loc3_,_loc2_ + 4);
      si32(3,_loc2_);
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_sigprocmask();
      _loc2_ += 16;
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_getpid();
      var _loc5_:int = sample.MEncrypt.eax;
      _loc2_ -= 16;
      si32(6,_loc2_ + 4);
      si32(_loc5_,_loc2_);
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_kill();
      _loc2_ += 16;
      si32(0,_loc1_ - 24);
      _loc4_ |= 4;
      si32(0,_loc4_);
      si32(-1,_loc1_ - 4);
      si32(-1,_loc1_ - 8);
      si32(-1,_loc1_ - 12);
      si32(-1,_loc1_ - 16);
      si32(-33,_loc1_ - 16);
      _loc2_ -= 16;
      si32(0,_loc2_ + 8);
      si32(_loc3_,_loc2_ + 4);
      si32(3,_loc2_);
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_sigprocmask();
      _loc2_ += 16;
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_getpid();
      _loc3_ = sample.MEncrypt.eax;
      _loc2_ -= 16;
      si32(6,_loc2_ + 4);
      si32(_loc3_,_loc2_);
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_kill();
      _loc2_ += 16;
      _loc2_ -= 16;
      si32(1,_loc2_);
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_exit();
      _loc2_ += 16;
   }
}

