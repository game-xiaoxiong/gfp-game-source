package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   
   public function F_pages_map() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc6_:int = 0;
      var _loc10_:int = 0;
      var _loc9_:int = 0;
      var _loc4_:int = 0;
      var _loc3_:int = 0;
      var _loc5_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc2_ -= 64;
      _loc2_ -= 32;
      si32(-1,_loc2_ + 16);
      si32(4098,_loc2_ + 12);
      si32(3,_loc2_ + 8);
      _loc3_ = li32(_loc1_ + 4);
      si32(_loc3_,_loc2_ + 4);
      _loc4_ = li32(_loc1_);
      si32(_loc4_,_loc2_);
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_mmap();
      _loc5_ = 0;
      _loc2_ += 32;
      _loc6_ = sample.MEncrypt.eax;
      if(_loc6_ != -1)
      {
         _loc5_ = _loc6_;
         if(_loc4_ != 0)
         {
            _loc5_ = _loc6_;
            if(_loc6_ != _loc4_)
            {
               _loc2_ -= 16;
               si32(_loc3_,_loc2_ + 4);
               si32(_loc6_,_loc2_);
               sample.MEncrypt.ESP = _loc2_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_munmap();
               _loc5_ = 0;
               _loc2_ += 16;
               var _loc7_:int = sample.MEncrypt.eax;
               if(_loc7_ == -1)
               {
                  var _temp_8:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                  _loc2_ -= 16;
                  _loc5_ = _loc1_ - 64;
                  si32(_loc5_,_loc2_ + 4);
                  si32(_temp_8,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_strerror_r();
                  _loc2_ += 16;
                  _loc6_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___progname);
                  _loc4_ = _loc6_ & -4;
                  var _loc8_:int = li32(_loc4_);
                  var _temp_15:* = int(_loc8_ + -16843009);
                  _loc7_ = (_loc8_ = (_loc8_ &= -2139062144) ^ -2139062144) & _temp_15;
                  if(_loc7_ != 0)
                  {
                     _loc3_ = _loc4_ + 4;
                     _loc9_ = 0;
                     while(true)
                     {
                        _loc10_ = _loc6_ + _loc9_;
                        if((uint(_loc10_)) < uint(_loc3_))
                        {
                           _loc7_ = li8(_loc10_);
                           if(_loc7_ == 0)
                           {
                              break;
                           }
                           _loc9_ += 1;
                           continue;
                        }
                     }
                     §§goto(addr0230);
                  }
                  _loc4_ += 4;
                  while(true)
                  {
                     _loc3_ = li32(_loc4_);
                     _loc7_ = _loc3_ + -16843009;
                     _loc8_ = _loc3_ & -2139062144;
                     _loc8_ = _loc8_ ^ -2139062144;
                     _loc7_ = _loc8_ & _loc7_;
                     if(_loc7_ != 0)
                     {
                        _loc7_ = _loc3_ & 0xFF;
                        if(_loc7_ == 0)
                        {
                           _loc9_ = _loc4_ - _loc6_;
                           break;
                        }
                        _loc7_ = li8(_loc4_ + 1);
                        if(_loc7_ == 0)
                        {
                           _loc7_ = 1 - _loc6_;
                           _loc9_ = _loc7_ + _loc4_;
                           break;
                        }
                        _loc7_ = li8(_loc4_ + 2);
                        if(_loc7_ == 0)
                        {
                           _loc7_ = 2 - _loc6_;
                           _loc9_ = _loc7_ + _loc4_;
                           break;
                        }
                        _loc7_ = li8(_loc4_ + 3);
                        if(_loc7_ == 0)
                        {
                           _loc7_ = 3 - _loc6_;
                           _loc9_ = _loc7_ + _loc4_;
                           break;
                        }
                     }
                     _loc4_ += 4;
                  }
                  addr0230:
                  _loc2_ -= 16;
                  si32(_loc9_,_loc2_ + 8);
                  si32(_loc6_,_loc2_ + 4);
                  si32(2,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                  _loc2_ += 16;
                  _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 & -4;
                  _loc8_ = li32(_loc6_);
                  _loc7_ = _loc8_ + -16843009;
                  _loc8_ &= -2139062144;
                  _loc8_ = _loc8_ ^ -2139062144;
                  _loc7_ = _loc8_ & _loc7_;
                  _loc4_ = _loc6_ + 4;
                  _loc3_ = 0;
                  if(_loc7_ != 0)
                  {
                     do
                     {
                        _loc7_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc3_;
                        _loc4_ = _loc6_ + 4;
                        if(uint(_loc7_) < uint(_loc4_))
                        {
                           continue;
                        }
                     }
                     while(_loc9_ = _loc6_ + 4, _loc4_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39) <= uint(_loc9_))
                     {
                        _loc4_ = _loc9_;
                     }, _loc7_ = _loc4_ ^ -1, _loc4_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc7_, if((uint(_loc4_)) <= 4294967265)
                     {
                        _loc4_ = -31;
                     }, _loc4_ ^= -1, _loc3_ += 1, _loc3_ != 31);
                     §§goto(addr03d0);
                  }
                  while(true)
                  {
                     _loc6_ = li32(_loc4_);
                     _loc7_ = _loc6_ + -16843009;
                     _loc8_ = _loc6_ & -2139062144;
                     _loc8_ = _loc8_ ^ -2139062144;
                     _loc7_ = _loc8_ & _loc7_;
                     if(_loc7_ != 0)
                     {
                        _loc7_ = _loc6_ & 0xFF;
                        if(_loc7_ == 0)
                        {
                           _loc4_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39;
                           break;
                        }
                        _loc7_ = li8(_loc4_ + 1);
                        if(_loc7_ == 0)
                        {
                           var _temp_73:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                           _loc4_ += _temp_73;
                           break;
                        }
                        _loc7_ = li8(_loc4_ + 2);
                        if(_loc7_ == 0)
                        {
                           var _temp_75:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                           _loc4_ += _temp_75;
                           break;
                        }
                        _loc7_ = li8(_loc4_ + 3);
                        if(_loc7_ == 0)
                        {
                           var _temp_77:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                           _loc4_ += _temp_77;
                           break;
                        }
                     }
                     _loc4_ += 4;
                  }
                  addr03d0:
                  _loc2_ -= 16;
                  si32(_loc4_,_loc2_ + 8);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39,_loc2_ + 4);
                  si32(2,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                  _loc2_ += 16;
                  _loc6_ = _loc5_ & -4;
                  _loc8_ = li32(_loc6_);
                  _loc7_ = _loc8_ + -16843009;
                  _loc8_ &= -2139062144;
                  _loc8_ = _loc8_ ^ -2139062144;
                  _loc7_ = _loc8_ & _loc7_;
                  if(_loc7_ != 0)
                  {
                     _loc4_ = _loc6_ + 4;
                     _loc3_ = 0;
                     while(true)
                     {
                        _loc9_ = _loc5_ + _loc3_;
                        if((uint(_loc9_)) < uint(_loc4_))
                        {
                           _loc7_ = li8(_loc9_);
                           if(_loc7_ == 0)
                           {
                              break;
                           }
                           _loc3_ += 1;
                           continue;
                        }
                     }
                     §§goto(addr0526);
                  }
                  _loc6_ += 4;
                  while(true)
                  {
                     _loc3_ = li32(_loc6_);
                     _loc7_ = _loc3_ + -16843009;
                     _loc8_ = _loc3_ & -2139062144;
                     _loc8_ = _loc8_ ^ -2139062144;
                     _loc7_ = _loc8_ & _loc7_;
                     if(_loc7_ != 0)
                     {
                        _loc7_ = _loc3_ & 0xFF;
                        if(_loc7_ == 0)
                        {
                           _loc3_ = _loc6_ - _loc5_;
                           break;
                        }
                        _loc7_ = li8(_loc6_ + 1);
                        if(_loc7_ == 0)
                        {
                           _loc7_ = 1 - _loc5_;
                           _loc3_ = _loc7_ + _loc6_;
                           break;
                        }
                        _loc7_ = li8(_loc6_ + 2);
                        if(_loc7_ == 0)
                        {
                           _loc7_ = 2 - _loc5_;
                           _loc3_ = _loc7_ + _loc6_;
                           break;
                        }
                        _loc7_ = li8(_loc6_ + 3);
                        if(_loc7_ == 0)
                        {
                           _loc7_ = 3 - _loc5_;
                           _loc3_ = _loc7_ + _loc6_;
                           break;
                        }
                     }
                     _loc6_ += 4;
                  }
                  addr0526:
                  _loc2_ -= 16;
                  si32(_loc3_,_loc2_ + 8);
                  si32(_loc5_,_loc2_ + 4);
                  si32(2,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                  _loc2_ += 16;
                  _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 & -4;
                  _loc8_ = li32(_loc5_);
                  _loc7_ = _loc8_ + -16843009;
                  _loc8_ &= -2139062144;
                  _loc8_ = _loc8_ ^ -2139062144;
                  _loc7_ = _loc8_ & _loc7_;
                  _loc3_ = _loc5_ + 4;
                  _loc6_ = 0;
                  if(_loc7_ != 0)
                  {
                     do
                     {
                        _loc7_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc6_;
                        _loc3_ = _loc5_ + 4;
                        if(uint(_loc7_) < uint(_loc3_))
                        {
                           continue;
                        }
                     }
                     while(_loc4_ = _loc5_ + 4, _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545) <= uint(_loc4_))
                     {
                        _loc3_ = _loc4_;
                     }, _loc7_ = _loc3_ ^ -1, _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc7_, if(_loc3_ != -1)
                     {
                        _loc3_ = -2;
                     }, _loc3_ ^= -1, _loc6_ += 1, _loc6_ != 2);
                     §§goto(addr06b0);
                  }
                  while(true)
                  {
                     _loc5_ = li32(_loc3_);
                     _loc7_ = _loc5_ + -16843009;
                     _loc8_ = _loc5_ & -2139062144;
                     _loc8_ = _loc8_ ^ -2139062144;
                     _loc7_ = _loc8_ & _loc7_;
                     if(_loc7_ != 0)
                     {
                        _loc7_ = _loc5_ & 0xFF;
                        if(_loc7_ == 0)
                        {
                           _loc3_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545;
                           break;
                        }
                        _loc7_ = li8(_loc3_ + 1);
                        if(_loc7_ == 0)
                        {
                           var _temp_52:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                           _loc3_ += _temp_52;
                           break;
                        }
                        _loc7_ = li8(_loc3_ + 2);
                        if(_loc7_ == 0)
                        {
                           var _temp_54:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                           _loc3_ += _temp_54;
                           break;
                        }
                        _loc7_ = li8(_loc3_ + 3);
                        if(_loc7_ == 0)
                        {
                           var _temp_56:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                           _loc3_ += _temp_56;
                           break;
                        }
                     }
                     _loc3_ += 4;
                  }
                  addr06b0:
                  _loc2_ -= 16;
                  si32(_loc3_,_loc2_ + 8);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545,_loc2_ + 4);
                  si32(2,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                  _loc2_ += 16;
                  _loc5_ = 0;
                  _loc7_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_abort_2E_b);
                  if(_loc7_ == 1)
                  {
                     sample.MEncrypt.ESP = _loc2_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_abort();
                  }
                  §§goto(addr0701);
               }
            }
         }
      }
      addr0701:
      sample.MEncrypt.eax = _loc5_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

