package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.CModule;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.edx;
   import sample.MEncrypt.st0;
   
   public function F___sys_sigprocmask() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc3_:int = 0;
      var _loc6_:int = 0;
      var _loc5_:int = 0;
      var _loc4_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc2_ -= 32;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sUITID_2E_4001);
      _loc4_ = li32(_loc1_ + 8);
      _loc5_ = li32(_loc1_ + 4);
      _loc6_ = li32(_loc1_);
      if(_loc3_ == -2)
      {
         sample.MEncrypt.ESP = _loc2_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_uiThreadIdRaw();
         var _loc8_:int = sample.MEncrypt.eax;
         si32(_loc8_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sUITID_2E_4001);
         if(_loc8_ >= 0)
         {
            si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
            addr007a:
            _loc8_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sUITID_2E_4001);
            var _loc9_:int = int(realThreadId);
            if(_loc9_ != _loc8_)
            {
               _loc8_ = _loc2_;
               _loc8_ = _loc8_ + -16;
               _loc2_ = _loc8_ = _loc8_ & -16;
               _loc9_ = _loc1_;
               si32(_loc9_,_loc8_);
               var _loc10_:int = _loc1_ - 32;
               _loc9_ = _loc10_ | 4;
               si32(0,_loc9_);
               si32(0,_loc1_ - 4);
               si32(0,_loc1_ - 8);
               si32(0,_loc1_ - 12);
               si32(0,_loc1_ - 16);
               si32(0,_loc1_ - 20);
               si32(0,_loc1_ - 24);
               si32(0,_loc1_ - 32);
               si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___sys_sigprocmask,_loc1_ - 32);
               si32(_loc8_,_loc9_);
               si32(12,_loc1_ - 24);
               _loc2_ -= 16;
               si32(_loc10_,_loc2_ + 4);
               si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._applyThunk,_loc2_);
               sample.MEncrypt.ESP = _loc2_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_ui_thunk();
               _loc2_ += 16;
               var _temp_14:* = lf64(_loc1_ - 8);
               var _temp_13:* = li32(_loc1_ - 12);
               sample.MEncrypt.eax = _loc9_ = li32(_loc1_ - 16);
               sample.MEncrypt.edx = _temp_13;
               sample.MEncrypt.st0 = _temp_14;
               sample.MEncrypt.ESP = _loc1_;
               return;
            }
         }
      }
      else if(_loc3_ >= 0)
      {
         §§goto(addr007a);
      }
      sample.MEncrypt.ESP = _loc2_ & -16;
      sample.MEncrypt.eax = _loc8_ = int(CModule.kernel.sigprocmask(_loc6_,_loc5_,_loc4_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno));
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

