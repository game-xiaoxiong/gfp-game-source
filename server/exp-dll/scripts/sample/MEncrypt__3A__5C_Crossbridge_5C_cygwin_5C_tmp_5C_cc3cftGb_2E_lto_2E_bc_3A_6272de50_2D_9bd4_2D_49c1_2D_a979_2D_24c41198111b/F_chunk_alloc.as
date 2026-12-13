package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.Fmemset;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.ram;
   
   public function F_chunk_alloc() : void
   {
      var _temp_1:* = this;
      var _loc14_:int = 0;
      var _loc2_:int = 0;
      var _loc12_:int = 0;
      var _loc11_:int = 0;
      var _loc7_:int = 0;
      var _loc13_:int = 0;
      var _loc6_:int = 0;
      var _loc3_:int = 0;
      var _loc9_:int = 0;
      var _loc5_:int = 0;
      var _loc8_:int = 0;
      var _loc4_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc14_ = _loc1_;
      _loc1_ -= 64;
      _loc2_ = li32(_loc14_);
      _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_mmap_2E_b);
      loop43:
      while(true)
      {
         if(_loc3_ == 0)
         {
            _loc1_ -= 16;
            si32(_loc2_,_loc1_ + 4);
            _loc5_ = 0;
            si32(_loc5_,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_pages_map();
            _loc1_ += 16;
            _loc7_ = sample.MEncrypt.eax;
            if(_loc7_ != 0)
            {
               _loc8_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask) & _loc7_;
               if(_loc8_ != 0)
               {
                  var _temp_5:* = int(li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize) - _loc8_);
                  _loc1_ -= 16;
                  si32(_temp_5,_loc1_ + 4);
                  si32(int(_loc7_ + _loc2_),_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_pages_map();
                  _loc1_ += 16;
                  loop44:
                  while(true)
                  {
                     while(true)
                     {
                        if(sample.MEncrypt.eax == 0)
                        {
                           _loc1_ -= 16;
                           si32(_loc2_,_loc1_ + 4);
                           si32(_loc7_,_loc1_);
                           sample.MEncrypt.ESP = _loc1_;
                           sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_munmap();
                           _loc1_ += 16;
                           if(sample.MEncrypt.eax == -1)
                           {
                              var _temp_9:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                              _loc1_ -= 16;
                              _loc7_ = _loc14_ - 64;
                              si32(_loc7_,_loc1_ + 4);
                              si32(_temp_9,_loc1_);
                              sample.MEncrypt.ESP = _loc1_;
                              sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_strerror_r();
                              _loc1_ += 16;
                              _loc8_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___progname);
                              _loc9_ = _loc8_ & -4;
                              var _loc10_:int = li32(_loc9_);
                              var _temp_16:* = int(_loc10_ + -16843009);
                              if(((_loc10_ = (_loc10_ &= -2139062144) ^ -2139062144) & _temp_16) != 0)
                              {
                                 _loc5_ = _loc9_ + 4;
                                 _loc11_ = 0;
                                 while(true)
                                 {
                                    _loc12_ = _loc8_ + _loc11_;
                                    if((uint(_loc12_)) < uint(_loc5_))
                                    {
                                       if(li8(_loc12_) == 0)
                                       {
                                          break;
                                       }
                                       _loc11_ += 1;
                                       continue;
                                    }
                                 }
                                 addr024b:
                                 _loc1_ -= 16;
                                 si32(_loc11_,_loc1_ + 8);
                                 si32(_loc8_,_loc1_ + 4);
                                 si32(2,_loc1_);
                                 sample.MEncrypt.ESP = _loc1_;
                                 sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                 _loc1_ += 16;
                                 _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 & -4;
                                 _loc10_ = li32(_loc11_);
                                 _loc3_ = _loc10_ + -16843009;
                                 _loc10_ &= -2139062144;
                                 _loc10_ = _loc10_ ^ -2139062144;
                                 _loc3_ = _loc10_ & _loc3_;
                                 _loc9_ = _loc11_ + 4;
                                 _loc8_ = 0;
                                 if(_loc3_ != 0)
                                 {
                                    do
                                    {
                                       _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc8_;
                                       _loc9_ = _loc11_ + 4;
                                       if(uint(_loc3_) < uint(_loc9_))
                                       {
                                          continue;
                                       }
                                    }
                                    while(_loc5_ = _loc11_ + 4, _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39) <= uint(_loc5_))
                                    {
                                       _loc9_ = _loc5_;
                                    }, _loc3_ = _loc9_ ^ -1, _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc3_, if((uint(_loc9_)) <= 4294967265)
                                    {
                                       _loc9_ = -31;
                                    }, _loc9_ ^= -1, _loc8_ += 1, _loc8_ != 31);
                                    addr03d8:
                                    _loc1_ -= 16;
                                    si32(_loc9_,_loc1_ + 8);
                                    si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39,_loc1_ + 4);
                                    si32(2,_loc1_);
                                    sample.MEncrypt.ESP = _loc1_;
                                    sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                    _loc1_ += 16;
                                    _loc11_ = _loc7_ & -4;
                                    _loc10_ = li32(_loc11_);
                                    _loc3_ = _loc10_ + -16843009;
                                    _loc10_ &= -2139062144;
                                    _loc10_ = _loc10_ ^ -2139062144;
                                    _loc3_ = _loc10_ & _loc3_;
                                    if(_loc3_ != 0)
                                    {
                                       _loc9_ = _loc11_ + 4;
                                       _loc8_ = 0;
                                       while(true)
                                       {
                                          _loc5_ = _loc7_ + _loc8_;
                                          if((uint(_loc5_)) < uint(_loc9_))
                                          {
                                             if(li8(_loc5_) == 0)
                                             {
                                                break;
                                             }
                                             _loc8_ += 1;
                                             continue;
                                          }
                                       }
                                       addr051b:
                                       _loc1_ -= 16;
                                       si32(_loc8_,_loc1_ + 8);
                                       si32(_loc7_,_loc1_ + 4);
                                       si32(2,_loc1_);
                                       sample.MEncrypt.ESP = _loc1_;
                                       sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                       _loc1_ += 16;
                                       _loc7_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 & -4;
                                       _loc10_ = li32(_loc7_);
                                       _loc3_ = _loc10_ + -16843009;
                                       _loc10_ &= -2139062144;
                                       _loc10_ = _loc10_ ^ -2139062144;
                                       _loc3_ = _loc10_ & _loc3_;
                                       _loc11_ = _loc7_ + 4;
                                       _loc8_ = 0;
                                       if(_loc3_ != 0)
                                       {
                                          do
                                          {
                                             _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc8_;
                                             _loc11_ = _loc7_ + 4;
                                             if(uint(_loc3_) < uint(_loc11_))
                                             {
                                                continue;
                                             }
                                          }
                                          while(_loc9_ = _loc7_ + 4, _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545) <= uint(_loc9_))
                                          {
                                             _loc11_ = _loc9_;
                                          }, _loc3_ = _loc11_ ^ -1, _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc3_, if(_loc11_ != -1)
                                          {
                                             _loc11_ = -2;
                                          }, _loc11_ ^= -1, _loc8_ += 1, _loc8_ != 2);
                                          addr06a7:
                                          _loc1_ -= 16;
                                          si32(_loc11_,_loc1_ + 8);
                                          si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545,_loc1_ + 4);
                                          si32(2,_loc1_);
                                          sample.MEncrypt.ESP = _loc1_;
                                          sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                          _loc1_ += 16;
                                          _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_abort_2E_b);
                                          if(_loc3_ == 1)
                                          {
                                             sample.MEncrypt.ESP = _loc1_;
                                             sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_abort();
                                          }
                                          addr06f4:
                                          _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize);
                                          _loc7_ = _loc3_ + _loc2_;
                                          if((uint(_loc7_)) <= uint(_loc2_))
                                          {
                                             break;
                                          }
                                          _loc1_ -= 16;
                                          si32(_loc7_,_loc1_ + 4);
                                          _loc8_ = 0;
                                          si32(_loc8_,_loc1_);
                                          sample.MEncrypt.ESP = _loc1_;
                                          sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_pages_map();
                                          _loc1_ += 16;
                                          _loc7_ = sample.MEncrypt.eax;
                                          if(_loc7_ == 0)
                                          {
                                             break;
                                          }
                                          _loc11_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask) & _loc7_;
                                          if(_loc11_ != 0)
                                          {
                                             var _temp_44:* = int(li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize) - _loc11_);
                                             _loc1_ -= 16;
                                             si32(_temp_44,_loc1_ + 4);
                                             si32(_loc7_,_loc1_);
                                             sample.MEncrypt.ESP = _loc1_;
                                             sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_munmap();
                                             _loc1_ += 16;
                                             if(sample.MEncrypt.eax == -1)
                                             {
                                                var _temp_47:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                                                _loc1_ -= 16;
                                                _loc9_ = _loc14_ - 64;
                                                si32(_loc9_,_loc1_ + 4);
                                                si32(_temp_47,_loc1_);
                                                sample.MEncrypt.ESP = _loc1_;
                                                sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_strerror_r();
                                                _loc1_ += 16;
                                                _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___progname);
                                                _loc13_ = _loc5_ & -4;
                                                _loc10_ = li32(_loc13_);
                                                var _temp_54:* = int(_loc10_ + -16843009);
                                                if(((_loc10_ = (_loc10_ &= -2139062144) ^ -2139062144) & _temp_54) != 0)
                                                {
                                                   _loc6_ = _loc13_ + 4;
                                                   _loc4_ = 0;
                                                   while(true)
                                                   {
                                                      _loc12_ = _loc5_ + _loc4_;
                                                      if((uint(_loc12_)) < uint(_loc6_))
                                                      {
                                                         if(li8(_loc12_) == 0)
                                                         {
                                                            break;
                                                         }
                                                         _loc4_ += 1;
                                                         continue;
                                                      }
                                                   }
                                                   addr08d1:
                                                   _loc1_ -= 16;
                                                   si32(_loc4_,_loc1_ + 8);
                                                   si32(_loc5_,_loc1_ + 4);
                                                   si32(2,_loc1_);
                                                   sample.MEncrypt.ESP = _loc1_;
                                                   sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                   _loc1_ += 16;
                                                   _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 & -4;
                                                   _loc10_ = li32(_loc5_);
                                                   _loc3_ = _loc10_ + -16843009;
                                                   _loc10_ &= -2139062144;
                                                   _loc10_ = _loc10_ ^ -2139062144;
                                                   _loc3_ = _loc10_ & _loc3_;
                                                   _loc6_ = _loc5_ + 4;
                                                   _loc12_ = 0;
                                                   if(_loc3_ != 0)
                                                   {
                                                      do
                                                      {
                                                         _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc12_;
                                                         _loc6_ = _loc5_ + 4;
                                                         if(uint(_loc3_) < uint(_loc6_))
                                                         {
                                                            continue;
                                                         }
                                                      }
                                                      while(_loc13_ = _loc5_ + 4, _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39) <= uint(_loc13_))
                                                      {
                                                         _loc6_ = _loc13_;
                                                      }, _loc3_ = _loc6_ ^ -1, _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc3_, if((uint(_loc6_)) <= 4294967265)
                                                      {
                                                         _loc6_ = -31;
                                                      }, _loc6_ ^= -1, _loc12_ += 1, _loc12_ != 31);
                                                      addr0a5e:
                                                      _loc1_ -= 16;
                                                      si32(_loc6_,_loc1_ + 8);
                                                      si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39,_loc1_ + 4);
                                                      si32(2,_loc1_);
                                                      sample.MEncrypt.ESP = _loc1_;
                                                      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                      _loc1_ += 16;
                                                      _loc6_ = _loc9_ & -4;
                                                      _loc10_ = li32(_loc6_);
                                                      _loc3_ = _loc10_ + -16843009;
                                                      _loc10_ &= -2139062144;
                                                      _loc10_ = _loc10_ ^ -2139062144;
                                                      _loc3_ = _loc10_ & _loc3_;
                                                      if(_loc3_ != 0)
                                                      {
                                                         _loc12_ = _loc6_ + 4;
                                                         _loc5_ = 0;
                                                         while(true)
                                                         {
                                                            _loc13_ = _loc9_ + _loc5_;
                                                            if((uint(_loc13_)) < uint(_loc12_))
                                                            {
                                                               if(li8(_loc13_) == 0)
                                                               {
                                                                  break;
                                                               }
                                                               _loc5_ += 1;
                                                               continue;
                                                            }
                                                         }
                                                         addr0ba1:
                                                         _loc1_ -= 16;
                                                         si32(_loc5_,_loc1_ + 8);
                                                         si32(_loc9_,_loc1_ + 4);
                                                         si32(2,_loc1_);
                                                         sample.MEncrypt.ESP = _loc1_;
                                                         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                         _loc1_ += 16;
                                                         _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 & -4;
                                                         _loc10_ = li32(_loc5_);
                                                         _loc3_ = _loc10_ + -16843009;
                                                         _loc10_ &= -2139062144;
                                                         _loc10_ = _loc10_ ^ -2139062144;
                                                         _loc3_ = _loc10_ & _loc3_;
                                                         _loc12_ = _loc5_ + 4;
                                                         _loc9_ = 0;
                                                         if(_loc3_ != 0)
                                                         {
                                                            do
                                                            {
                                                               _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc9_;
                                                               _loc12_ = _loc5_ + 4;
                                                               if(uint(_loc3_) < uint(_loc12_))
                                                               {
                                                                  continue;
                                                               }
                                                            }
                                                            while(_loc6_ = _loc5_ + 4, _loc12_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545) <= uint(_loc6_))
                                                            {
                                                               _loc12_ = _loc6_;
                                                            }, _loc3_ = _loc12_ ^ -1, _loc12_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc3_, if(_loc12_ != -1)
                                                            {
                                                               _loc12_ = -2;
                                                            }, _loc12_ ^= -1, _loc9_ += 1, _loc9_ != 2);
                                                            addr0d2d:
                                                            _loc1_ -= 16;
                                                            si32(_loc12_,_loc1_ + 8);
                                                            si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545,_loc1_ + 4);
                                                            si32(2,_loc1_);
                                                            sample.MEncrypt.ESP = _loc1_;
                                                            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                            _loc1_ += 16;
                                                            _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_abort_2E_b);
                                                            if(_loc3_ == 1)
                                                            {
                                                               sample.MEncrypt.ESP = _loc1_;
                                                               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_abort();
                                                            }
                                                            addr0d7a:
                                                            _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize);
                                                            _loc1_ -= 16;
                                                            si32(_loc11_,_loc1_ + 4);
                                                            _loc3_ -= _loc11_;
                                                            _loc7_ = _loc3_ + _loc7_;
                                                            _loc3_ = _loc7_ + _loc2_;
                                                            si32(_loc3_,_loc1_);
                                                            sample.MEncrypt.ESP = _loc1_;
                                                            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_munmap();
                                                            _loc1_ += 16;
                                                            _loc3_ = sample.MEncrypt.eax;
                                                            if(_loc3_ != -1)
                                                            {
                                                               break loop44;
                                                            }
                                                            var _temp_81:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                                                            _loc1_ -= 16;
                                                            _loc11_ = _loc14_ - 64;
                                                            si32(_loc11_,_loc1_ + 4);
                                                            si32(_temp_81,_loc1_);
                                                            sample.MEncrypt.ESP = _loc1_;
                                                            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_strerror_r();
                                                            _loc1_ += 16;
                                                            _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___progname);
                                                            _loc5_ = _loc9_ & -4;
                                                            _loc10_ = li32(_loc5_);
                                                            var _temp_88:* = int(_loc10_ + -16843009);
                                                            if(((_loc10_ = (_loc10_ &= -2139062144) ^ -2139062144) & _temp_88) != 0)
                                                            {
                                                               _loc12_ = _loc5_ + 4;
                                                               while(true)
                                                               {
                                                                  _loc6_ = _loc9_ + _loc8_;
                                                                  if((uint(_loc6_)) < uint(_loc12_))
                                                                  {
                                                                     if(li8(_loc6_) == 0)
                                                                     {
                                                                        break;
                                                                     }
                                                                     _loc8_ += 1;
                                                                     continue;
                                                                  }
                                                               }
                                                               addr0f07:
                                                               _loc1_ -= 16;
                                                               si32(_loc8_,_loc1_ + 8);
                                                               si32(_loc9_,_loc1_ + 4);
                                                               si32(2,_loc1_);
                                                               sample.MEncrypt.ESP = _loc1_;
                                                               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                               _loc1_ += 16;
                                                               _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 & -4;
                                                               _loc10_ = li32(_loc9_);
                                                               _loc3_ = _loc10_ + -16843009;
                                                               _loc10_ &= -2139062144;
                                                               _loc10_ = _loc10_ ^ -2139062144;
                                                               _loc3_ = _loc10_ & _loc3_;
                                                               _loc5_ = _loc9_ + 4;
                                                               _loc8_ = 0;
                                                               if(_loc3_ != 0)
                                                               {
                                                                  do
                                                                  {
                                                                     _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc8_;
                                                                     _loc5_ = _loc9_ + 4;
                                                                     if(uint(_loc3_) < uint(_loc5_))
                                                                     {
                                                                        continue;
                                                                     }
                                                                  }
                                                                  while(_loc5_ = _loc9_ + 4, _loc12_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39) <= uint(_loc5_))
                                                                  {
                                                                     _loc12_ = _loc5_;
                                                                  }, _loc3_ = _loc12_ ^ -1, _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc3_, if((uint(_loc5_)) <= 4294967265)
                                                                  {
                                                                     _loc5_ = -31;
                                                                  }, _loc5_ ^= -1, _loc8_ += 1, _loc8_ != 31);
                                                                  addr1094:
                                                                  _loc1_ -= 16;
                                                                  si32(_loc5_,_loc1_ + 8);
                                                                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39,_loc1_ + 4);
                                                                  si32(2,_loc1_);
                                                                  sample.MEncrypt.ESP = _loc1_;
                                                                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                                  _loc1_ += 16;
                                                                  _loc9_ = _loc11_ & -4;
                                                                  _loc10_ = li32(_loc9_);
                                                                  _loc3_ = _loc10_ + -16843009;
                                                                  _loc10_ &= -2139062144;
                                                                  _loc10_ = _loc10_ ^ -2139062144;
                                                                  _loc3_ = _loc10_ & _loc3_;
                                                                  if(_loc3_ != 0)
                                                                  {
                                                                     _loc5_ = _loc9_ + 4;
                                                                     _loc8_ = 0;
                                                                     while(true)
                                                                     {
                                                                        _loc12_ = _loc11_ + _loc8_;
                                                                        if((uint(_loc12_)) < uint(_loc5_))
                                                                        {
                                                                           if(li8(_loc12_) == 0)
                                                                           {
                                                                              break;
                                                                           }
                                                                           _loc8_ += 1;
                                                                           continue;
                                                                        }
                                                                     }
                                                                     addr11d7:
                                                                     _loc1_ -= 16;
                                                                     si32(_loc8_,_loc1_ + 8);
                                                                     si32(_loc11_,_loc1_ + 4);
                                                                     si32(2,_loc1_);
                                                                     sample.MEncrypt.ESP = _loc1_;
                                                                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                                     _loc1_ += 16;
                                                                     _loc8_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 & -4;
                                                                     _loc10_ = li32(_loc8_);
                                                                     _loc3_ = _loc10_ + -16843009;
                                                                     _loc10_ &= -2139062144;
                                                                     _loc10_ = _loc10_ ^ -2139062144;
                                                                     _loc3_ = _loc10_ & _loc3_;
                                                                     _loc9_ = _loc8_ + 4;
                                                                     _loc11_ = 0;
                                                                     if(_loc3_ != 0)
                                                                     {
                                                                        do
                                                                        {
                                                                           _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc11_;
                                                                           _loc9_ = _loc8_ + 4;
                                                                           if(uint(_loc3_) < uint(_loc9_))
                                                                           {
                                                                              continue;
                                                                           }
                                                                        }
                                                                        while(_loc5_ = _loc8_ + 4, _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545) <= uint(_loc5_))
                                                                        {
                                                                           _loc9_ = _loc5_;
                                                                        }, _loc3_ = _loc9_ ^ -1, _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc3_, if(_loc9_ != -1)
                                                                        {
                                                                           _loc9_ = -2;
                                                                        }, _loc9_ ^= -1, _loc11_ += 1, _loc11_ != 2);
                                                                        addr1363:
                                                                        _loc1_ -= 16;
                                                                        si32(_loc9_,_loc1_ + 8);
                                                                        si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545,_loc1_ + 4);
                                                                        si32(2,_loc1_);
                                                                        sample.MEncrypt.ESP = _loc1_;
                                                                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                                        _loc1_ += 16;
                                                                        _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_abort_2E_b);
                                                                        if(_loc3_ != 1)
                                                                        {
                                                                           break loop44;
                                                                        }
                                                                        sample.MEncrypt.ESP = _loc1_;
                                                                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_abort();
                                                                        addr13b0:
                                                                        _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize);
                                                                        _loc1_ -= 16;
                                                                        si32(_loc3_,_loc1_ + 4);
                                                                        _loc3_ = _loc7_ + _loc2_;
                                                                        si32(_loc3_,_loc1_);
                                                                        sample.MEncrypt.ESP = _loc1_;
                                                                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_munmap();
                                                                        _loc1_ += 16;
                                                                        _loc3_ = sample.MEncrypt.eax;
                                                                        if(_loc3_ != -1)
                                                                        {
                                                                           break loop44;
                                                                        }
                                                                        var _temp_114:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                                                                        _loc1_ -= 16;
                                                                        _loc8_ = _loc14_ - 64;
                                                                        si32(_loc8_,_loc1_ + 4);
                                                                        si32(_temp_114,_loc1_);
                                                                        sample.MEncrypt.ESP = _loc1_;
                                                                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_strerror_r();
                                                                        _loc1_ += 16;
                                                                        _loc11_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___progname);
                                                                        _loc6_ = _loc11_ & -4;
                                                                        _loc10_ = li32(_loc6_);
                                                                        var _temp_121:* = int(_loc10_ + -16843009);
                                                                        if(((_loc10_ = (_loc10_ &= -2139062144) ^ -2139062144) & _temp_121) != 0)
                                                                        {
                                                                           _loc9_ = _loc6_ + 4;
                                                                           _loc12_ = 0;
                                                                           while(true)
                                                                           {
                                                                              _loc5_ = _loc11_ + _loc12_;
                                                                              if((uint(_loc5_)) < uint(_loc9_))
                                                                              {
                                                                                 if(li8(_loc5_) == 0)
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 _loc12_ += 1;
                                                                                 continue;
                                                                              }
                                                                           }
                                                                           addr1534:
                                                                           _loc1_ -= 16;
                                                                           si32(_loc12_,_loc1_ + 8);
                                                                           si32(_loc11_,_loc1_ + 4);
                                                                           si32(2,_loc1_);
                                                                           sample.MEncrypt.ESP = _loc1_;
                                                                           sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                                           _loc1_ += 16;
                                                                           _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 & -4;
                                                                           _loc10_ = li32(_loc11_);
                                                                           _loc3_ = _loc10_ + -16843009;
                                                                           _loc10_ &= -2139062144;
                                                                           _loc10_ = _loc10_ ^ -2139062144;
                                                                           _loc3_ = _loc10_ & _loc3_;
                                                                           _loc5_ = _loc11_ + 4;
                                                                           _loc9_ = 0;
                                                                           if(_loc3_ != 0)
                                                                           {
                                                                              do
                                                                              {
                                                                                 _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc9_;
                                                                                 _loc5_ = _loc11_ + 4;
                                                                                 if(uint(_loc3_) < uint(_loc5_))
                                                                                 {
                                                                                    continue;
                                                                                 }
                                                                              }
                                                                              while(_loc5_ = _loc11_ + 4, _loc12_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39) <= uint(_loc5_))
                                                                              {
                                                                                 _loc12_ = _loc5_;
                                                                              }, _loc3_ = _loc12_ ^ -1, _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc3_, if((uint(_loc5_)) <= 4294967265)
                                                                              {
                                                                                 _loc5_ = -31;
                                                                              }, _loc5_ ^= -1, _loc9_ += 1, _loc9_ != 31);
                                                                              addr16c1:
                                                                              _loc1_ -= 16;
                                                                              si32(_loc5_,_loc1_ + 8);
                                                                              si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39,_loc1_ + 4);
                                                                              si32(2,_loc1_);
                                                                              sample.MEncrypt.ESP = _loc1_;
                                                                              sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                                              _loc1_ += 16;
                                                                              _loc12_ = _loc8_ & -4;
                                                                              _loc10_ = li32(_loc12_);
                                                                              _loc3_ = _loc10_ + -16843009;
                                                                              _loc10_ &= -2139062144;
                                                                              _loc10_ = _loc10_ ^ -2139062144;
                                                                              _loc3_ = _loc10_ & _loc3_;
                                                                              if(_loc3_ != 0)
                                                                              {
                                                                                 _loc5_ = _loc12_ + 4;
                                                                                 _loc9_ = 0;
                                                                                 while(true)
                                                                                 {
                                                                                    _loc11_ = _loc8_ + _loc9_;
                                                                                    if((uint(_loc11_)) < uint(_loc5_))
                                                                                    {
                                                                                       if(li8(_loc11_) == 0)
                                                                                       {
                                                                                          break;
                                                                                       }
                                                                                       _loc9_ += 1;
                                                                                       continue;
                                                                                    }
                                                                                 }
                                                                                 addr1804:
                                                                                 _loc1_ -= 16;
                                                                                 si32(_loc9_,_loc1_ + 8);
                                                                                 si32(_loc8_,_loc1_ + 4);
                                                                                 si32(2,_loc1_);
                                                                                 sample.MEncrypt.ESP = _loc1_;
                                                                                 sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                                                 _loc1_ += 16;
                                                                                 _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 & -4;
                                                                                 _loc10_ = li32(_loc11_);
                                                                                 _loc3_ = _loc10_ + -16843009;
                                                                                 _loc10_ &= -2139062144;
                                                                                 _loc10_ = _loc10_ ^ -2139062144;
                                                                                 _loc3_ = _loc10_ & _loc3_;
                                                                                 _loc9_ = _loc11_ + 4;
                                                                                 _loc8_ = 0;
                                                                                 if(_loc3_ != 0)
                                                                                 {
                                                                                    do
                                                                                    {
                                                                                       _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc8_;
                                                                                       _loc9_ = _loc11_ + 4;
                                                                                       if(uint(_loc3_) < uint(_loc9_))
                                                                                       {
                                                                                          continue;
                                                                                       }
                                                                                    }
                                                                                    while(_loc5_ = _loc11_ + 4, _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545) <= uint(_loc5_))
                                                                                    {
                                                                                       _loc9_ = _loc5_;
                                                                                    }, _loc3_ = _loc9_ ^ -1, _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc3_, if(_loc9_ != -1)
                                                                                    {
                                                                                       _loc9_ = -2;
                                                                                    }, _loc9_ ^= -1, _loc8_ += 1, _loc8_ != 2);
                                                                                    addr1990:
                                                                                    _loc1_ -= 16;
                                                                                    si32(_loc9_,_loc1_ + 8);
                                                                                    si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545,_loc1_ + 4);
                                                                                    si32(2,_loc1_);
                                                                                    sample.MEncrypt.ESP = _loc1_;
                                                                                    sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                                                    _loc1_ += 16;
                                                                                    _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_abort_2E_b);
                                                                                    if(_loc3_ != 1)
                                                                                    {
                                                                                       break loop44;
                                                                                    }
                                                                                    sample.MEncrypt.ESP = _loc1_;
                                                                                    sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_abort();
                                                                                    addr19dd:
                                                                                    _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize);
                                                                                    _loc3_ -= _loc8_;
                                                                                    _loc1_ -= 16;
                                                                                    si32(_loc3_,_loc1_ + 4);
                                                                                    si32(_loc7_,_loc1_);
                                                                                    sample.MEncrypt.ESP = _loc1_;
                                                                                    sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_munmap();
                                                                                    _loc1_ += 16;
                                                                                    _loc3_ = sample.MEncrypt.eax;
                                                                                    if(_loc3_ == -1)
                                                                                    {
                                                                                       var _temp_147:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                                                                                       _loc1_ -= 16;
                                                                                       _loc11_ = _loc14_ - 64;
                                                                                       si32(_loc11_,_loc1_ + 4);
                                                                                       si32(_temp_147,_loc1_);
                                                                                       sample.MEncrypt.ESP = _loc1_;
                                                                                       sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_strerror_r();
                                                                                       _loc1_ += 16;
                                                                                       _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___progname);
                                                                                       _loc13_ = _loc9_ & -4;
                                                                                       _loc10_ = li32(_loc13_);
                                                                                       var _temp_154:* = int(_loc10_ + -16843009);
                                                                                       if(((_loc10_ = (_loc10_ &= -2139062144) ^ -2139062144) & _temp_154) != 0)
                                                                                       {
                                                                                          _loc6_ = _loc13_ + 4;
                                                                                          while(true)
                                                                                          {
                                                                                             _loc12_ = _loc9_ + _loc5_;
                                                                                             if((uint(_loc12_)) < uint(_loc6_))
                                                                                             {
                                                                                                if(li8(_loc12_) == 0)
                                                                                                {
                                                                                                   break;
                                                                                                }
                                                                                                _loc5_ += 1;
                                                                                                continue;
                                                                                             }
                                                                                          }
                                                                                          addr1b5e:
                                                                                          _loc1_ -= 16;
                                                                                          si32(_loc5_,_loc1_ + 8);
                                                                                          si32(_loc9_,_loc1_ + 4);
                                                                                          si32(2,_loc1_);
                                                                                          sample.MEncrypt.ESP = _loc1_;
                                                                                          sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                                                          _loc1_ += 16;
                                                                                          _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 & -4;
                                                                                          _loc10_ = li32(_loc9_);
                                                                                          _loc3_ = _loc10_ + -16843009;
                                                                                          _loc10_ &= -2139062144;
                                                                                          _loc10_ = _loc10_ ^ -2139062144;
                                                                                          _loc3_ = _loc10_ & _loc3_;
                                                                                          _loc12_ = _loc9_ + 4;
                                                                                          _loc5_ = 0;
                                                                                          if(_loc3_ != 0)
                                                                                          {
                                                                                             do
                                                                                             {
                                                                                                _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc5_;
                                                                                                _loc12_ = _loc9_ + 4;
                                                                                                if(uint(_loc3_) < uint(_loc12_))
                                                                                                {
                                                                                                   continue;
                                                                                                }
                                                                                             }
                                                                                             while(_loc6_ = _loc9_ + 4, _loc12_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39) <= uint(_loc6_))
                                                                                             {
                                                                                                _loc12_ = _loc6_;
                                                                                             }, _loc3_ = _loc12_ ^ -1, _loc12_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39 + _loc3_, if((uint(_loc12_)) <= 4294967265)
                                                                                             {
                                                                                                _loc12_ = -31;
                                                                                             }, _loc12_ ^= -1, _loc5_ += 1, _loc5_ != 31);
                                                                                             addr1ceb:
                                                                                             _loc1_ -= 16;
                                                                                             si32(_loc12_,_loc1_ + 8);
                                                                                             si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39,_loc1_ + 4);
                                                                                             si32(2,_loc1_);
                                                                                             sample.MEncrypt.ESP = _loc1_;
                                                                                             sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                                                             _loc1_ += 16;
                                                                                             _loc12_ = _loc11_ & -4;
                                                                                             _loc10_ = li32(_loc12_);
                                                                                             _loc3_ = _loc10_ + -16843009;
                                                                                             _loc10_ &= -2139062144;
                                                                                             _loc10_ = _loc10_ ^ -2139062144;
                                                                                             _loc3_ = _loc10_ & _loc3_;
                                                                                             if(_loc3_ != 0)
                                                                                             {
                                                                                                _loc6_ = _loc12_ + 4;
                                                                                                _loc9_ = 0;
                                                                                                while(true)
                                                                                                {
                                                                                                   _loc5_ = _loc11_ + _loc9_;
                                                                                                   if((uint(_loc5_)) < uint(_loc6_))
                                                                                                   {
                                                                                                      if(li8(_loc5_) == 0)
                                                                                                      {
                                                                                                         break;
                                                                                                      }
                                                                                                      _loc9_ += 1;
                                                                                                      continue;
                                                                                                   }
                                                                                                }
                                                                                                addr1e2e:
                                                                                                _loc1_ -= 16;
                                                                                                si32(_loc9_,_loc1_ + 8);
                                                                                                si32(_loc11_,_loc1_ + 4);
                                                                                                si32(2,_loc1_);
                                                                                                sample.MEncrypt.ESP = _loc1_;
                                                                                                sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                                                                _loc1_ += 16;
                                                                                                _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 & -4;
                                                                                                _loc10_ = li32(_loc11_);
                                                                                                _loc3_ = _loc10_ + -16843009;
                                                                                                _loc10_ &= -2139062144;
                                                                                                _loc10_ = _loc10_ ^ -2139062144;
                                                                                                _loc3_ = _loc10_ & _loc3_;
                                                                                                _loc5_ = _loc11_ + 4;
                                                                                                _loc9_ = 0;
                                                                                                if(_loc3_ != 0)
                                                                                                {
                                                                                                   do
                                                                                                   {
                                                                                                      _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc9_;
                                                                                                      _loc5_ = _loc11_ + 4;
                                                                                                      if(uint(_loc3_) < uint(_loc5_))
                                                                                                      {
                                                                                                         continue;
                                                                                                      }
                                                                                                   }
                                                                                                   while(_loc12_ = _loc11_ + 4, _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545) <= uint(_loc12_))
                                                                                                   {
                                                                                                      _loc5_ = _loc12_;
                                                                                                   }, _loc3_ = _loc5_ ^ -1, _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545 + _loc3_, if(_loc5_ != -1)
                                                                                                   {
                                                                                                      _loc5_ = -2;
                                                                                                   }, _loc5_ ^= -1, _loc9_ += 1, _loc9_ != 2);
                                                                                                   addr1fba:
                                                                                                   _loc1_ -= 16;
                                                                                                   si32(_loc5_,_loc1_ + 8);
                                                                                                   si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545,_loc1_ + 4);
                                                                                                   si32(2,_loc1_);
                                                                                                   sample.MEncrypt.ESP = _loc1_;
                                                                                                   sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                                                                   _loc1_ += 16;
                                                                                                   _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_abort_2E_b);
                                                                                                   if(_loc3_ == 1)
                                                                                                   {
                                                                                                      sample.MEncrypt.ESP = _loc1_;
                                                                                                      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_abort();
                                                                                                   }
                                                                                                   addr2007:
                                                                                                   _loc3_ = _loc7_ - _loc8_;
                                                                                                   _loc10_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize);
                                                                                                   _loc7_ = _loc3_ + _loc10_;
                                                                                                   break loop44;
                                                                                                }
                                                                                                while(true)
                                                                                                {
                                                                                                   _loc11_ = li32(_loc5_);
                                                                                                   _loc3_ = _loc11_ + -16843009;
                                                                                                   _loc10_ = _loc11_ & -2139062144;
                                                                                                   _loc10_ = _loc10_ ^ -2139062144;
                                                                                                   _loc3_ = _loc10_ & _loc3_;
                                                                                                   if(_loc3_ != 0)
                                                                                                   {
                                                                                                      if((_loc11_ & 0xFF) == 0)
                                                                                                      {
                                                                                                         _loc5_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545;
                                                                                                         break;
                                                                                                      }
                                                                                                      if(li8(_loc5_ + 1) == 0)
                                                                                                      {
                                                                                                         var _temp_181:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                                                         _loc5_ += _temp_181;
                                                                                                         break;
                                                                                                      }
                                                                                                      if(li8(_loc5_ + 2) == 0)
                                                                                                      {
                                                                                                         var _temp_182:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                                                         _loc5_ += _temp_182;
                                                                                                         break;
                                                                                                      }
                                                                                                      if(li8(_loc5_ + 3) == 0)
                                                                                                      {
                                                                                                         var _temp_183:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                                                         _loc5_ += _temp_183;
                                                                                                         break;
                                                                                                      }
                                                                                                   }
                                                                                                   _loc5_ += 4;
                                                                                                }
                                                                                                §§goto(addr1fba);
                                                                                             }
                                                                                             _loc5_ = _loc12_ + 4;
                                                                                             while(true)
                                                                                             {
                                                                                                _loc9_ = li32(_loc5_);
                                                                                                _loc3_ = _loc9_ + -16843009;
                                                                                                _loc10_ = _loc9_ & -2139062144;
                                                                                                _loc10_ = _loc10_ ^ -2139062144;
                                                                                                _loc3_ = _loc10_ & _loc3_;
                                                                                                if(_loc3_ != 0)
                                                                                                {
                                                                                                   if((_loc9_ & 0xFF) == 0)
                                                                                                   {
                                                                                                      _loc9_ = _loc5_ - _loc11_;
                                                                                                      break;
                                                                                                   }
                                                                                                   if(li8(_loc5_ + 1) == 0)
                                                                                                   {
                                                                                                      _loc9_ = int(1 - _loc11_) + _loc5_;
                                                                                                      break;
                                                                                                   }
                                                                                                   if(li8(_loc5_ + 2) == 0)
                                                                                                   {
                                                                                                      _loc9_ = int(2 - _loc11_) + _loc5_;
                                                                                                      break;
                                                                                                   }
                                                                                                   if(li8(_loc5_ + 3) == 0)
                                                                                                   {
                                                                                                      _loc9_ = int(3 - _loc11_) + _loc5_;
                                                                                                      break;
                                                                                                   }
                                                                                                }
                                                                                                _loc5_ += 4;
                                                                                             }
                                                                                             §§goto(addr1e2e);
                                                                                          }
                                                                                          while(true)
                                                                                          {
                                                                                             _loc9_ = li32(_loc12_);
                                                                                             _loc3_ = _loc9_ + -16843009;
                                                                                             _loc10_ = _loc9_ & -2139062144;
                                                                                             _loc10_ = _loc10_ ^ -2139062144;
                                                                                             _loc3_ = _loc10_ & _loc3_;
                                                                                             if(_loc3_ != 0)
                                                                                             {
                                                                                                if((_loc9_ & 0xFF) == 0)
                                                                                                {
                                                                                                   _loc12_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39;
                                                                                                   break;
                                                                                                }
                                                                                                if(li8(_loc12_ + 1) == 0)
                                                                                                {
                                                                                                   var _temp_190:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                                                                   _loc12_ += _temp_190;
                                                                                                   break;
                                                                                                }
                                                                                                if(li8(_loc12_ + 2) == 0)
                                                                                                {
                                                                                                   var _temp_191:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                                                                   _loc12_ += _temp_191;
                                                                                                   break;
                                                                                                }
                                                                                                if(li8(_loc12_ + 3) == 0)
                                                                                                {
                                                                                                   var _temp_192:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                                                                   _loc12_ += _temp_192;
                                                                                                   break;
                                                                                                }
                                                                                             }
                                                                                             _loc12_ += 4;
                                                                                          }
                                                                                          §§goto(addr1ceb);
                                                                                       }
                                                                                       _loc5_ = _loc13_ + 4;
                                                                                       while(true)
                                                                                       {
                                                                                          _loc12_ = li32(_loc5_);
                                                                                          _loc3_ = _loc12_ + -16843009;
                                                                                          _loc10_ = _loc12_ & -2139062144;
                                                                                          _loc10_ = _loc10_ ^ -2139062144;
                                                                                          _loc3_ = _loc10_ & _loc3_;
                                                                                          if(_loc3_ != 0)
                                                                                          {
                                                                                             if((_loc12_ & 0xFF) == 0)
                                                                                             {
                                                                                                _loc5_ -= _loc9_;
                                                                                                break;
                                                                                             }
                                                                                             if(li8(_loc5_ + 1) == 0)
                                                                                             {
                                                                                                _loc5_ = int(1 - _loc9_) + _loc5_;
                                                                                                break;
                                                                                             }
                                                                                             if(li8(_loc5_ + 2) == 0)
                                                                                             {
                                                                                                _loc5_ = int(2 - _loc9_) + _loc5_;
                                                                                                break;
                                                                                             }
                                                                                             if(li8(_loc5_ + 3) == 0)
                                                                                             {
                                                                                                _loc5_ = int(3 - _loc9_) + _loc5_;
                                                                                                break;
                                                                                             }
                                                                                          }
                                                                                          _loc5_ += 4;
                                                                                       }
                                                                                       §§goto(addr1b5e);
                                                                                    }
                                                                                    §§goto(addr2007);
                                                                                 }
                                                                                 while(true)
                                                                                 {
                                                                                    _loc8_ = li32(_loc9_);
                                                                                    _loc3_ = _loc8_ + -16843009;
                                                                                    _loc10_ = _loc8_ & -2139062144;
                                                                                    _loc10_ = _loc10_ ^ -2139062144;
                                                                                    _loc3_ = _loc10_ & _loc3_;
                                                                                    if(_loc3_ != 0)
                                                                                    {
                                                                                       if((_loc8_ & 0xFF) == 0)
                                                                                       {
                                                                                          _loc9_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545;
                                                                                          break;
                                                                                       }
                                                                                       if(li8(_loc9_ + 1) == 0)
                                                                                       {
                                                                                          var _temp_199:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                                          _loc9_ += _temp_199;
                                                                                          break;
                                                                                       }
                                                                                       if(li8(_loc9_ + 2) == 0)
                                                                                       {
                                                                                          var _temp_200:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                                          _loc9_ += _temp_200;
                                                                                          break;
                                                                                       }
                                                                                       if(li8(_loc9_ + 3) == 0)
                                                                                       {
                                                                                          var _temp_201:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                                          _loc9_ += _temp_201;
                                                                                          break;
                                                                                       }
                                                                                    }
                                                                                    _loc9_ += 4;
                                                                                 }
                                                                                 §§goto(addr1990);
                                                                              }
                                                                              _loc9_ = _loc12_ + 4;
                                                                              while(true)
                                                                              {
                                                                                 _loc11_ = li32(_loc9_);
                                                                                 _loc3_ = _loc11_ + -16843009;
                                                                                 _loc10_ = _loc11_ & -2139062144;
                                                                                 _loc10_ = _loc10_ ^ -2139062144;
                                                                                 _loc3_ = _loc10_ & _loc3_;
                                                                                 if(_loc3_ != 0)
                                                                                 {
                                                                                    if((_loc11_ & 0xFF) == 0)
                                                                                    {
                                                                                       _loc9_ -= _loc8_;
                                                                                       break;
                                                                                    }
                                                                                    if(li8(_loc9_ + 1) == 0)
                                                                                    {
                                                                                       _loc9_ = int(1 - _loc8_) + _loc9_;
                                                                                       break;
                                                                                    }
                                                                                    if(li8(_loc9_ + 2) == 0)
                                                                                    {
                                                                                       _loc9_ = int(2 - _loc8_) + _loc9_;
                                                                                       break;
                                                                                    }
                                                                                    if(li8(_loc9_ + 3) == 0)
                                                                                    {
                                                                                       _loc9_ = int(3 - _loc8_) + _loc9_;
                                                                                       break;
                                                                                    }
                                                                                 }
                                                                                 _loc9_ += 4;
                                                                              }
                                                                              §§goto(addr1804);
                                                                           }
                                                                           while(true)
                                                                           {
                                                                              _loc11_ = li32(_loc5_);
                                                                              _loc3_ = _loc11_ + -16843009;
                                                                              _loc10_ = _loc11_ & -2139062144;
                                                                              _loc10_ = _loc10_ ^ -2139062144;
                                                                              _loc3_ = _loc10_ & _loc3_;
                                                                              if(_loc3_ != 0)
                                                                              {
                                                                                 if((_loc11_ & 0xFF) == 0)
                                                                                 {
                                                                                    _loc5_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39;
                                                                                    break;
                                                                                 }
                                                                                 if(li8(_loc5_ + 1) == 0)
                                                                                 {
                                                                                    var _temp_208:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                                                    _loc5_ += _temp_208;
                                                                                    break;
                                                                                 }
                                                                                 if(li8(_loc5_ + 2) == 0)
                                                                                 {
                                                                                    var _temp_209:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                                                    _loc5_ += _temp_209;
                                                                                    break;
                                                                                 }
                                                                                 if(li8(_loc5_ + 3) == 0)
                                                                                 {
                                                                                    var _temp_210:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                                                    _loc5_ += _temp_210;
                                                                                    break;
                                                                                 }
                                                                              }
                                                                              _loc5_ += 4;
                                                                           }
                                                                           §§goto(addr16c1);
                                                                        }
                                                                        _loc9_ = _loc6_ + 4;
                                                                        while(true)
                                                                        {
                                                                           _loc5_ = li32(_loc9_);
                                                                           _loc3_ = _loc5_ + -16843009;
                                                                           _loc10_ = _loc5_ & -2139062144;
                                                                           _loc10_ = _loc10_ ^ -2139062144;
                                                                           _loc3_ = _loc10_ & _loc3_;
                                                                           if(_loc3_ != 0)
                                                                           {
                                                                              if((_loc5_ & 0xFF) == 0)
                                                                              {
                                                                                 _loc12_ = _loc9_ - _loc11_;
                                                                                 break;
                                                                              }
                                                                              if(li8(_loc9_ + 1) == 0)
                                                                              {
                                                                                 _loc12_ = int(1 - _loc11_) + _loc9_;
                                                                                 break;
                                                                              }
                                                                              if(li8(_loc9_ + 2) == 0)
                                                                              {
                                                                                 _loc12_ = int(2 - _loc11_) + _loc9_;
                                                                                 break;
                                                                              }
                                                                              if(li8(_loc9_ + 3) == 0)
                                                                              {
                                                                                 _loc12_ = int(3 - _loc11_) + _loc9_;
                                                                                 break;
                                                                              }
                                                                           }
                                                                           _loc9_ += 4;
                                                                        }
                                                                        §§goto(addr1534);
                                                                     }
                                                                     while(true)
                                                                     {
                                                                        _loc8_ = li32(_loc9_);
                                                                        _loc3_ = _loc8_ + -16843009;
                                                                        _loc10_ = _loc8_ & -2139062144;
                                                                        _loc10_ = _loc10_ ^ -2139062144;
                                                                        _loc3_ = _loc10_ & _loc3_;
                                                                        if(_loc3_ != 0)
                                                                        {
                                                                           if((_loc8_ & 0xFF) == 0)
                                                                           {
                                                                              _loc9_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545;
                                                                              break;
                                                                           }
                                                                           if(li8(_loc9_ + 1) == 0)
                                                                           {
                                                                              var _temp_217:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                              _loc9_ += _temp_217;
                                                                              break;
                                                                           }
                                                                           if(li8(_loc9_ + 2) == 0)
                                                                           {
                                                                              var _temp_218:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                              _loc9_ += _temp_218;
                                                                              break;
                                                                           }
                                                                           if(li8(_loc9_ + 3) == 0)
                                                                           {
                                                                              var _temp_219:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                              _loc9_ += _temp_219;
                                                                              break;
                                                                           }
                                                                        }
                                                                        _loc9_ += 4;
                                                                     }
                                                                     §§goto(addr1363);
                                                                  }
                                                                  _loc8_ = _loc9_ + 4;
                                                                  while(true)
                                                                  {
                                                                     _loc9_ = li32(_loc8_);
                                                                     _loc3_ = _loc9_ + -16843009;
                                                                     _loc10_ = _loc9_ & -2139062144;
                                                                     _loc10_ = _loc10_ ^ -2139062144;
                                                                     _loc3_ = _loc10_ & _loc3_;
                                                                     if(_loc3_ != 0)
                                                                     {
                                                                        if((_loc9_ & 0xFF) == 0)
                                                                        {
                                                                           _loc8_ -= _loc11_;
                                                                           break;
                                                                        }
                                                                        if(li8(_loc8_ + 1) == 0)
                                                                        {
                                                                           _loc8_ = int(1 - _loc11_) + _loc8_;
                                                                           break;
                                                                        }
                                                                        if(li8(_loc8_ + 2) == 0)
                                                                        {
                                                                           _loc8_ = int(2 - _loc11_) + _loc8_;
                                                                           break;
                                                                        }
                                                                        if(li8(_loc8_ + 3) == 0)
                                                                        {
                                                                           _loc8_ = int(3 - _loc11_) + _loc8_;
                                                                           break;
                                                                        }
                                                                     }
                                                                     _loc8_ += 4;
                                                                  }
                                                                  §§goto(addr11d7);
                                                               }
                                                               while(true)
                                                               {
                                                                  _loc8_ = li32(_loc5_);
                                                                  _loc3_ = _loc8_ + -16843009;
                                                                  _loc10_ = _loc8_ & -2139062144;
                                                                  _loc10_ = _loc10_ ^ -2139062144;
                                                                  _loc3_ = _loc10_ & _loc3_;
                                                                  if(_loc3_ != 0)
                                                                  {
                                                                     if((_loc8_ & 0xFF) == 0)
                                                                     {
                                                                        _loc5_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39;
                                                                        break;
                                                                     }
                                                                     if(li8(_loc5_ + 1) == 0)
                                                                     {
                                                                        var _temp_226:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                                        _loc5_ += _temp_226;
                                                                        break;
                                                                     }
                                                                     if(li8(_loc5_ + 2) == 0)
                                                                     {
                                                                        var _temp_227:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                                        _loc5_ += _temp_227;
                                                                        break;
                                                                     }
                                                                     if(li8(_loc5_ + 3) == 0)
                                                                     {
                                                                        var _temp_228:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                                        _loc5_ += _temp_228;
                                                                        break;
                                                                     }
                                                                  }
                                                                  _loc5_ += 4;
                                                               }
                                                               §§goto(addr1094);
                                                            }
                                                            _loc8_ = _loc5_ + 4;
                                                            while(true)
                                                            {
                                                               _loc5_ = li32(_loc8_);
                                                               _loc3_ = _loc5_ + -16843009;
                                                               _loc10_ = _loc5_ & -2139062144;
                                                               _loc10_ = _loc10_ ^ -2139062144;
                                                               _loc3_ = _loc10_ & _loc3_;
                                                               if(_loc3_ != 0)
                                                               {
                                                                  if((_loc5_ & 0xFF) == 0)
                                                                  {
                                                                     _loc8_ -= _loc9_;
                                                                     break;
                                                                  }
                                                                  if(li8(_loc8_ + 1) == 0)
                                                                  {
                                                                     _loc8_ = int(1 - _loc9_) + _loc8_;
                                                                     break;
                                                                  }
                                                                  if(li8(_loc8_ + 2) == 0)
                                                                  {
                                                                     _loc8_ = int(2 - _loc9_) + _loc8_;
                                                                     break;
                                                                  }
                                                                  if(li8(_loc8_ + 3) == 0)
                                                                  {
                                                                     _loc8_ = int(3 - _loc9_) + _loc8_;
                                                                     break;
                                                                  }
                                                               }
                                                               _loc8_ += 4;
                                                            }
                                                            §§goto(addr0f07);
                                                         }
                                                         while(true)
                                                         {
                                                            _loc9_ = li32(_loc12_);
                                                            _loc3_ = _loc9_ + -16843009;
                                                            _loc10_ = _loc9_ & -2139062144;
                                                            _loc10_ = _loc10_ ^ -2139062144;
                                                            _loc3_ = _loc10_ & _loc3_;
                                                            if(_loc3_ != 0)
                                                            {
                                                               if((_loc9_ & 0xFF) == 0)
                                                               {
                                                                  _loc12_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545;
                                                                  break;
                                                               }
                                                               if(li8(_loc12_ + 1) == 0)
                                                               {
                                                                  var _temp_235:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                  _loc12_ += _temp_235;
                                                                  break;
                                                               }
                                                               if(li8(_loc12_ + 2) == 0)
                                                               {
                                                                  var _temp_236:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                  _loc12_ += _temp_236;
                                                                  break;
                                                               }
                                                               if(li8(_loc12_ + 3) == 0)
                                                               {
                                                                  var _temp_237:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                                  _loc12_ += _temp_237;
                                                                  break;
                                                               }
                                                            }
                                                            _loc12_ += 4;
                                                         }
                                                         §§goto(addr0d2d);
                                                      }
                                                      _loc12_ = _loc6_ + 4;
                                                      while(true)
                                                      {
                                                         _loc5_ = li32(_loc12_);
                                                         _loc3_ = _loc5_ + -16843009;
                                                         _loc10_ = _loc5_ & -2139062144;
                                                         _loc10_ = _loc10_ ^ -2139062144;
                                                         _loc3_ = _loc10_ & _loc3_;
                                                         if(_loc3_ != 0)
                                                         {
                                                            if((_loc5_ & 0xFF) == 0)
                                                            {
                                                               _loc5_ = _loc12_ - _loc9_;
                                                               break;
                                                            }
                                                            if(li8(_loc12_ + 1) == 0)
                                                            {
                                                               _loc5_ = int(1 - _loc9_) + _loc12_;
                                                               break;
                                                            }
                                                            if(li8(_loc12_ + 2) == 0)
                                                            {
                                                               _loc5_ = int(2 - _loc9_) + _loc12_;
                                                               break;
                                                            }
                                                            if(li8(_loc12_ + 3) == 0)
                                                            {
                                                               _loc5_ = int(3 - _loc9_) + _loc12_;
                                                               break;
                                                            }
                                                         }
                                                         _loc12_ += 4;
                                                      }
                                                      §§goto(addr0ba1);
                                                   }
                                                   while(true)
                                                   {
                                                      _loc5_ = li32(_loc6_);
                                                      _loc3_ = _loc5_ + -16843009;
                                                      _loc10_ = _loc5_ & -2139062144;
                                                      _loc10_ = _loc10_ ^ -2139062144;
                                                      _loc3_ = _loc10_ & _loc3_;
                                                      if(_loc3_ != 0)
                                                      {
                                                         if((_loc5_ & 0xFF) == 0)
                                                         {
                                                            _loc6_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39;
                                                            break;
                                                         }
                                                         if(li8(_loc6_ + 1) == 0)
                                                         {
                                                            var _temp_244:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                            _loc6_ += _temp_244;
                                                            break;
                                                         }
                                                         if(li8(_loc6_ + 2) == 0)
                                                         {
                                                            var _temp_245:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                            _loc6_ += _temp_245;
                                                            break;
                                                         }
                                                         if(li8(_loc6_ + 3) == 0)
                                                         {
                                                            var _temp_246:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                                            _loc6_ += _temp_246;
                                                            break;
                                                         }
                                                      }
                                                      _loc6_ += 4;
                                                   }
                                                   §§goto(addr0a5e);
                                                }
                                                _loc12_ = _loc13_ + 4;
                                                while(true)
                                                {
                                                   _loc6_ = li32(_loc12_);
                                                   _loc3_ = _loc6_ + -16843009;
                                                   _loc10_ = _loc6_ & -2139062144;
                                                   _loc10_ = _loc10_ ^ -2139062144;
                                                   _loc3_ = _loc10_ & _loc3_;
                                                   if(_loc3_ != 0)
                                                   {
                                                      if((_loc6_ & 0xFF) == 0)
                                                      {
                                                         _loc4_ = _loc12_ - _loc5_;
                                                         break;
                                                      }
                                                      if(li8(_loc12_ + 1) == 0)
                                                      {
                                                         _loc4_ = int(1 - _loc5_) + _loc12_;
                                                         break;
                                                      }
                                                      if(li8(_loc12_ + 2) == 0)
                                                      {
                                                         _loc4_ = int(2 - _loc5_) + _loc12_;
                                                         break;
                                                      }
                                                      if(li8(_loc12_ + 3) == 0)
                                                      {
                                                         _loc4_ = int(3 - _loc5_) + _loc12_;
                                                         break;
                                                      }
                                                   }
                                                   _loc12_ += 4;
                                                }
                                                §§goto(addr08d1);
                                             }
                                             §§goto(addr0d7a);
                                          }
                                          §§goto(addr13b0);
                                       }
                                       while(true)
                                       {
                                          _loc7_ = li32(_loc11_);
                                          _loc3_ = _loc7_ + -16843009;
                                          _loc10_ = _loc7_ & -2139062144;
                                          _loc10_ = _loc10_ ^ -2139062144;
                                          _loc3_ = _loc10_ & _loc3_;
                                          if(_loc3_ != 0)
                                          {
                                             if((_loc7_ & 0xFF) == 0)
                                             {
                                                _loc11_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545;
                                                break;
                                             }
                                             if(li8(_loc11_ + 1) == 0)
                                             {
                                                var _temp_253:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                _loc11_ += _temp_253;
                                                break;
                                             }
                                             if(li8(_loc11_ + 2) == 0)
                                             {
                                                var _temp_254:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                _loc11_ += _temp_254;
                                                break;
                                             }
                                             if(li8(_loc11_ + 3) == 0)
                                             {
                                                var _temp_255:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str545);
                                                _loc11_ += _temp_255;
                                                break;
                                             }
                                          }
                                          _loc11_ += 4;
                                       }
                                       §§goto(addr06a7);
                                    }
                                    _loc11_ += 4;
                                    while(true)
                                    {
                                       _loc8_ = li32(_loc11_);
                                       _loc3_ = _loc8_ + -16843009;
                                       _loc10_ = _loc8_ & -2139062144;
                                       _loc10_ = _loc10_ ^ -2139062144;
                                       _loc3_ = _loc10_ & _loc3_;
                                       if(_loc3_ != 0)
                                       {
                                          if((_loc8_ & 0xFF) == 0)
                                          {
                                             _loc8_ = _loc11_ - _loc7_;
                                             break;
                                          }
                                          if(li8(_loc11_ + 1) == 0)
                                          {
                                             _loc8_ = int(1 - _loc7_) + _loc11_;
                                             break;
                                          }
                                          if(li8(_loc11_ + 2) == 0)
                                          {
                                             _loc8_ = int(2 - _loc7_) + _loc11_;
                                             break;
                                          }
                                          if(li8(_loc11_ + 3) == 0)
                                          {
                                             _loc8_ = int(3 - _loc7_) + _loc11_;
                                             break;
                                          }
                                       }
                                       _loc11_ += 4;
                                    }
                                    §§goto(addr051b);
                                 }
                                 while(true)
                                 {
                                    _loc8_ = li32(_loc9_);
                                    _loc3_ = _loc8_ + -16843009;
                                    _loc10_ = _loc8_ & -2139062144;
                                    _loc10_ = _loc10_ ^ -2139062144;
                                    _loc3_ = _loc10_ & _loc3_;
                                    if(_loc3_ != 0)
                                    {
                                       if((_loc8_ & 0xFF) == 0)
                                       {
                                          _loc9_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39;
                                          break;
                                       }
                                       if(li8(_loc9_ + 1) == 0)
                                       {
                                          var _temp_262:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                          _loc9_ += _temp_262;
                                          break;
                                       }
                                       if(li8(_loc9_ + 2) == 0)
                                       {
                                          var _temp_263:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                          _loc9_ += _temp_263;
                                          break;
                                       }
                                       if(li8(_loc9_ + 3) == 0)
                                       {
                                          var _temp_264:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str39);
                                          _loc9_ += _temp_264;
                                          break;
                                       }
                                    }
                                    _loc9_ += 4;
                                 }
                                 §§goto(addr03d8);
                              }
                              _loc9_ += 4;
                              while(true)
                              {
                                 _loc11_ = li32(_loc9_);
                                 _loc3_ = _loc11_ + -16843009;
                                 _loc10_ = _loc11_ & -2139062144;
                                 _loc10_ = _loc10_ ^ -2139062144;
                                 _loc3_ = _loc10_ & _loc3_;
                                 if(_loc3_ != 0)
                                 {
                                    if((_loc11_ & 0xFF) == 0)
                                    {
                                       _loc11_ = _loc9_ - _loc8_;
                                       break;
                                    }
                                    if(li8(_loc9_ + 1) == 0)
                                    {
                                       _loc11_ = int(1 - _loc8_) + _loc9_;
                                       break;
                                    }
                                    if(li8(_loc9_ + 2) == 0)
                                    {
                                       _loc11_ = int(2 - _loc8_) + _loc9_;
                                       break;
                                    }
                                    if(li8(_loc9_ + 3) == 0)
                                    {
                                       _loc11_ = int(3 - _loc8_) + _loc9_;
                                       break;
                                    }
                                 }
                                 _loc9_ += 4;
                              }
                              §§goto(addr024b);
                           }
                           §§goto(addr06f4);
                        }
                        §§goto(addr19dd);
                     }
                  }
                  if(_loc7_ == 0)
                  {
                     break loop45;
                  }
               }
               break;
            }
         }
         _loc8_ = li32(_loc14_ + 4);
         _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad;
         _loc7_ = 0;
         _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dss_2E_b);
         if(_loc3_ == 0)
         {
            loop40:
            while(true)
            {
               _loc11_ = li32(_loc11_);
               while(true)
               {
                  _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4;
                  _loc9_ = _loc7_;
                  if(_loc11_ == _loc3_)
                  {
                     break loop40;
                  }
                  _loc9_ = li32(_loc11_ + 20);
                  _loc12_ = _loc5_ = 1;
                  if(uint(_loc9_) <= uint(_loc2_))
                  {
                     _loc12_ = 0;
                  }
                  if(uint(_loc9_) >= uint(_loc2_))
                  {
                     _loc5_ = 0;
                  }
                  _loc10_ = _loc12_ & 1;
                  _loc3_ = _loc5_ & 1;
                  _loc5_ = _loc3_ - _loc10_;
                  if(_loc9_ == _loc2_)
                  {
                     var _temp_268:* = li32(_loc11_ + 16);
                     _loc5_ = -1;
                     if(_temp_268 == 0)
                     {
                        _loc5_ = 0;
                     }
                  }
                  if(_loc5_ <= -1)
                  {
                     break;
                  }
                  _loc9_ = _loc11_;
                  if(_loc5_ < 1)
                  {
                     break loop40;
                  }
                  _loc11_ = li32(_loc11_ + 4) & -2;
               }
               _loc7_ = _loc11_;
            }
            if(_loc9_ != 0)
            {
               _loc7_ = li32(_loc9_ + 16);
               _loc1_ -= 16;
               si32(_loc9_,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_szad_remove();
               _loc1_ += 16;
               _loc11_ = li32(_loc9_ + 20);
               if(_loc11_ == _loc2_)
               {
                  _loc1_ -= 16;
                  si32(_loc9_,_loc1_ + 4);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_ad_remove();
                  _loc1_ += 16;
                  si32(li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes),_loc9_);
                  si32(_loc9_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
               }
               else
               {
                  si32(int(li32(_loc9_ + 16) + _loc2_),_loc9_ + 16);
                  si32(int(_loc11_ - _loc2_),_loc9_ + 20);
                  _loc1_ -= 16;
                  si32(_loc9_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_szad_insert();
                  _loc1_ += 16;
               }
               if(_loc8_ != 0)
               {
                  _loc1_ -= 16;
                  si32(_loc2_,_loc1_ + 8);
                  si32(0,_loc1_ + 4);
                  si32(_loc7_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt.Fmemset();
                  _loc1_ += 16;
               }
               if(_loc7_ != 0)
               {
                  break;
               }
            }
            if(_loc2_ >= 0)
            {
               if(li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_prev) != -1)
               {
                  while(true)
                  {
                     _loc7_ = sample.MEncrypt.ram.length;
                     if(_loc7_ == -1)
                     {
                        si32(12,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                     }
                     si32(_loc7_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_max);
                     _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask);
                     _loc3_ &= _loc7_;
                     _loc11_ = _loc2_ - _loc3_;
                     if(_loc3_ != 0)
                     {
                        var _temp_275:* = int(_loc11_ + _loc2_);
                        _loc7_ = _loc11_ + _loc7_;
                        _loc11_ += _loc2_;
                     }
                     if(_loc11_ == 0)
                     {
                        _loc8_ = sample.MEncrypt.ram.length;
                     }
                     else
                     {
                        var _temp_276:* = int(_loc11_ + 4095) & -4096;
                        _loc8_ = int(sbrk(_temp_276,4096));
                     }
                     if(_loc8_ == -1)
                     {
                        si32(12,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                     }
                     si32(_loc8_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_prev);
                     _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_max);
                     if(_loc8_ == _loc3_)
                     {
                        si32(int(_loc8_ + _loc11_),sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_max);
                        if(_loc7_ != 0)
                        {
                           break loop43;
                        }
                     }
                     else if(_loc8_ != -1)
                     {
                        continue;
                     }
                  }
                  break;
               }
            }
         }
         _loc7_ = 0;
         break;
      }
      sample.MEncrypt.eax = _loc7_;
      _loc1_ = _loc14_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

