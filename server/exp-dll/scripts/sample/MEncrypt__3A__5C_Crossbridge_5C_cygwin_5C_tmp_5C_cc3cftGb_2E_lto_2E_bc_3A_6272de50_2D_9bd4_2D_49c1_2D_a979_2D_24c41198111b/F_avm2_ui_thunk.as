package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt._flascc_uiTickProc;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.ptr2fun;
   import sample.MEncrypt.tcbp;
   
   public function F_avm2_ui_thunk() : void
   {
      var _temp_1:* = this;
      var _loc35_:int = 0;
      var _loc19_:int = 0;
      var _loc17_:int = 0;
      var _loc16_:int = 0;
      var _loc27_:int = 0;
      var _loc33_:int = 0;
      var _loc9_:int = 0;
      var _loc8_:int = 0;
      var _loc14_:int = 0;
      var _loc30_:int = 0;
      var _loc7_:int = 0;
      var _loc10_:int = 0;
      var _loc4_:int = 0;
      var _loc15_:int = 0;
      var _loc22_:int = 0;
      var _loc3_:int = 0;
      var _loc29_:int = 0;
      var _loc5_:int = 0;
      var _loc31_:int = 0;
      var _loc12_:int = 0;
      var _loc11_:int = 0;
      var _loc18_:int = 0;
      var _loc24_:int = 0;
      var _loc13_:int = 0;
      var _loc26_:int = 0;
      var _loc32_:int = 0;
      var _loc34_:int = 0;
      var _loc6_:int = 0;
      var _loc25_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc35_ = _loc1_;
      _loc1_ -= 32;
      _loc16_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sUITID_2E_4001);
      _loc17_ = li32(_loc35_ + 4);
      _loc19_ = li32(_loc35_);
      while(true)
      {
         if(_loc16_ == -2)
         {
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_uiThreadIdRaw();
            var _loc21_:int = sample.MEncrypt.eax;
            si32(_loc21_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sUITID_2E_4001);
            if(_loc21_ >= 0)
            {
               si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
               addr00da:
               var _loc23_:int = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sUITID_2E_4001);
               _loc21_ = int(realThreadId);
               if(_loc21_ != _loc23_)
               {
                  _loc21_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sRegged_2E_5947_2E_b);
                  if(_loc21_ == 0)
                  {
                     var _temp_6:* = int(threadId);
                     _loc1_ -= 16;
                     _loc21_ = _temp_6 + 8;
                     si32(_loc21_,_loc1_ + 4);
                     si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickLock,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_lock_id();
                     _loc1_ += 16;
                     _loc21_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sRegged_2E_5947_2E_b);
                     if(_loc21_ == 0)
                     {
                        _loc27_ = li32(sample.MEncrypt._flascc_uiTickProc);
                        si32(_loc27_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sOldUiTickProc);
                        _loc29_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                        if(_loc29_ == -1)
                        {
                           _loc29_ = int(Boolean(workerClass));
                           si32(_loc29_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                        }
                        if(_loc29_ != 0)
                        {
                           _loc31_ = casi32(sample.MEncrypt._flascc_uiTickProc,_loc27_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._uiThunkTickProc);
                        }
                        else
                        {
                           _loc31_ = li32(sample.MEncrypt._flascc_uiTickProc);
                           if(_loc31_ == _loc27_)
                           {
                              si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._uiThunkTickProc,sample.MEncrypt._flascc_uiTickProc);
                           }
                        }
                        _loc21_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sOldUiTickProc);
                        if(_loc31_ != _loc21_)
                        {
                           do
                           {
                              _loc33_ = _loc31_;
                              si32(_loc33_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sOldUiTickProc);
                              _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                              if(_loc5_ == -1)
                              {
                                 _loc5_ = int(Boolean(workerClass));
                                 si32(_loc5_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                              }
                              if(_loc5_ != 0)
                              {
                                 _loc31_ = casi32(sample.MEncrypt._flascc_uiTickProc,_loc33_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._uiThunkTickProc);
                              }
                              else
                              {
                                 _loc31_ = li32(sample.MEncrypt._flascc_uiTickProc);
                                 if(_loc31_ == _loc33_)
                                 {
                                    si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._uiThunkTickProc,sample.MEncrypt._flascc_uiTickProc);
                                 }
                              }
                              _loc21_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sOldUiTickProc);
                           }
                           while(_loc31_ != _loc21_);
                        }
                        si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sRegged_2E_5947_2E_b);
                     }
                     _loc1_ -= 16;
                     si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickLock,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_unlock();
                     _loc1_ += 16;
                  }
                  _loc4_ = int(realThreadId);
                  _loc8_ = _loc4_ + 1;
                  while(true)
                  {
                     _loc23_ = int(threadId);
                     _loc21_ = tcbp;
                     si32(0,_loc35_ - 24);
                     _loc7_ = _loc35_ - 24;
                     _loc10_ = _loc7_ | 4;
                     si32(0,_loc10_);
                     si32(0,_loc35_ - 16);
                     si32(0,_loc35_ - 12);
                     si32(0,_loc35_ - 8);
                     si32(0,_loc35_ - 4);
                     si32(_loc19_,_loc35_ - 24);
                     si32(_loc17_,_loc10_);
                     si32(_loc23_,_loc35_ - 16);
                     si32(_loc21_,_loc35_ - 12);
                     _loc9_ = tcbp;
                     _loc12_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947;
                     if(_loc9_ != -1)
                     {
                        _loc12_ = _loc9_ + 16;
                     }
                     _loc11_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947);
                     if(_loc11_ == -1)
                     {
                        si32(_loc8_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947);
                        _loc11_ = _loc8_;
                     }
                     if(_loc11_ != 0)
                     {
                        if(_loc12_ != sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947)
                        {
                           si32(_loc11_,_loc12_);
                           si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947);
                        }
                     }
                     _loc14_ = _loc4_ + 1;
                     _loc21_ = li32(_loc12_);
                     _loc21_ = _loc21_ & 0x7FFFFFFF;
                     _loc13_ = 0;
                     if(_loc21_ == _loc14_)
                     {
                        _loc15_ = tcbp;
                        if(_loc15_ == -1)
                        {
                           li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                           _loc18_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962;
                        }
                        else
                        {
                           _loc18_ = _loc15_ + 20;
                           _loc21_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                           if(_loc21_ != 0)
                           {
                              if(_loc18_ != sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962)
                              {
                                 _loc21_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                                 si32(_loc21_,_loc18_);
                                 si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                              }
                           }
                        }
                        _loc24_ = li32(_loc18_);
                        _loc13_ = _loc14_;
                     }
                     _loc21_ = int(threadId);
                     _loc1_ -= 16;
                     _loc21_ += 8;
                     si32(_loc21_,_loc1_ + 4);
                     si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickLock,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_lock_id();
                     _loc1_ += 16;
                     _loc21_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickHead);
                     si32(_loc21_,_loc35_ - 4);
                     si32(_loc7_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickHead);
                     _loc1_ -= 16;
                     si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickHead,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_wake_one();
                     _loc1_ += 16;
                     if(_loc13_ == 0)
                     {
                        _loc1_ -= 16;
                        si32(0,_loc1_ + 8);
                        si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickLock,_loc1_ + 4);
                        si32(_loc7_,_loc1_);
                        sample.MEncrypt.ESP = _loc1_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_msleep();
                        _loc1_ += 16;
                     }
                     else
                     {
                        _loc22_ = tcbp;
                        if(_loc22_ == -1)
                        {
                           li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                           _loc26_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962;
                        }
                        else
                        {
                           _loc26_ = _loc22_ + 20;
                           _loc21_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                           if(_loc21_ != 0)
                           {
                              if(_loc26_ != sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962)
                              {
                                 _loc21_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                                 si32(_loc21_,_loc26_);
                                 si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                              }
                           }
                        }
                        si32(0,_loc26_);
                        _loc1_ -= 16;
                        si32(_loc12_,_loc1_);
                        sample.MEncrypt.ESP = _loc1_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_unlock();
                        _loc1_ += 16;
                        _loc1_ -= 16;
                        si32(0,_loc1_ + 8);
                        si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickLock,_loc1_ + 4);
                        si32(_loc7_,_loc1_);
                        sample.MEncrypt.ESP = _loc1_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_msleep();
                        _loc1_ += 16;
                        if(_loc13_ != 0)
                        {
                           _loc32_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947;
                           _loc30_ = tcbp;
                           if(_loc30_ != -1)
                           {
                              _loc32_ = _loc30_ + 16;
                           }
                           _loc34_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947);
                           if(_loc34_ == -1)
                           {
                              _loc34_ = _loc4_ + 1;
                              si32(_loc34_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947);
                           }
                           if(_loc34_ != 0)
                           {
                              if(_loc32_ != sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947)
                              {
                                 si32(_loc34_,_loc32_);
                                 si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947);
                              }
                           }
                           _loc1_ -= 16;
                           si32(_loc13_,_loc1_ + 4);
                           si32(_loc32_,_loc1_);
                           sample.MEncrypt.ESP = _loc1_;
                           sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_lock_id();
                           _loc1_ += 16;
                           _loc3_ = tcbp;
                           if(_loc3_ == -1)
                           {
                              li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                              _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962;
                           }
                           else
                           {
                              _loc6_ = _loc3_ + 20;
                              _loc21_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                              if(_loc21_ != 0)
                              {
                                 if(_loc6_ != sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962)
                                 {
                                    _loc21_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                                    si32(_loc21_,_loc6_);
                                    si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
                                 }
                              }
                           }
                           si32(_loc24_,_loc6_);
                        }
                     }
                     _loc1_ -= 16;
                     si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sThunkTickLock,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_unlock();
                     _loc1_ += 16;
                     _loc21_ = li32(_loc35_ - 8);
                     if(_loc21_ == 0)
                     {
                        break;
                     }
                     _loc1_ -= 16;
                     si32(5,_loc1_ + 4);
                     si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sEnterFrame,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_self_msleep();
                     _loc1_ += 16;
                  }
                  _loc25_ = li32(_loc10_);
                  break;
               }
            }
         }
         else if(_loc16_ >= 0)
         {
            §§goto(addr00da);
         }
         _loc1_ -= 16;
         si32(_loc17_,_loc1_);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt.ptr2fun[_loc19_]();
         _loc1_ += 16;
         _loc25_ = sample.MEncrypt.eax;
         break;
      }
      sample.MEncrypt.eax = _loc25_;
      _loc1_ = _loc35_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

