package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.ram;
   
   public function F_chunk_dealloc() : void
   {
      var _temp_1:* = this;
      var _loc14_:int = 0;
      var _loc7_:int = 0;
      var _loc12_:int = 0;
      var _loc10_:int = 0;
      var _loc3_:int = 0;
      var _loc11_:int = 0;
      var _loc2_:int = 0;
      var _loc9_:int = 0;
      var _loc8_:int = 0;
      var _loc4_:int = 0;
      var _loc6_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc14_ = _loc1_;
      _loc1_ -= 64;
      _loc2_ = li32(_loc14_ + 4);
      _loc3_ = li32(_loc14_);
      var _loc5_:int = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dss_2E_b);
      if(_loc5_ == 0)
      {
         while(true)
         {
            _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_base);
            if((uint(_loc5_)) <= uint(_loc3_))
            {
               _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_max);
               if((uint(_loc5_)) > uint(_loc3_))
               {
                  _loc7_ = _loc3_ + _loc2_;
                  _loc8_ = 0;
                  _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad;
                  loop0:
                  while(true)
                  {
                     _loc10_ = li32(_loc9_);
                     while(true)
                     {
                        _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad + 4;
                        _loc9_ = _loc8_;
                        if(_loc10_ == _loc5_)
                        {
                           break loop0;
                        }
                        _loc11_ = li32(_loc10_ + 16);
                        _loc12_ = _loc9_ = 1;
                        if(uint(_loc7_) >= uint(_loc11_))
                        {
                           _loc12_ = 0;
                        }
                        if(uint(_loc7_) <= uint(_loc11_))
                        {
                           _loc9_ = 0;
                        }
                        _loc5_ = _loc12_ & 1;
                        var _loc13_:int = _loc9_ & 1;
                        _loc12_ = _loc13_ - _loc5_;
                        if(_loc12_ <= -1)
                        {
                           break;
                        }
                        _loc9_ = _loc10_;
                        if(_loc12_ < 1)
                        {
                           break loop0;
                        }
                        _loc5_ = li32(_loc10_ + 12);
                        _loc10_ = _loc5_ & -2;
                     }
                     _loc9_ = _loc10_ + 8;
                     _loc8_ = _loc10_;
                  }
                  loop14:
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc9_ != 0)
                        {
                           _loc5_ = li32(_loc9_ + 16);
                           if(_loc5_ == _loc7_)
                           {
                              _loc1_ -= 16;
                              si32(_loc9_,_loc1_);
                              sample.MEncrypt.ESP = _loc1_;
                              sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_szad_remove();
                              _loc1_ += 16;
                              si32(_loc3_,_loc9_ + 16);
                              _loc5_ = li32(_loc9_ + 20);
                              _loc5_ = _loc5_ + _loc2_;
                              si32(_loc5_,_loc9_ + 20);
                              _loc1_ -= 16;
                              si32(_loc9_,_loc1_);
                              sample.MEncrypt.ESP = _loc1_;
                              sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_szad_insert();
                              _loc1_ += 16;
                              break;
                           }
                        }
                        _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
                        if(_loc9_ != 0)
                        {
                           _loc5_ = li32(_loc9_);
                           si32(_loc5_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
                        }
                        else
                        {
                           _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
                           var _temp_24:* = int(_loc9_ + 64);
                           _loc13_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_past_addr);
                           if(uint(_temp_24) > uint(_loc13_))
                           {
                              _loc1_ -= 16;
                              si32(64,_loc1_);
                              sample.MEncrypt.ESP = _loc1_;
                              sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_base_pages_alloc();
                              _loc8_ = 0;
                              _loc7_ = 1;
                              _loc1_ += 16;
                              _loc5_ = sample.MEncrypt.eax;
                              if(_loc5_ != 0)
                              {
                                 break loop14;
                              }
                              _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
                           }
                           _loc5_ = _loc9_ + 64;
                           si32(_loc5_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
                           _loc8_ = 0;
                           _loc7_ = 1;
                           if(_loc9_ == 0)
                           {
                              break loop14;
                           }
                        }
                        si32(_loc3_,_loc9_ + 16);
                        si32(_loc2_,_loc9_ + 20);
                        _loc1_ -= 16;
                        si32(_loc9_,_loc1_ + 4);
                        si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad,_loc1_);
                        sample.MEncrypt.ESP = _loc1_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_ad_insert();
                        _loc1_ += 16;
                        _loc1_ -= 16;
                        si32(_loc9_,_loc1_);
                        sample.MEncrypt.ESP = _loc1_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_szad_insert();
                        _loc1_ += 16;
                        break;
                     }
                     _loc10_ = li32(_loc9_ + 8);
                     _loc8_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad + 4;
                     if(_loc10_ != _loc8_)
                     {
                        while(true)
                        {
                           _loc7_ = _loc10_;
                           _loc5_ = li32(_loc7_ + 12);
                           _loc10_ = _loc5_ & -2;
                           if(_loc10_ == _loc8_)
                           {
                              break;
                           }
                        }
                     }
                     else
                     {
                        _loc10_ = li32(_loc9_ + 16);
                        _loc12_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad);
                        _loc7_ = _loc8_;
                        while(true)
                        {
                           _loc11_ = li32(_loc12_ + 16);
                           _loc4_ = _loc6_ = 1;
                           if(uint(_loc10_) >= uint(_loc11_))
                           {
                              _loc4_ = 0;
                           }
                           if(uint(_loc10_) <= uint(_loc11_))
                           {
                              _loc6_ = 0;
                           }
                           _loc13_ = _loc4_ & 1;
                           _loc5_ = _loc6_ & 1;
                           _loc11_ = _loc5_ - _loc13_;
                           if(_loc11_ <= -1)
                           {
                              do
                              {
                                 _loc12_ = li32(_loc12_ + 8);
                                 _loc4_ = li32(_loc12_ + 16);
                                 _loc6_ = _loc11_ = 1;
                                 if(uint(_loc10_) >= uint(_loc4_))
                                 {
                                    _loc6_ = 0;
                                 }
                                 if(uint(_loc10_) <= uint(_loc4_))
                                 {
                                    _loc11_ = 0;
                                 }
                                 _loc5_ = _loc6_ & 1;
                              }
                              while(_loc13_ = _loc11_ & 1, _loc11_ = _loc13_ - _loc5_, _loc11_ < 0);
                           }
                           if(_loc11_ < 1)
                           {
                              break;
                           }
                           _loc5_ = li32(_loc12_ + 12);
                           var _temp_39:* = _loc5_ & -2;
                           _loc7_ = _loc12_;
                           _loc12_ = _temp_39;
                        }
                     }
                     _loc10_ = 0;
                     if(_loc7_ != _loc8_)
                     {
                        _loc10_ = _loc7_;
                     }
                     if(_loc10_ != 0)
                     {
                        var _temp_41:* = li32(_loc10_ + 20);
                        _loc5_ = (_loc13_ = li32(_loc10_ + 16)) + _temp_41;
                        if(_loc5_ == _loc3_)
                        {
                           _loc1_ -= 16;
                           si32(_loc10_,_loc1_);
                           sample.MEncrypt.ESP = _loc1_;
                           sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_szad_remove();
                           _loc1_ += 16;
                           _loc1_ -= 16;
                           si32(_loc10_,_loc1_ + 4);
                           si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad,_loc1_);
                           sample.MEncrypt.ESP = _loc1_;
                           sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_ad_remove();
                           _loc1_ += 16;
                           _loc1_ -= 16;
                           si32(_loc9_,_loc1_);
                           sample.MEncrypt.ESP = _loc1_;
                           sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_szad_remove();
                           _loc1_ += 16;
                           _loc5_ = li32(_loc10_ + 16);
                           si32(_loc5_,_loc9_ + 16);
                           var _temp_48:* = li32(_loc9_ + 20);
                           _loc5_ = (_loc5_ = li32(_loc10_ + 20)) + _temp_48;
                           si32(_loc5_,_loc9_ + 20);
                           _loc1_ -= 16;
                           si32(_loc9_,_loc1_);
                           sample.MEncrypt.ESP = _loc1_;
                           sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_szad_insert();
                           _loc1_ += 16;
                           _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
                           si32(_loc5_,_loc10_);
                           si32(_loc10_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
                        }
                     }
                     _loc8_ = 0;
                     _loc7_ = 1;
                     if(_loc9_ != 0)
                     {
                        _loc2_ = li32(_loc9_ + 20);
                        _loc3_ = li32(_loc9_ + 16);
                        _loc7_ = 0;
                        _loc8_ = _loc9_;
                     }
                     break;
                  }
                  _loc9_ = sample.MEncrypt.ram.length;
                  if(_loc9_ == -1)
                  {
                     si32(12,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                  }
                  si32(_loc9_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_max);
                  _loc5_ = _loc3_ + _loc2_;
                  if(_loc5_ == _loc9_)
                  {
                     if(_loc2_ == 0)
                     {
                        _loc3_ = sample.MEncrypt.ram.length;
                     }
                     else
                     {
                        _loc5_ = 4095 - _loc2_;
                        var _temp_11:* = _loc5_ & -4096;
                        _loc3_ = int(sbrk(_temp_11,4096));
                     }
                     if(_loc3_ == -1)
                     {
                        si32(12,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                     }
                     si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_prev);
                     _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_max);
                     if(_loc3_ == _loc5_)
                     {
                        _loc5_ = _loc3_ - _loc2_;
                        si32(_loc5_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_max);
                        if(_loc7_ == 0)
                        {
                           _loc1_ -= 16;
                           si32(_loc8_,_loc1_);
                           sample.MEncrypt.ESP = _loc1_;
                           sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_szad_remove();
                           _loc1_ += 16;
                           _loc1_ -= 16;
                           si32(_loc8_,_loc1_ + 4);
                           si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad,_loc1_);
                           sample.MEncrypt.ESP = _loc1_;
                           sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_ad_remove();
                           _loc1_ += 16;
                           _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
                           si32(_loc5_,_loc8_);
                           si32(_loc8_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
                        }
                     }
                  }
                  break;
               }
            }
            _loc5_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_mmap_2E_b);
            if(_loc5_ != 0)
            {
               break;
            }
            _loc1_ -= 16;
            si32(_loc2_,_loc1_ + 4);
            si32(_loc3_,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_munmap();
            _loc1_ += 16;
            _loc5_ = sample.MEncrypt.eax;
            if(_loc5_ != -1)
            {
               break;
            }
            var _temp_55:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
            _loc1_ -= 16;
            _loc2_ = _loc14_ - 64;
            si32(_loc2_,_loc1_ + 4);
            si32(_temp_55,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_strerror_r();
            _loc1_ += 16;
            _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___progname);
            _loc9_ = _loc3_ & -4;
            _loc13_ = li32(_loc9_);
            var _temp_61:* = int(_loc13_ + -16843009);
            _loc5_ = (_loc13_ = (_loc13_ &= -2139062144) ^ -2139062144) & _temp_61;
            if(_loc5_ != 0)
            {
               _loc7_ = _loc9_ + 4;
               _loc8_ = 0;
               while(true)
               {
                  _loc10_ = _loc3_ + _loc8_;
                  if((uint(_loc10_)) < uint(_loc7_))
                  {
                     _loc5_ = li8(_loc10_);
                     if(_loc5_ == 0)
                     {
                        break;
                     }
                     _loc8_ += 1;
                     continue;
                  }
               }
               addr0757:
               _loc1_ -= 16;
               si32(_loc8_,_loc1_ + 8);
               si32(_loc3_,_loc1_ + 4);
               si32(2,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
               _loc1_ += 16;
               _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 & -4;
               _loc13_ = li32(_loc9_);
               _loc5_ = _loc13_ + -16843009;
               _loc13_ &= -2139062144;
               _loc13_ = _loc13_ ^ -2139062144;
               _loc5_ = _loc13_ & _loc5_;
               _loc8_ = _loc9_ + 4;
               _loc3_ = 0;
               if(_loc5_ != 0)
               {
                  do
                  {
                     _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc3_;
                     _loc8_ = _loc9_ + 4;
                     if(uint(_loc5_) < uint(_loc8_))
                     {
                        continue;
                     }
                  }
                  while(_loc8_ = _loc9_ + 4, _loc7_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39) <= uint(_loc8_))
                  {
                     _loc7_ = _loc8_;
                  }, _loc5_ = _loc7_ ^ -1, _loc8_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc5_, if((uint(_loc8_)) <= 4294967265)
                  {
                     _loc8_ = -31;
                  }, _loc8_ ^= -1, _loc3_ += 1, _loc3_ != 31);
                  addr08f3:
                  _loc1_ -= 16;
                  si32(_loc8_,_loc1_ + 8);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39,_loc1_ + 4);
                  si32(2,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                  _loc1_ += 16;
                  _loc9_ = _loc2_ & -4;
                  _loc13_ = li32(_loc9_);
                  _loc5_ = _loc13_ + -16843009;
                  _loc13_ &= -2139062144;
                  _loc13_ = _loc13_ ^ -2139062144;
                  _loc5_ = _loc13_ & _loc5_;
                  if(_loc5_ != 0)
                  {
                     _loc8_ = _loc9_ + 4;
                     _loc7_ = 0;
                     while(true)
                     {
                        _loc3_ = _loc2_ + _loc7_;
                        if(uint(_loc3_) < uint(_loc8_))
                        {
                           _loc5_ = li8(_loc3_);
                           if(_loc5_ == 0)
                           {
                              break;
                           }
                           _loc7_ += 1;
                           continue;
                        }
                     }
                     addr0a41:
                     _loc1_ -= 16;
                     si32(_loc7_,_loc1_ + 8);
                     si32(_loc2_,_loc1_ + 4);
                     si32(2,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                     _loc1_ += 16;
                     _loc2_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 & -4;
                     _loc13_ = li32(_loc2_);
                     _loc5_ = _loc13_ + -16843009;
                     _loc13_ &= -2139062144;
                     _loc13_ = _loc13_ ^ -2139062144;
                     _loc5_ = _loc13_ & _loc5_;
                     _loc9_ = _loc2_ + 4;
                     _loc3_ = 0;
                     if(_loc5_ != 0)
                     {
                        do
                        {
                           _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc3_;
                           _loc9_ = _loc2_ + 4;
                           if(uint(_loc5_) < uint(_loc9_))
                           {
                              continue;
                           }
                        }
                        while(_loc9_ = _loc2_ + 4, _loc8_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545) <= uint(_loc9_))
                        {
                           _loc8_ = _loc9_;
                        }, _loc5_ = _loc8_ ^ -1, _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc5_, if(_loc9_ != -1)
                        {
                           _loc9_ = -2;
                        }, _loc9_ ^= -1, _loc3_ += 1, _loc3_ != 2);
                        addr0bd8:
                        _loc1_ -= 16;
                        si32(_loc9_,_loc1_ + 8);
                        si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545,_loc1_ + 4);
                        si32(2,_loc1_);
                        sample.MEncrypt.ESP = _loc1_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                        _loc1_ += 16;
                        _loc5_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_abort_2E_b);
                        if(_loc5_ == 1)
                        {
                           sample.MEncrypt.ESP = _loc1_;
                           sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_abort();
                        }
                        break;
                     }
                     while(true)
                     {
                        _loc2_ = li32(_loc9_);
                        _loc5_ = _loc2_ + -16843009;
                        _loc13_ = _loc2_ & -2139062144;
                        _loc13_ = _loc13_ ^ -2139062144;
                        _loc5_ = _loc13_ & _loc5_;
                        if(_loc5_ != 0)
                        {
                           _loc5_ = _loc2_ & 0xFF;
                           if(_loc5_ == 0)
                           {
                              _loc9_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545;
                              break;
                           }
                           _loc5_ = li8(_loc9_ + 1);
                           if(_loc5_ == 0)
                           {
                              var _temp_93:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                              _loc9_ += _temp_93;
                              break;
                           }
                           _loc5_ = li8(_loc9_ + 2);
                           if(_loc5_ == 0)
                           {
                              var _temp_95:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                              _loc9_ += _temp_95;
                              break;
                           }
                           _loc5_ = li8(_loc9_ + 3);
                           if(_loc5_ == 0)
                           {
                              var _temp_97:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                              _loc9_ += _temp_97;
                              break;
                           }
                        }
                        _loc9_ += 4;
                     }
                     §§goto(addr0bd8);
                  }
                  _loc3_ = _loc9_ + 4;
                  while(true)
                  {
                     _loc9_ = li32(_loc3_);
                     _loc5_ = _loc9_ + -16843009;
                     _loc13_ = _loc9_ & -2139062144;
                     _loc13_ = _loc13_ ^ -2139062144;
                     _loc5_ = _loc13_ & _loc5_;
                     if(_loc5_ != 0)
                     {
                        _loc5_ = _loc9_ & 0xFF;
                        if(_loc5_ == 0)
                        {
                           _loc7_ = _loc3_ - _loc2_;
                           break;
                        }
                        _loc5_ = li8(_loc3_ + 1);
                        if(_loc5_ == 0)
                        {
                           _loc5_ = 1 - _loc2_;
                           _loc7_ = _loc5_ + _loc3_;
                           break;
                        }
                        _loc5_ = li8(_loc3_ + 2);
                        if(_loc5_ == 0)
                        {
                           _loc5_ = 2 - _loc2_;
                           _loc7_ = _loc5_ + _loc3_;
                           break;
                        }
                        _loc5_ = li8(_loc3_ + 3);
                        if(_loc5_ == 0)
                        {
                           _loc5_ = 3 - _loc2_;
                           _loc7_ = _loc5_ + _loc3_;
                           break;
                        }
                     }
                     _loc3_ += 4;
                  }
                  §§goto(addr0a41);
               }
               while(true)
               {
                  _loc3_ = li32(_loc8_);
                  _loc5_ = _loc3_ + -16843009;
                  _loc13_ = _loc3_ & -2139062144;
                  _loc13_ = _loc13_ ^ -2139062144;
                  _loc5_ = _loc13_ & _loc5_;
                  if(_loc5_ != 0)
                  {
                     _loc5_ = _loc3_ & 0xFF;
                     if(_loc5_ == 0)
                     {
                        _loc8_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39;
                        break;
                     }
                     _loc5_ = li8(_loc8_ + 1);
                     if(_loc5_ == 0)
                     {
                        var _temp_114:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                        _loc8_ += _temp_114;
                        break;
                     }
                     _loc5_ = li8(_loc8_ + 2);
                     if(_loc5_ == 0)
                     {
                        var _temp_116:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                        _loc8_ += _temp_116;
                        break;
                     }
                     _loc5_ = li8(_loc8_ + 3);
                     if(_loc5_ == 0)
                     {
                        var _temp_118:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                        _loc8_ += _temp_118;
                        break;
                     }
                  }
                  _loc8_ += 4;
               }
               §§goto(addr08f3);
            }
            _loc8_ = _loc9_ + 4;
            while(true)
            {
               _loc9_ = li32(_loc8_);
               _loc5_ = _loc9_ + -16843009;
               _loc13_ = _loc9_ & -2139062144;
               _loc13_ = _loc13_ ^ -2139062144;
               _loc5_ = _loc13_ & _loc5_;
               if(_loc5_ != 0)
               {
                  _loc5_ = _loc9_ & 0xFF;
                  if(_loc5_ == 0)
                  {
                     _loc8_ -= _loc3_;
                     break;
                  }
                  _loc5_ = li8(_loc8_ + 1);
                  if(_loc5_ == 0)
                  {
                     _loc5_ = 1 - _loc3_;
                     _loc8_ = _loc5_ + _loc8_;
                     break;
                  }
                  _loc5_ = li8(_loc8_ + 2);
                  if(_loc5_ == 0)
                  {
                     _loc5_ = 2 - _loc3_;
                     _loc8_ = _loc5_ + _loc8_;
                     break;
                  }
                  _loc5_ = li8(_loc8_ + 3);
                  if(_loc5_ == 0)
                  {
                     _loc5_ = 3 - _loc3_;
                     _loc8_ = _loc5_ + _loc8_;
                     break;
                  }
               }
               _loc8_ += 4;
            }
            §§goto(addr0757);
         }
      }
      else
      {
         _loc5_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_mmap_2E_b);
         if(_loc5_ == 0)
         {
            §§goto(addr05c7);
         }
      }
      _loc1_ = _loc14_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

