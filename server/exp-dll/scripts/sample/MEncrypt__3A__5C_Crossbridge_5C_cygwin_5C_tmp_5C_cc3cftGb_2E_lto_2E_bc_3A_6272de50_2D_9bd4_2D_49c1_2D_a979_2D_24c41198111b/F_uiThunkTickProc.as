package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.ptr2fun;
   
   public function F_uiThunkTickProc() : void
   {
      var _temp_1:* = this;
      var _loc16_:int = 0;
      var _loc3_:int = 0;
      var _loc9_:Number = NaN;
      var _loc11_:int = 0;
      var _loc8_:int = 0;
      var _loc10_:int = 0;
      var _loc12_:int = 0;
      var _loc2_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc16_ = _loc1_;
      _loc1_ -= 16;
      si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sEnterFrame,_loc1_);
      sample.MEncrypt.ESP = _loc1_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_wake();
      _loc1_ += 16;
      _loc2_ = sample.MEncrypt.eax;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sOldUiTickProc);
      if(_loc3_ != 0)
      {
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt.ptr2fun[_loc3_]();
      }
      var _loc7_:Number = new Date().time;
      _loc9_ = _loc7_ + 5000;
      while(true)
      {
         _loc7_ = new Date().time;
         if(_loc7_ >= _loc9_)
         {
            break;
         }
         var _temp_7:* = int(threadId);
         _loc1_ -= 16;
         var _loc5_:int = _temp_7 + 8;
         si32(_loc5_,_loc1_ + 4);
         si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickLock,_loc1_);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_lock_id();
         _loc1_ += 16;
         _loc8_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickHead);
         _loc10_ = 0;
         si32(_loc10_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickHead);
         _loc1_ -= 16;
         si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickLock,_loc1_);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_unlock();
         _loc1_ += 16;
         if(_loc8_ == 0)
         {
            if(_loc2_ == 0)
            {
               break;
            }
            var _temp_11:* = int(threadId);
            _loc1_ -= 16;
            _loc5_ = _temp_11 + 8;
            si32(_loc5_,_loc1_ + 4);
            si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickLock,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_lock_id();
            _loc1_ += 16;
            _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickHead);
            if(_loc5_ == 0)
            {
               _loc1_ -= 16;
               si32(1,_loc1_ + 8);
               si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickLock,_loc1_ + 4);
               si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickHead,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_msleep();
               _loc1_ += 16;
            }
            _loc1_ -= 16;
            si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickLock,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_unlock();
            _loc1_ += 16;
            _loc2_ = 0;
         }
         else
         {
            do
            {
               _loc11_ = _loc8_;
               _loc12_ = _loc10_;
               _loc8_ = li32(_loc11_ + 20);
               si32(_loc12_,_loc11_ + 20);
               _loc10_ = _loc11_;
            }
            while(_loc8_ != 0);
            var _temp_21:* = li32(_loc11_ + 8);
            var _temp_20:* = li32(_loc11_ + 12);
            var _temp_19:* = li32(_loc11_);
            var _temp_18:* = li32(_loc11_ + 4);
            _loc1_ -= 32;
            var _loc6_:int = _loc11_ + 16;
            si32(_loc6_,_loc1_ + 16);
            si32(_temp_18,_loc1_ + 12);
            si32(_temp_19,_loc1_ + 8);
            si32(_temp_20,_loc1_ + 4);
            si32(_temp_21,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_thrImpersonate();
            _loc1_ += 32;
            _loc5_ = sample.MEncrypt.eax;
            si32(_loc5_,_loc11_ + 4);
            _loc1_ -= 16;
            si32(_loc11_,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_wake_one();
            _loc1_ += 16;
            _loc2_ = 1;
            if(_loc12_ != 0)
            {
               do
               {
                  var _loc4_:int = li32(_loc12_ + 20);
                  var _loc13_:int = li32(_loc12_ + 8);
                  var _loc14_:int = li32(_loc12_ + 12);
                  var _loc15_:int = li32(_loc12_);
                  _loc6_ = li32(_loc12_ + 4);
                  _loc1_ -= 32;
                  _loc5_ = _loc12_ + 16;
                  si32(_loc5_,_loc1_ + 16);
                  si32(_loc6_,_loc1_ + 12);
                  si32(_loc15_,_loc1_ + 8);
                  si32(_loc14_,_loc1_ + 4);
                  si32(_loc13_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_thrImpersonate();
                  _loc1_ += 32;
                  _loc5_ = sample.MEncrypt.eax;
                  si32(_loc5_,_loc12_ + 4);
                  _loc1_ -= 16;
                  si32(_loc12_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_wake_one();
                  _loc1_ += 16;
                  _loc2_ = 1;
                  _loc12_ = _loc4_;
               }
               while(_loc4_ != 0);
            }
         }
      }
      _loc1_ = _loc16_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

