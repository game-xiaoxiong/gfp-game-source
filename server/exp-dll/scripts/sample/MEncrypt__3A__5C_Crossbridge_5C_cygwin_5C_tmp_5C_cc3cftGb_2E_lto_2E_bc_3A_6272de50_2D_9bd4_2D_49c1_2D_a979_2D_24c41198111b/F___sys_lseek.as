package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.CModule;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.edx;
   import sample.MEncrypt.st0;
   
   public function F___sys_lseek() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc5_:int = 0;
      var _loc8_:int = 0;
      var _loc3_:int = 0;
      var _loc4_:int = 0;
      var _loc6_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc2_ -= 32;
      _loc3_ = li32(_loc1_ + 8);
      _loc4_ = li32(_loc1_ + 4);
      _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sUITID_2E_4001);
      _loc6_ = li32(_loc1_ + 12);
      _loc8_ = li32(_loc1_);
      if(_loc5_ == -2)
      {
         sample.MEncrypt.ESP = _loc2_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_uiThreadIdRaw();
         var _loc10_:int = sample.MEncrypt.eax;
         si32(_loc10_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sUITID_2E_4001);
         if(_loc10_ >= 0)
         {
            si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
            addr0087:
            _loc10_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sUITID_2E_4001);
            var _loc11_:int = int(realThreadId);
            if(_loc11_ != _loc10_)
            {
               _loc10_ = _loc2_;
               _loc10_ = _loc10_ + -16;
               _loc2_ = _loc10_ = _loc10_ & -16;
               _loc11_ = _loc1_;
               si32(_loc11_,_loc10_);
               var _loc12_:int = _loc1_ - 32;
               _loc11_ = _loc12_ | 4;
               si32(0,_loc11_);
               si32(0,_loc1_ - 4);
               si32(0,_loc1_ - 8);
               si32(0,_loc1_ - 12);
               si32(0,_loc1_ - 16);
               si32(0,_loc1_ - 20);
               si32(0,_loc1_ - 24);
               si32(0,_loc1_ - 32);
               si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___sys_lseek,_loc1_ - 32);
               si32(_loc10_,_loc11_);
               si32(16,_loc1_ - 24);
               _loc2_ -= 16;
               si32(_loc12_,_loc2_ + 4);
               si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._applyThunk,_loc2_);
               sample.MEncrypt.ESP = _loc2_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_ui_thunk();
               _loc2_ += 16;
               var _temp_14:* = lf64(_loc1_ - 8);
               var _temp_13:* = li32(_loc1_ - 12);
               sample.MEncrypt.eax = _loc12_ = li32(_loc1_ - 16);
               sample.MEncrypt.edx = _temp_13;
               sample.MEncrypt.st0 = _temp_14;
               sample.MEncrypt.ESP = _loc1_;
               return;
            }
         }
      }
      else if(_loc5_ >= 0)
      {
         §§goto(addr0087);
      }
      sample.MEncrypt.ESP = _loc2_ & -16;
      var _loc9_:* = CModule.kernel.lseek(_loc8_,_loc3_,_loc4_,_loc6_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
      _loc11_ = int(_loc9_[0]);
      sample.MEncrypt.eax = _loc10_ = int(_loc9_[1]);
      sample.MEncrypt.edx = _loc11_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

