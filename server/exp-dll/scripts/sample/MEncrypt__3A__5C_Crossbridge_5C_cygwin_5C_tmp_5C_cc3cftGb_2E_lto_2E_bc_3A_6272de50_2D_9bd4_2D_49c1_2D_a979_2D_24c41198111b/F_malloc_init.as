package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.si8;
   import avm2.intrinsics.memory.sxi8;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.Fmemcpy;
   import sample.MEncrypt.Fmemset;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.ram;
   
   public function F_malloc_init() : void
   {
      var _temp_1:* = this;
      var _loc25_:int = 0;
      var _loc21_:int = 0;
      var _loc18_:int = 0;
      var _loc24_:int = 0;
      var _loc22_:int = 0;
      var _loc5_:int = 0;
      var _loc7_:int = 0;
      var _loc9_:int = 0;
      var _loc8_:int = 0;
      var _loc10_:int = 0;
      var _loc23_:int = 0;
      var _loc16_:int = 0;
      var _loc13_:int = 0;
      var _loc19_:int = 0;
      var _loc2_:int = 0;
      var _loc6_:int = 0;
      var _loc4_:int = 0;
      var _loc11_:int = 0;
      var _loc12_:int = 0;
      var _loc3_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc25_ = _loc1_;
      _loc1_ -= 1184;
      _loc13_ = 0;
      var _loc14_:int = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._malloc_initialized_2E_b);
      if(_loc14_ == 0)
      {
         si32(6,_loc25_ - 1156);
         _loc16_ = 3;
         si32(_loc16_,_loc25_ - 1152);
         si32(4,_loc25_ - 1160);
         _loc1_ -= 32;
         si32(0,_loc1_ + 16);
         _loc14_ = _loc25_ - 1160;
         si32(_loc14_,_loc1_ + 12);
         si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ncpus,_loc1_ + 8);
         si32(2,_loc1_ + 4);
         _loc14_ = _loc25_ - 1156;
         si32(_loc14_,_loc1_);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_sysctl();
         _loc1_ += 32;
         _loc14_ = sample.MEncrypt.eax;
         if(_loc14_ == -1)
         {
            si32(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ncpus);
         }
         while(true)
         {
            _loc18_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nops_2E_1562);
            if(_loc18_ == 0)
            {
               si32(8,_loc25_ - 120);
               si32(0,_loc25_ - 8);
               si32(3,_loc25_ - 4);
               si32(104,_loc25_ - 116);
               _loc1_ -= 32;
               si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str187,_loc1_ + 16);
               _loc14_ = _loc25_ - 116;
               si32(_loc14_,_loc1_ + 12);
               _loc19_ = _loc25_ - 112;
               si32(_loc19_,_loc1_ + 8);
               si32(2,_loc1_ + 4);
               _loc14_ = _loc25_ - 8;
               si32(_loc14_,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_sysctl();
               _loc1_ += 32;
               _loc18_ = sample.MEncrypt.eax;
               if(_loc18_ >= 0)
               {
                  _loc14_ = li32(_loc25_ - 116);
                  _loc14_ = _loc14_ >>> 2;
                  si32(_loc14_,_loc25_ - 116);
                  _loc1_ -= 32;
                  si32(0,_loc1_ + 16);
                  var _loc20_:int = _loc25_ - 120;
                  si32(_loc20_,_loc1_ + 12);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ps_2E_1561,_loc1_ + 8);
                  si32(_loc14_,_loc1_ + 4);
                  si32(_loc19_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_sysctl();
                  _loc1_ += 32;
                  _loc18_ = sample.MEncrypt.eax;
               }
               if(_loc18_ == -1)
               {
                  break;
               }
               _loc14_ = li32(_loc25_ - 120);
               _loc19_ = _loc14_ >>> 2;
               while(true)
               {
                  _loc18_ = _loc19_;
                  if(_loc18_ < 1)
                  {
                     break;
                  }
                  var _temp_19:* = _loc18_ << 2;
                  _loc14_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ps_2E_1561 + _temp_19;
                  var _temp_21:* = li32(_loc14_ - 4);
                  _loc19_ = _loc18_ + -1;
                  if(_temp_21 != 0)
                  {
                     break;
                  }
               }
               si32(_loc18_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nops_2E_1562);
            }
            _loc19_ = _loc18_;
            if(_loc18_ >= 2)
            {
               _loc19_ = 2;
            }
            if(_loc19_ >= 1)
            {
               _loc1_ -= 16;
               si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ps_2E_1561,_loc1_ + 4);
               _loc19_ = _loc25_ - 1168;
               si32(_loc19_,_loc1_);
               _loc14_ = _loc18_ << 2;
               var _temp_24:* = _loc14_ ^ -4;
               _loc13_ = -4 - _temp_24;
               if(_loc18_ >= 2)
               {
                  _loc13_ = 8;
               }
               si32(_loc13_,_loc1_ + 8);
               _loc18_ ^= -1;
               if(_loc18_ <= -3)
               {
                  _loc18_ = -3;
               }
               _loc18_ ^= -1;
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt.Fmemcpy();
               _loc1_ += 16;
               _loc13_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_chunk_2pow);
               do
               {
                  _loc21_ = li32(_loc19_);
                  if((uint(_loc21_)) <= 4194304)
                  {
                     _loc14_ = 1 << _loc13_;
                     if((uint(_loc14_)) < uint(_loc21_))
                     {
                        do
                        {
                           _loc13_ += 1;
                        }
                        while(_loc14_ = 1 << _loc13_, (uint(_loc14_)) < uint(_loc21_));
                     }
                  }
                  _loc19_ += 4;
               }
               while(_loc18_ += -1, _loc18_ != 0);
               si32(_loc13_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_chunk_2pow);
            }
            break;
         }
         _loc21_ = _loc25_ - 1170;
         _loc22_ = 3 - _loc21_;
         _loc23_ = 2 - _loc21_;
         _loc24_ = 1 - _loc21_;
         _loc19_ = _loc21_ & -4;
         _loc18_ = _loc19_ + 4;
         _loc13_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str43 & -4;
         _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str44 & -4;
         _loc2_ = 0;
         do
         {
            if(_loc2_ != 2)
            {
               _loc5_ = 1;
               if(_loc2_ != 1)
               {
                  if(_loc2_ == 0)
                  {
                     si8(0,_loc25_ - 1145);
                     _loc4_ = _loc25_ - 1145;
                  }
               }
               else
               {
                  for(; (_loc4_ = li8((_loc14_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str42 + _loc5_) - 1)) != 61; _loc5_ += 1)
                  {
                     if(_loc4_ != 0)
                     {
                        continue;
                     }
                     if(_loc5_ == 1)
                     {
                        break;
                     }
                     loop34:
                     while(true)
                     {
                        _loc7_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._environ);
                        if(_loc7_ != 0)
                        {
                           _loc4_ = li32(_loc7_);
                           if(_loc4_ != 0)
                           {
                              if(_loc5_ == 1)
                              {
                                 _loc7_ += 4;
                                 while(true)
                                 {
                                    if(_loc4_ != 0)
                                    {
                                       _loc14_ = _loc4_ + _loc5_;
                                       _loc14_ = li8(_loc14_ - 1);
                                       if(_loc14_ != 61)
                                       {
                                          continue;
                                       }
                                       addr04c2:
                                       _loc4_ += _loc5_;
                                       if(_loc4_ != 0)
                                       {
                                          break loop34;
                                       }
                                    }
                                    var _temp_36:* = int(_loc7_ + 4);
                                    _loc4_ = li32(_loc7_);
                                    _loc7_ += 4;
                                 }
                                 break;
                              }
                              _loc7_ += 4;
                              loop5:
                              while(true)
                              {
                                 _loc6_ = 0;
                                 if(_loc4_ != 0)
                                 {
                                    while(true)
                                    {
                                       _loc14_ = _loc4_ - _loc6_;
                                       _loc9_ = li8(_loc14_);
                                       _loc14_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str42 - _loc6_;
                                       _loc14_ = li8(_loc14_);
                                       if(_loc9_ == _loc14_)
                                       {
                                          if(_loc9_ == 0)
                                          {
                                             break;
                                          }
                                          var _temp_43:* = int(_loc5_ + _loc6_);
                                          _loc6_ += -1;
                                          if(_temp_43 == 2)
                                          {
                                             break;
                                          }
                                          continue;
                                       }
                                       continue loop5;
                                    }
                                    _loc14_ = _loc4_ + _loc5_;
                                    _loc14_ = li8(_loc14_ - 1);
                                    if(_loc14_ != 61)
                                    {
                                       continue;
                                    }
                                    §§goto(addr04c2);
                                 }
                                 _loc14_ = _loc7_ + 4;
                                 _loc4_ = li32(_loc7_);
                                 _loc7_ = _loc14_;
                              }
                              break;
                           }
                        }
                        addr04d2:
                        si8(0,_loc25_ - 1145);
                        _loc4_ = _loc25_ - 1145;
                        break;
                     }
                  }
                  si32(22,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                  §§goto(addr04d2);
               }
            }
            else
            {
               si8(0,_loc25_ - 1145);
               _loc4_ = _loc25_ - 1145;
            }
            _loc9_ = li8(_loc4_);
            _loc7_ = 0;
            if(_loc9_ != 0)
            {
               do
               {
                  _loc5_ = _loc4_ + _loc7_;
                  _loc14_ = _loc9_ << 24;
                  _loc11_ = _loc14_ >> 24;
                  _loc14_ = _loc11_ + -48;
                  _loc6_ = 1;
                  _loc8_ = 0;
                  if(uint(_loc14_) < 10)
                  {
                     do
                     {
                        _loc14_ = _loc8_ * 10;
                        _loc14_ = _loc11_ + _loc14_;
                        _loc8_ = _loc14_ + -48;
                        _loc14_ = _loc4_ + _loc7_;
                        _loc11_ = si8(li8(_loc14_ + 1));
                        _loc14_ = _loc11_ + -48;
                        _loc7_ += 1;
                     }
                     while(uint(_loc14_) < 10);
                     _loc5_ = _loc4_ + _loc7_;
                     _loc6_ = _loc8_;
                     _loc9_ = _loc11_;
                     if(_loc8_ == 0)
                     {
                        continue;
                     }
                  }
                  loop10:
                  while(true)
                  {
                     _loc14_ = _loc9_ << 24;
                     _loc8_ = _loc14_ >> 24;
                     if(_loc8_ <= 96)
                     {
                        if(_loc8_ <= 76)
                        {
                           if(_loc8_ <= 67)
                           {
                              if(_loc8_ != 65)
                              {
                                 if(_loc8_ != 66)
                                 {
                                    if(_loc8_ != 67)
                                    {
                                       addr097a:
                                       si8(_loc9_,_loc25_ - 1170);
                                       si8(0,_loc25_ - 1169);
                                       _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___progname);
                                       _loc11_ = _loc9_ & -4;
                                       _loc20_ = li32(_loc11_);
                                       _loc14_ = _loc20_ + -16843009;
                                       _loc20_ &= -2139062144;
                                       _loc20_ = _loc20_ ^ -2139062144;
                                       _loc14_ = _loc20_ & _loc14_;
                                       if(_loc14_ != 0)
                                       {
                                          _loc10_ = _loc11_ + 4;
                                          _loc12_ = 0;
                                          while(true)
                                          {
                                             _loc8_ = _loc9_ + _loc12_;
                                             if((uint(_loc8_)) < uint(_loc10_))
                                             {
                                                _loc14_ = li8(_loc8_);
                                                if(_loc14_ == 0)
                                                {
                                                   break;
                                                }
                                                _loc12_ += 1;
                                                continue;
                                             }
                                          }
                                          addr0ac4:
                                          _loc1_ -= 16;
                                          si32(_loc12_,_loc1_ + 8);
                                          si32(_loc9_,_loc1_ + 4);
                                          si32(2,_loc1_);
                                          sample.MEncrypt.ESP = _loc1_;
                                          sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                          _loc1_ += 16;
                                          _loc20_ = li32(_loc13_);
                                          _loc14_ = _loc20_ + -16843009;
                                          _loc20_ &= -2139062144;
                                          _loc20_ = _loc20_ ^ -2139062144;
                                          _loc14_ = _loc20_ & _loc14_;
                                          _loc8_ = _loc13_ + 4;
                                          _loc9_ = 0;
                                          if(_loc14_ != 0)
                                          {
                                             do
                                             {
                                                _loc14_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str43 + _loc9_;
                                                _loc8_ = _loc13_ + 4;
                                                if(uint(_loc14_) < uint(_loc8_))
                                                {
                                                   continue;
                                                }
                                             }
                                             while(_loc11_ = _loc13_ + 4, _loc8_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str43, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str43) <= uint(_loc11_))
                                             {
                                                _loc8_ = _loc11_;
                                             }, _loc14_ = _loc8_ ^ -1, _loc8_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str43 + _loc14_, if((uint(_loc8_)) <= 4294967242)
                                             {
                                                _loc8_ = -54;
                                             }, _loc8_ ^= -1, _loc9_ += 1, _loc9_ != 54);
                                             addr0c60:
                                             _loc1_ -= 16;
                                             si32(_loc8_,_loc1_ + 8);
                                             si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str43,_loc1_ + 4);
                                             si32(2,_loc1_);
                                             sample.MEncrypt.ESP = _loc1_;
                                             sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                             _loc1_ += 16;
                                             _loc20_ = li32(_loc19_);
                                             _loc14_ = _loc20_ + -16843009;
                                             _loc20_ &= -2139062144;
                                             _loc20_ = _loc20_ ^ -2139062144;
                                             _loc14_ = _loc20_ & _loc14_;
                                             _loc8_ = 0;
                                             _loc9_ = _loc18_;
                                             if(_loc14_ != 0)
                                             {
                                                while(true)
                                                {
                                                   _loc11_ = _loc21_ + _loc8_;
                                                   _loc9_ = _loc18_;
                                                   if(uint(_loc11_) < uint(_loc18_))
                                                   {
                                                      _loc14_ = li8(_loc11_);
                                                      if(_loc14_ == 0)
                                                      {
                                                         break;
                                                      }
                                                      _loc8_ += 1;
                                                      continue;
                                                   }
                                                }
                                                addr0d9e:
                                                _loc1_ -= 16;
                                                si32(_loc8_,_loc1_ + 8);
                                                si32(_loc21_,_loc1_ + 4);
                                                si32(2,_loc1_);
                                                sample.MEncrypt.ESP = _loc1_;
                                                sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                _loc1_ += 16;
                                                _loc20_ = li32(_loc3_);
                                                _loc14_ = _loc20_ + -16843009;
                                                _loc20_ &= -2139062144;
                                                _loc20_ = _loc20_ ^ -2139062144;
                                                _loc14_ = _loc20_ & _loc14_;
                                                _loc8_ = _loc3_ + 4;
                                                _loc9_ = 0;
                                                if(_loc14_ != 0)
                                                {
                                                   while(true)
                                                   {
                                                      _loc14_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str44 + _loc9_;
                                                      _loc8_ = _loc3_ + 4;
                                                      if(uint(_loc14_) >= uint(_loc8_))
                                                      {
                                                         break;
                                                      }
                                                      _loc8_ = _loc3_ + 4;
                                                      _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str44;
                                                      if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str44) <= uint(_loc8_))
                                                      {
                                                         _loc11_ = _loc8_;
                                                      }
                                                      _loc14_ = _loc11_ ^ -1;
                                                      _loc8_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str44 + _loc14_;
                                                      if((uint(_loc8_)) <= 4294967293)
                                                      {
                                                         _loc8_ = -3;
                                                      }
                                                      _loc8_ ^= -1;
                                                      _loc9_ += 1;
                                                      if(_loc9_ != 3)
                                                      {
                                                         continue;
                                                      }
                                                      addr0f36:
                                                      addr0f66:
                                                      _loc1_ -= 16;
                                                      si32(_loc8_,_loc1_ + 8);
                                                      si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str44,_loc1_ + 4);
                                                      si32(2,_loc1_);
                                                      sample.MEncrypt.ESP = _loc1_;
                                                      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                                                      _loc1_ += 16;
                                                      _loc6_ += -1;
                                                      if(_loc6_ == 0)
                                                      {
                                                         break loop10;
                                                      }
                                                      _loc9_ = li8(_loc5_);
                                                      continue loop10;
                                                   }
                                                }
                                                while(true)
                                                {
                                                   _loc9_ = li32(_loc8_);
                                                   _loc14_ = _loc9_ + -16843009;
                                                   _loc20_ = _loc9_ & -2139062144;
                                                   _loc20_ = _loc20_ ^ -2139062144;
                                                   _loc14_ = _loc20_ & _loc14_;
                                                   if(_loc14_ != 0)
                                                   {
                                                      _loc14_ = _loc9_ & 0xFF;
                                                      if(_loc14_ == 0)
                                                      {
                                                         _loc8_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str44;
                                                         break;
                                                      }
                                                      _loc14_ = li8(_loc8_ + 1);
                                                      if(_loc14_ == 0)
                                                      {
                                                         var _temp_95:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str44);
                                                         _loc8_ += _temp_95;
                                                         break;
                                                      }
                                                      _loc14_ = li8(_loc8_ + 2);
                                                      if(_loc14_ == 0)
                                                      {
                                                         var _temp_97:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str44);
                                                         _loc8_ += _temp_97;
                                                         break;
                                                      }
                                                      _loc14_ = li8(_loc8_ + 3);
                                                      if(_loc14_ == 0)
                                                      {
                                                         var _temp_99:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str44);
                                                         _loc8_ += _temp_99;
                                                         break;
                                                      }
                                                   }
                                                   _loc8_ += 4;
                                                }
                                                §§goto(addr0f36);
                                             }
                                             while(true)
                                             {
                                                _loc8_ = li32(_loc9_);
                                                _loc14_ = _loc8_ + -16843009;
                                                _loc20_ = _loc8_ & -2139062144;
                                                _loc20_ = _loc20_ ^ -2139062144;
                                                _loc14_ = _loc20_ & _loc14_;
                                                if(_loc14_ != 0)
                                                {
                                                   _loc14_ = _loc8_ & 0xFF;
                                                   if(_loc14_ == 0)
                                                   {
                                                      _loc8_ = _loc9_ - _loc21_;
                                                      break;
                                                   }
                                                   _loc14_ = li8(_loc9_ + 1);
                                                   if(_loc14_ == 0)
                                                   {
                                                      _loc8_ = _loc24_ + _loc9_;
                                                      break;
                                                   }
                                                   _loc14_ = li8(_loc9_ + 2);
                                                   if(_loc14_ == 0)
                                                   {
                                                      _loc8_ = _loc23_ + _loc9_;
                                                      break;
                                                   }
                                                   _loc14_ = li8(_loc9_ + 3);
                                                   if(_loc14_ == 0)
                                                   {
                                                      _loc8_ = _loc22_ + _loc9_;
                                                      break;
                                                   }
                                                }
                                                _loc9_ += 4;
                                             }
                                             §§goto(addr0d9e);
                                          }
                                          while(true)
                                          {
                                             _loc9_ = li32(_loc8_);
                                             _loc14_ = _loc9_ + -16843009;
                                             _loc20_ = _loc9_ & -2139062144;
                                             _loc20_ = _loc20_ ^ -2139062144;
                                             _loc14_ = _loc20_ & _loc14_;
                                             if(_loc14_ != 0)
                                             {
                                                _loc14_ = _loc9_ & 0xFF;
                                                if(_loc14_ == 0)
                                                {
                                                   _loc8_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str43;
                                                   break;
                                                }
                                                _loc14_ = li8(_loc8_ + 1);
                                                if(_loc14_ == 0)
                                                {
                                                   var _temp_114:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str43);
                                                   _loc8_ += _temp_114;
                                                   break;
                                                }
                                                _loc14_ = li8(_loc8_ + 2);
                                                if(_loc14_ == 0)
                                                {
                                                   var _temp_116:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str43);
                                                   _loc8_ += _temp_116;
                                                   break;
                                                }
                                                _loc14_ = li8(_loc8_ + 3);
                                                if(_loc14_ == 0)
                                                {
                                                   var _temp_118:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str43);
                                                   _loc8_ += _temp_118;
                                                   break;
                                                }
                                             }
                                             _loc8_ += 4;
                                          }
                                          §§goto(addr0c60);
                                       }
                                       _loc8_ = _loc11_ + 4;
                                       while(true)
                                       {
                                          _loc11_ = li32(_loc8_);
                                          _loc14_ = _loc11_ + -16843009;
                                          _loc20_ = _loc11_ & -2139062144;
                                          _loc20_ = _loc20_ ^ -2139062144;
                                          _loc14_ = _loc20_ & _loc14_;
                                          if(_loc14_ != 0)
                                          {
                                             _loc14_ = _loc11_ & 0xFF;
                                             if(_loc14_ == 0)
                                             {
                                                _loc12_ = _loc8_ - _loc9_;
                                                break;
                                             }
                                             _loc14_ = li8(_loc8_ + 1);
                                             if(_loc14_ == 0)
                                             {
                                                _loc14_ = 1 - _loc9_;
                                                _loc12_ = _loc14_ + _loc8_;
                                                break;
                                             }
                                             _loc14_ = li8(_loc8_ + 2);
                                             if(_loc14_ == 0)
                                             {
                                                _loc14_ = 2 - _loc9_;
                                                _loc12_ = _loc14_ + _loc8_;
                                                break;
                                             }
                                             _loc14_ = li8(_loc8_ + 3);
                                             if(_loc14_ == 0)
                                             {
                                                _loc14_ = 3 - _loc9_;
                                                _loc12_ = _loc14_ + _loc8_;
                                                break;
                                             }
                                          }
                                          _loc8_ += 4;
                                       }
                                       §§goto(addr0ac4);
                                    }
                                    else
                                    {
                                       _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_cspace_max_2pow);
                                       if((uint(_loc9_)) <= 10)
                                       {
                                          _loc14_ = _loc9_ + 1;
                                          si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_cspace_max_2pow);
                                       }
                                    }
                                 }
                              }
                              else
                              {
                                 si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_abort_2E_b);
                              }
                           }
                           else if(_loc8_ <= 73)
                           {
                              if(_loc8_ != 68)
                              {
                                 if(_loc8_ != 70)
                                 {
                                    §§goto(addr097a);
                                 }
                                 else
                                 {
                                    _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dirty_max);
                                    if(_loc9_ == 0)
                                    {
                                       si32(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dirty_max);
                                    }
                                    else
                                    {
                                       _loc14_ = _loc9_ & 0x7FFFFFFF;
                                       if(_loc14_ != 0)
                                       {
                                          _loc14_ = _loc9_ << 1;
                                          si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dirty_max);
                                       }
                                    }
                                 }
                              }
                              else
                              {
                                 si8(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dss_2E_b);
                              }
                           }
                           else if(_loc8_ != 74)
                           {
                              if(_loc8_ != 75)
                              {
                                 §§goto(addr097a);
                              }
                              else
                              {
                                 _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_chunk_2pow);
                                 _loc9_ = _loc14_ + 1;
                                 if((uint(_loc9_)) <= 31)
                                 {
                                    si32(_loc9_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_chunk_2pow);
                                 }
                              }
                           }
                           else
                           {
                              si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_junk_2E_b);
                           }
                        }
                        else if(_loc8_ <= 84)
                        {
                           if(_loc8_ <= 79)
                           {
                              if(_loc8_ != 77)
                              {
                                 if(_loc8_ != 78)
                                 {
                                    §§goto(addr097a);
                                 }
                                 else
                                 {
                                    _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_narenas_lshift);
                                    _loc14_ = _loc14_ + 1;
                                    si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_narenas_lshift);
                                 }
                              }
                              else
                              {
                                 si8(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_mmap_2E_b);
                              }
                           }
                           else if(_loc8_ != 80)
                           {
                              if(_loc8_ != 81)
                              {
                                 §§goto(addr097a);
                              }
                              else
                              {
                                 _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_qspace_max_2pow);
                                 _loc9_ = _loc14_ + 1;
                                 var _temp_140:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_cspace_max_2pow);
                                 if(uint(_loc9_) < uint(_temp_140))
                                 {
                                    si32(_loc9_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_qspace_max_2pow);
                                 }
                              }
                           }
                           else
                           {
                              si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_print_stats_2E_b);
                           }
                        }
                        else if(_loc8_ <= 87)
                        {
                           if(_loc8_ != 85)
                           {
                              if(_loc8_ != 86)
                              {
                                 §§goto(addr097a);
                              }
                              else
                              {
                                 si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_sysv_2E_b);
                              }
                           }
                           else
                           {
                              si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_utrace_2E_b);
                           }
                        }
                        else if(_loc8_ != 88)
                        {
                           if(_loc8_ != 90)
                           {
                              §§goto(addr097a);
                           }
                           else
                           {
                              si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_zero_2E_b);
                           }
                        }
                        else
                        {
                           si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_xmalloc_2E_b);
                        }
                     }
                     else if(_loc8_ <= 108)
                     {
                        if(_loc8_ <= 99)
                        {
                           if(_loc8_ != 97)
                           {
                              if(_loc8_ != 98)
                              {
                                 if(_loc8_ != 99)
                                 {
                                    §§goto(addr097a);
                                 }
                                 else
                                 {
                                    _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_cspace_max_2pow);
                                    _loc8_ = _loc9_ + -1;
                                    var _temp_142:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_qspace_max_2pow);
                                    if(uint(_loc8_) > uint(_temp_142))
                                    {
                                       if(uint(_loc9_) >= 7)
                                       {
                                          si32(_loc8_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_cspace_max_2pow);
                                       }
                                    }
                                 }
                              }
                           }
                           else
                           {
                              si8(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_abort_2E_b);
                           }
                        }
                        else if(_loc8_ <= 105)
                        {
                           if(_loc8_ != 100)
                           {
                              if(_loc8_ != 102)
                              {
                                 §§goto(addr097a);
                              }
                              else
                              {
                                 _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dirty_max);
                                 _loc14_ = _loc14_ >>> 1;
                                 si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dirty_max);
                              }
                           }
                           else
                           {
                              si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dss_2E_b);
                           }
                        }
                        else if(_loc8_ != 106)
                        {
                           if(_loc8_ != 107)
                           {
                              §§goto(addr097a);
                           }
                           else
                           {
                              _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_chunk_2pow);
                              if((uint(_loc9_)) >= 14)
                              {
                                 _loc14_ = _loc9_ + -1;
                                 si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_chunk_2pow);
                              }
                           }
                        }
                        else
                        {
                           si8(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_junk_2E_b);
                        }
                     }
                     else if(_loc8_ <= 116)
                     {
                        if(_loc8_ <= 111)
                        {
                           if(_loc8_ != 109)
                           {
                              if(_loc8_ != 110)
                              {
                                 §§goto(addr097a);
                              }
                              else
                              {
                                 _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_narenas_lshift);
                                 _loc14_ = _loc14_ + -1;
                                 si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_narenas_lshift);
                              }
                           }
                           else
                           {
                              si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_mmap_2E_b);
                           }
                        }
                        else if(_loc8_ != 112)
                        {
                           if(_loc8_ != 113)
                           {
                              §§goto(addr097a);
                           }
                           else
                           {
                              _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_qspace_max_2pow);
                              if((uint(_loc9_)) >= 5)
                              {
                                 _loc14_ = _loc9_ + -1;
                                 si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_qspace_max_2pow);
                              }
                           }
                        }
                        else
                        {
                           si8(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_print_stats_2E_b);
                        }
                     }
                     else if(_loc8_ <= 119)
                     {
                        if(_loc8_ != 117)
                        {
                           if(_loc8_ != 118)
                           {
                              §§goto(addr097a);
                           }
                           else
                           {
                              si8(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_sysv_2E_b);
                           }
                        }
                        else
                        {
                           si8(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_utrace_2E_b);
                        }
                     }
                     else if(_loc8_ != 120)
                     {
                        if(_loc8_ != 122)
                        {
                           §§goto(addr097a);
                        }
                        else
                        {
                           si8(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_zero_2E_b);
                        }
                     }
                     else
                     {
                        si8(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_xmalloc_2E_b);
                     }
                     §§goto(addr0f66);
                  }
               }
               while(_loc7_ += 1, _loc14_ = _loc4_ + _loc7_, _loc9_ = li8(_loc14_), _loc9_ != 0);
            }
            _loc2_ += 1;
         }
         while(_loc2_ != 3);
         _loc14_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dss_2E_b);
         if(_loc14_ == 1)
         {
            _loc14_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_mmap_2E_b);
            if(_loc14_ == 1)
            {
               si8(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_mmap_2E_b);
            }
         }
         _loc14_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_print_stats_2E_b);
         if(_loc14_ == 1)
         {
            _loc1_ -= 16;
            si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._malloc_print_stats,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_atexit();
            _loc1_ += 16;
         }
         _loc13_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_qspace_max_2pow);
         _loc19_ = 1;
         _loc24_ = _loc19_ << _loc13_;
         si32(_loc24_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._qspace_max);
         _loc14_ = _loc24_ + 63;
         _loc21_ = _loc14_ & -64;
         _loc18_ = _loc21_ + 64;
         if(_loc21_ != _loc24_)
         {
            _loc18_ = _loc21_;
         }
         si32(_loc18_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._cspace_min);
         _loc21_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_cspace_max_2pow);
         _loc22_ = _loc19_ << _loc21_;
         si32(_loc22_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._cspace_max);
         _loc14_ = _loc22_ + 255;
         _loc23_ = _loc14_ & -256;
         _loc3_ = _loc23_ + 256;
         if(_loc23_ != _loc22_)
         {
            _loc3_ = _loc23_;
         }
         si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sspace_min);
         si8(_loc19_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sspace_max_2E_b);
         _loc14_ = _loc22_ - _loc18_;
         _loc14_ = _loc14_ >>> 6;
         _loc20_ = _loc14_ + 1;
         var _loc17_:int = _loc24_ >>> 4;
         si32(_loc17_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nqbins);
         si32(_loc20_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ncbins);
         _loc14_ = _loc17_ + _loc14_;
         _loc20_ = 3840 - _loc3_;
         _loc20_ = _loc20_ >>> 8;
         _loc14_ += _loc20_;
         _loc14_ = _loc14_ + 5;
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nbins);
         loop35:
         while(true)
         {
            if(_loc13_ == 7)
            {
               _loc18_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._const_size2bin;
               if(_loc21_ == 9)
               {
                  break;
               }
            }
            _loc18_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
            _loc20_ = _loc18_ + 3904;
            _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_past_addr);
            while(true)
            {
               if(uint(_loc20_) > uint(_loc14_))
               {
                  _loc1_ -= 16;
                  si32(3904,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_base_pages_alloc();
                  _loc13_ = 1;
                  _loc1_ += 16;
                  _loc14_ = sample.MEncrypt.eax;
                  if(_loc14_ != 0)
                  {
                     break;
                  }
                  _loc18_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
               }
               _loc14_ = _loc18_ + 3904;
               si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
               _loc13_ = 1;
               if(_loc18_ != 0)
               {
                  si8(-1,_loc18_);
                  si8(0,_loc18_ + 1);
                  _loc21_ = _loc18_ + 1;
                  _loc3_ = 0;
                  do
                  {
                     _loc13_ = _loc3_ + 1;
                     _loc14_ = _loc13_ >>> 1;
                     _loc20_ = _loc14_ | _loc13_;
                     _loc14_ = _loc20_ >>> 2;
                     _loc20_ = _loc14_ | _loc20_;
                     _loc14_ = _loc20_ >>> 4;
                     _loc20_ = _loc14_ | _loc20_;
                     _loc14_ = _loc20_ >>> 8;
                     _loc14_ = _loc14_ | _loc20_;
                     _loc20_ = _loc14_ >>> 16;
                     _loc14_ = _loc20_ | _loc14_;
                     _loc14_ = _loc14_ + 1;
                     _loc24_ = _loc14_ >>> 2;
                     _loc23_ = 0;
                     if(_loc24_ != 0)
                     {
                        var _temp_184:* = int(_loc24_ + -1);
                        _loc14_ = (_loc20_ = _loc24_ ^ -1) & _temp_184;
                        _loc20_ = _loc14_ >>> 1;
                        var _temp_187:* = _loc20_ & 0x55555555;
                        _loc20_ = _loc14_ - _temp_187;
                        _loc20_ = (_loc20_ & 0x33333333) + ((_loc20_ >>>= 2) & 0x33333333);
                        var _temp_191:* = _loc20_ >>> 4;
                        _loc14_ = _loc20_ + _temp_191;
                        _loc14_ = _loc14_ & 0x0F0F0F0F;
                        _loc14_ = _loc14_ * 16843009;
                        _loc14_ = _loc14_ >>> 24;
                        _loc23_ = _loc14_ + 1;
                     }
                     _loc14_ = _loc21_ + _loc3_;
                     si8(_loc23_,_loc14_ + 1);
                     _loc3_ = _loc13_;
                  }
                  while(_loc13_ != 14);
                  _loc21_ = 31;
                  _loc13_ = 16;
                  _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._qspace_max);
                  if((uint(_loc14_)) >= 16)
                  {
                     do
                     {
                        _loc14_ = _loc18_ + _loc13_;
                        _loc20_ = _loc21_ >>> 4;
                        _loc20_ = _loc20_ + 2;
                        si8(_loc20_,_loc14_);
                        _loc21_ += 1;
                        _loc13_ += 1;
                        _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._qspace_max);
                     }
                     while(uint(_loc13_) <= uint(_loc14_));
                  }
                  _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._cspace_max);
                  if(uint(_loc13_) <= uint(_loc14_))
                  {
                     do
                     {
                        _loc14_ = _loc18_ + _loc13_;
                        _loc20_ = _loc13_ + 63;
                        _loc20_ = _loc20_ & 0x3FC0;
                        _loc17_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._cspace_min);
                        _loc20_ -= _loc17_;
                        _loc17_ = _loc20_ >>> 6;
                        _loc20_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nqbins);
                        _loc20_ = _loc20_ + _loc17_;
                        _loc20_ = _loc20_ + 3;
                        si8(_loc20_,_loc14_);
                        _loc13_ += 1;
                        _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._cspace_max);
                     }
                     while(uint(_loc13_) <= uint(_loc14_));
                  }
                  _loc21_ = 3840;
                  _loc14_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sspace_max_2E_b);
                  if(_loc14_ == 0)
                  {
                     _loc21_ = 0;
                  }
                  if(uint(_loc13_) <= uint(_loc21_))
                  {
                     while(true)
                     {
                        _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ncbins);
                        _loc20_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nqbins);
                        _loc14_ = _loc20_ + _loc14_;
                        _loc20_ = _loc13_ + 255;
                        _loc20_ = _loc20_ & 0xFF00;
                        _loc17_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sspace_min);
                        _loc20_ -= _loc17_;
                        _loc20_ = _loc20_ >>> 8;
                        _loc14_ += _loc20_;
                        _loc14_ = _loc14_ + 3;
                        _loc20_ = _loc18_ + _loc13_;
                        si8(_loc14_,_loc20_);
                        _loc21_ = 3840;
                        _loc14_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sspace_max_2E_b);
                        if(_loc14_ == 0)
                        {
                           _loc21_ = 0;
                        }
                        _loc13_ += 1;
                        if((uint(_loc13_)) > uint(_loc21_))
                        {
                           break loop35;
                        }
                     }
                  }
                  break loop35;
               }
               break;
            }
         }
         si32(_loc18_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._size2bin);
         _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_chunk_2pow);
         _loc13_ = _loc19_ << _loc14_;
         si32(_loc13_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize);
         _loc14_ = _loc13_ + -1;
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask);
         _loc14_ = _loc13_ >>> 12;
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunk_npages);
         _loc14_ *= 12;
         _loc18_ = _loc14_ + 16;
         _loc14_ = _loc18_ & 0x0FFC;
         if(_loc14_ == 0)
         {
            _loc19_ = 0;
         }
         _loc14_ = _loc18_ >>> 12;
         _loc20_ = _loc19_ & 1;
         _loc14_ = _loc20_ + _loc14_;
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_chunk_header_npages);
         _loc14_ <<= 12;
         _loc14_ = _loc13_ - _loc14_;
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_maxclass);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge_mtx);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge_mtx + 4);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge_mtx + 8);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge_mtx + 12);
         _loc14_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge + 4;
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge);
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge + 12);
         _loc14_ &= -2;
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge + 16);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_mtx);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_mtx + 4);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_mtx + 8);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_mtx + 12);
         _loc19_ = sample.MEncrypt.ram.length;
         if(_loc19_ == -1)
         {
            si32(12,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
         }
         si32(_loc19_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_base);
         si32(_loc19_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_prev);
         si32(_loc19_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_max);
         _loc14_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4;
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad);
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4);
         _loc14_ &= -2;
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 8);
         _loc14_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad + 4;
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad);
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad + 12);
         _loc14_ &= -2;
         si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_ad + 16);
         _loc14_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dss_2E_b);
         if(_loc14_ == 0)
         {
            _loc1_ -= 16;
            si32(0,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_base_pages_alloc();
            _loc1_ += 16;
         }
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_mtx);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_mtx + 4);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_mtx + 8);
         si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_mtx + 12);
         _loc18_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_narenas_lshift);
         _loc19_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ncpus);
         if((uint(_loc19_)) >= 2)
         {
            _loc18_ += 1;
            si32(_loc18_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_narenas_lshift);
         }
         si32(_loc19_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._narenas);
         while(true)
         {
            if(_loc18_ >= 1)
            {
               _loc18_ = _loc19_ << _loc18_;
               if((uint(_loc18_)) > uint(_loc19_))
               {
                  si32(_loc18_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._narenas);
                  _loc19_ = _loc18_;
               }
               _loc14_ = _loc19_ << 2;
               _loc18_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize);
               if(uint(_loc14_) > uint(_loc18_))
               {
                  _loc19_ = _loc18_ >>> 2;
                  si32(_loc19_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._narenas);
               }
            }
            else if(_loc18_ <= -1)
            {
               var _temp_233:* = int(0 - _loc18_);
               _loc18_ = _loc19_ >>> _temp_233;
               if((uint(_loc18_)) < uint(_loc19_))
               {
                  si32(_loc18_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._narenas);
                  _loc19_ = _loc18_;
               }
               if(_loc19_ == 0)
               {
                  _loc19_ = 1;
                  si32(_loc19_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._narenas);
                  break;
               }
            }
            _loc13_ = 1;
            if(uint(_loc19_) <= 1)
            {
               break;
            }
            while(true)
            {
               _loc18_ = 263;
               if(uint(_loc13_) >= 56)
               {
                  break;
               }
               var _temp_238:* = _loc13_ << 2;
               _loc14_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._primes_2E_11878 + _temp_238;
               _loc18_ = li32(_loc14_);
               if((uint(_loc18_)) > uint(_loc19_))
               {
                  break;
               }
               _loc13_ += 1;
            }
            si32(_loc18_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._narenas);
            _loc19_ = _loc18_;
            break;
         }
         _loc14_ = _loc19_ << 2;
         _loc14_ = _loc14_ + 63;
         _loc18_ = _loc14_ & -64;
         _loc19_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
         _loc14_ = _loc18_ + _loc19_;
         _loc20_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_past_addr);
         loop38:
         while(true)
         {
            if(uint(_loc14_) > uint(_loc20_))
            {
               _loc1_ -= 16;
               si32(_loc18_,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_base_pages_alloc();
               _loc1_ += 16;
               _loc14_ = sample.MEncrypt.eax;
               if(_loc14_ != 0)
               {
                  si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arenas);
                  _loc13_ = 1;
                  break;
               }
               _loc19_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
            }
            _loc14_ = _loc19_ + _loc18_;
            si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
            si32(_loc19_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arenas);
            _loc13_ = 1;
            if(_loc19_ == 0)
            {
               break;
            }
            var _temp_246:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._narenas);
            _loc1_ -= 16;
            _loc14_ = _temp_246 << 2;
            si32(_loc14_,_loc1_ + 8);
            si32(0,_loc1_ + 4);
            si32(_loc19_,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt.Fmemset();
            _loc1_ += 16;
            _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nbins);
            _loc14_ = _loc14_ * 40;
            _loc14_ = _loc14_ + 123;
            _loc18_ = _loc14_ & -64;
            _loc19_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
            var _temp_252:* = int(_loc18_ + _loc19_);
            _loc20_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_past_addr);
            while(true)
            {
               if(uint(_temp_252) > uint(_loc20_))
               {
                  _loc1_ -= 16;
                  si32(_loc18_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_base_pages_alloc();
                  _loc1_ += 16;
                  _loc14_ = sample.MEncrypt.eax;
                  if(_loc14_ != 0)
                  {
                     break;
                  }
                  _loc19_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
               }
               _loc14_ = _loc19_ + _loc18_;
               si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
               if(_loc19_ != 0)
               {
                  _loc14_ = _loc19_ + 8;
                  si32(_loc14_,_loc19_ + 4);
                  si32(_loc14_,_loc19_ + 12);
                  _loc14_ &= -2;
                  si32(_loc14_,_loc19_ + 16);
                  si32(0,_loc19_ + 36);
                  si32(0,_loc19_ + 40);
                  _loc14_ = _loc19_ + 48;
                  si32(_loc14_,_loc19_ + 44);
                  si32(_loc14_,_loc19_ + 48);
                  _loc14_ &= -2;
                  si32(_loc14_,_loc19_ + 52);
                  si32(0,_loc19_ + 60);
                  _loc14_ = _loc19_ + 68;
                  si32(_loc14_,_loc19_ + 64);
                  si32(_loc14_,_loc19_ + 68);
                  _loc14_ &= -2;
                  si32(_loc14_,_loc19_ + 72);
                  si32(2,_loc19_ + 80);
                  _loc1_ -= 16;
                  si32(4096,_loc1_ + 4);
                  _loc14_ = _loc19_ + 60;
                  si32(_loc14_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_bin_run_size_calc();
                  _loc1_ += 16;
                  var _temp_266:* = sample.MEncrypt.eax;
                  si32(0,_loc19_ + 100);
                  _loc20_ = _loc19_ + 108;
                  si32(_loc20_,_loc19_ + 104);
                  si32(_loc20_,_loc19_ + 108);
                  _loc20_ &= -2;
                  si32(_loc20_,_loc19_ + 112);
                  si32(4,_loc19_ + 120);
                  _loc1_ -= 16;
                  si32(_temp_266,_loc1_ + 4);
                  _loc14_ = _loc19_ + 100;
                  si32(_loc14_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_bin_run_size_calc();
                  _loc1_ += 16;
                  var _temp_271:* = sample.MEncrypt.eax;
                  si32(0,_loc19_ + 140);
                  _loc20_ = _loc19_ + 148;
                  si32(_loc20_,_loc19_ + 144);
                  si32(_loc20_,_loc19_ + 148);
                  _loc20_ &= -2;
                  si32(_loc20_,_loc19_ + 152);
                  si32(8,_loc19_ + 160);
                  _loc1_ -= 16;
                  si32(_temp_271,_loc1_ + 4);
                  _loc14_ = _loc19_ + 140;
                  si32(_loc14_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_bin_run_size_calc();
                  _loc1_ += 16;
                  _loc18_ = sample.MEncrypt.eax;
                  _loc13_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nqbins);
                  _loc14_ = _loc13_ + 3;
                  if((uint(_loc14_)) >= 4)
                  {
                     _loc3_ = _loc19_ + 180;
                     _loc23_ = _loc19_ + 188;
                     _loc16_ = 3;
                     _loc21_ = 16;
                     _loc24_ = 0;
                     do
                     {
                        _loc14_ = _loc19_ + _loc24_;
                        si32(0,_loc14_ + 180);
                        _loc20_ = _loc23_ + _loc24_;
                        si32(_loc20_,_loc14_ + 184);
                        _loc20_ = _loc23_ + _loc24_;
                        si32(_loc20_,_loc14_ + 188);
                        _loc20_ = _loc23_ + _loc24_;
                        _loc20_ = _loc20_ & -2;
                        si32(_loc20_,_loc14_ + 192);
                        si32(_loc21_,_loc14_ + 200);
                        _loc1_ -= 16;
                        si32(_loc18_,_loc1_ + 4);
                        _loc14_ = _loc3_ + _loc24_;
                        si32(_loc14_,_loc1_);
                        sample.MEncrypt.ESP = _loc1_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_bin_run_size_calc();
                        _loc21_ += 16;
                        _loc24_ += 40;
                        _loc16_ += 1;
                        _loc1_ += 16;
                        _loc18_ = sample.MEncrypt.eax;
                     }
                     while(_loc13_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nqbins), _loc14_ = _loc13_ + 3, (uint(_loc14_)) > uint(_loc16_));
                  }
                  _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ncbins);
                  _loc14_ = _loc13_ + _loc14_;
                  _loc14_ = _loc14_ + 3;
                  if((uint(_loc14_)) > uint(_loc16_))
                  {
                     var _temp_286:* = int(_loc16_ * 40);
                     _loc13_ = _loc19_ + _temp_286;
                     _loc24_ = 68;
                     _loc21_ = 60;
                     _loc3_ = 0;
                     do
                     {
                        _loc14_ = _loc3_ * 10;
                        _loc14_ = _loc14_ << 2;
                        _loc14_ = _loc13_ + _loc14_;
                        si32(0,_loc14_ + 60);
                        _loc20_ = _loc13_ + _loc24_;
                        si32(_loc20_,_loc14_ + 64);
                        si32(_loc20_,_loc14_ + 68);
                        _loc20_ &= -2;
                        si32(_loc20_,_loc14_ + 72);
                        _loc20_ = _loc16_ + _loc3_;
                        _loc17_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nqbins);
                        _loc20_ -= _loc17_;
                        _loc17_ = _loc20_ << 6;
                        _loc20_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._cspace_min);
                        _loc20_ = _loc20_ + _loc17_;
                        _loc20_ = _loc20_ + -192;
                        si32(_loc20_,_loc14_ + 80);
                        _loc1_ -= 16;
                        si32(_loc18_,_loc1_ + 4);
                        _loc14_ = _loc13_ + _loc21_;
                        si32(_loc14_,_loc1_);
                        _loc3_ += 1;
                        _loc23_ = _loc16_ + _loc3_;
                        sample.MEncrypt.ESP = _loc1_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_bin_run_size_calc();
                        _loc1_ += 16;
                        _loc18_ = sample.MEncrypt.eax;
                        _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ncbins);
                        _loc20_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nqbins);
                        _loc14_ = _loc20_ + _loc14_;
                        _loc14_ = _loc14_ + 3;
                        _loc21_ += 40;
                        _loc24_ += 40;
                     }
                     while(uint(_loc14_) > uint(_loc23_));
                     _loc16_ = _loc23_;
                  }
                  _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nbins);
                  if(uint(_loc16_) < uint(_loc14_))
                  {
                     var _temp_298:* = int(_loc16_ * 40);
                     _loc24_ = _loc19_ + _temp_298;
                     _loc21_ = 68;
                     _loc3_ = 60;
                     _loc13_ = 0;
                     do
                     {
                        _loc14_ = _loc13_ * 10;
                        _loc14_ = _loc14_ << 2;
                        _loc14_ = _loc24_ + _loc14_;
                        si32(0,_loc14_ + 60);
                        _loc20_ = _loc24_ + _loc21_;
                        si32(_loc20_,_loc14_ + 64);
                        si32(_loc20_,_loc14_ + 68);
                        _loc20_ &= -2;
                        si32(_loc20_,_loc14_ + 72);
                        _loc20_ = _loc16_ + _loc13_;
                        _loc17_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nqbins);
                        _loc17_ = 0 - _loc17_;
                        var _loc15_:int = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ncbins);
                        _loc17_ -= _loc15_;
                        _loc20_ += _loc17_;
                        _loc17_ = _loc20_ << 8;
                        _loc20_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sspace_min);
                        _loc20_ = _loc20_ + _loc17_;
                        _loc20_ = _loc20_ + -768;
                        si32(_loc20_,_loc14_ + 80);
                        _loc1_ -= 16;
                        si32(_loc18_,_loc1_ + 4);
                        _loc14_ = _loc24_ + _loc3_;
                        si32(_loc14_,_loc1_);
                        _loc13_ += 1;
                        _loc14_ = _loc16_ + _loc13_;
                        sample.MEncrypt.ESP = _loc1_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_bin_run_size_calc();
                        _loc3_ += 40;
                        _loc21_ += 40;
                        _loc1_ += 16;
                        _loc18_ = sample.MEncrypt.eax;
                        _loc20_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._nbins);
                     }
                     while(uint(_loc14_) < uint(_loc20_));
                  }
                  _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arenas);
                  si32(_loc19_,_loc14_);
                  addr22f2:
                  _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arenas);
                  _loc14_ = li32(_loc14_);
                  _loc13_ = 1;
                  if(_loc14_ != 0)
                  {
                     si8(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._malloc_initialized_2E_b);
                     _loc13_ = 0;
                  }
                  break loop38;
               }
               break;
            }
            _loc16_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___progname);
            _loc19_ = _loc16_ & -4;
            _loc20_ = li32(_loc19_);
            _loc14_ = _loc20_ + -16843009;
            _loc20_ &= -2139062144;
            _loc20_ = _loc20_ ^ -2139062144;
            _loc14_ = _loc20_ & _loc14_;
            if(_loc14_ != 0)
            {
               _loc21_ = _loc19_ + 4;
               _loc13_ = 0;
               while(true)
               {
                  _loc18_ = _loc16_ + _loc13_;
                  if((uint(_loc18_)) < uint(_loc21_))
                  {
                     _loc14_ = li8(_loc18_);
                     if(_loc14_ == 0)
                     {
                        break;
                     }
                     _loc13_ += 1;
                     continue;
                  }
               }
               addr1e65:
               _loc1_ -= 16;
               si32(_loc13_,_loc1_ + 8);
               si32(_loc16_,_loc1_ + 4);
               si32(2,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
               _loc1_ += 16;
               _loc16_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str4054 & -4;
               _loc20_ = li32(_loc16_);
               _loc14_ = _loc20_ + -16843009;
               _loc20_ &= -2139062144;
               _loc20_ = _loc20_ ^ -2139062144;
               _loc14_ = _loc20_ & _loc14_;
               _loc18_ = _loc16_ + 4;
               _loc19_ = 0;
               if(_loc14_ != 0)
               {
                  do
                  {
                     _loc14_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str4054 + _loc19_;
                     _loc18_ = _loc16_ + 4;
                     if(uint(_loc14_) < uint(_loc18_))
                     {
                        continue;
                     }
                  }
                  while(_loc13_ = _loc16_ + 4, _loc18_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str4054, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str4054) <= uint(_loc13_))
                  {
                     _loc18_ = _loc13_;
                  }, _loc14_ = _loc18_ ^ -1, _loc18_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str4054 + _loc14_, if((uint(_loc18_)) <= 4294967259)
                  {
                     _loc18_ = -37;
                  }, _loc18_ ^= -1, _loc19_ += 1, _loc19_ != 37);
                  addr2009:
                  _loc1_ -= 16;
                  si32(_loc18_,_loc1_ + 8);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str4054,_loc1_ + 4);
                  si32(2,_loc1_);
                  _loc19_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242 & -4;
                  _loc18_ = _loc19_ + 4;
                  _loc16_ = 0;
                  _loc13_ = 1;
                  if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242) < uint(_loc18_))
                  {
                     _loc13_ = _loc16_;
                  }
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                  _loc1_ += 16;
                  _loc20_ = li32(_loc19_);
                  _loc14_ = _loc20_ + -16843009;
                  loop40:
                  while(true)
                  {
                     _loc20_ &= -2139062144;
                     _loc20_ = _loc20_ ^ -2139062144;
                     _loc14_ = _loc20_ & _loc14_;
                     if(_loc14_ != 0)
                     {
                        var _temp_331:* = _loc13_ & 1;
                        _loc13_ = _loc16_;
                        if(_temp_331 == 0)
                        {
                           break;
                        }
                     }
                     while(true)
                     {
                        _loc13_ = li32(_loc18_);
                        _loc14_ = _loc13_ + -16843009;
                        _loc20_ = _loc13_ & -2139062144;
                        _loc20_ = _loc20_ ^ -2139062144;
                        _loc14_ = _loc20_ & _loc14_;
                        if(_loc14_ != 0)
                        {
                           _loc14_ = _loc13_ & 0xFF;
                           if(_loc14_ == 0)
                           {
                              _loc13_ = _loc18_ - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242;
                              break loop40;
                           }
                           _loc14_ = li8(_loc18_ + 1);
                           if(_loc14_ == 0)
                           {
                              var _temp_338:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc13_ = _loc18_ + _temp_338;
                              break loop40;
                           }
                           _loc14_ = li8(_loc18_ + 2);
                           if(_loc14_ == 0)
                           {
                              var _temp_340:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc13_ = _loc18_ + _temp_340;
                              break loop40;
                           }
                           _loc14_ = li8(_loc18_ + 3);
                           if(_loc14_ == 0)
                           {
                              var _temp_342:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc13_ = _loc18_ + _temp_342;
                              break loop40;
                           }
                        }
                        _loc18_ += 4;
                     }
                     break;
                  }
                  _loc1_ -= 16;
                  si32(_loc13_,_loc1_ + 8);
                  si32(2,_loc1_);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242,_loc1_ + 4);
                  _loc18_ = _loc19_ + 4;
                  _loc13_ = 1;
                  if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242) < uint(_loc18_))
                  {
                     _loc13_ = _loc16_;
                  }
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                  _loc1_ += 16;
                  _loc20_ = li32(_loc19_);
                  _loc14_ = _loc20_ + -16843009;
                  loop41:
                  while(true)
                  {
                     _loc20_ &= -2139062144;
                     _loc20_ = _loc20_ ^ -2139062144;
                     _loc14_ = _loc20_ & _loc14_;
                     if(_loc14_ != 0)
                     {
                        _loc14_ = _loc13_ & 1;
                        if(_loc14_ == 0)
                        {
                           break;
                        }
                     }
                     while(true)
                     {
                        _loc16_ = li32(_loc18_);
                        _loc14_ = _loc16_ + -16843009;
                        _loc20_ = _loc16_ & -2139062144;
                        _loc20_ = _loc20_ ^ -2139062144;
                        _loc14_ = _loc20_ & _loc14_;
                        if(_loc14_ != 0)
                        {
                           _loc14_ = _loc16_ & 0xFF;
                           if(_loc14_ == 0)
                           {
                              _loc16_ = _loc18_ - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242;
                              break loop41;
                           }
                           _loc14_ = li8(_loc18_ + 1);
                           if(_loc14_ == 0)
                           {
                              var _temp_355:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc16_ = _loc18_ + _temp_355;
                              break loop41;
                           }
                           _loc14_ = li8(_loc18_ + 2);
                           if(_loc14_ == 0)
                           {
                              var _temp_357:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc16_ = _loc18_ + _temp_357;
                              break loop41;
                           }
                           _loc14_ = li8(_loc18_ + 3);
                           if(_loc14_ == 0)
                           {
                              var _temp_359:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc16_ = _loc18_ + _temp_359;
                              break loop41;
                           }
                        }
                        _loc18_ += 4;
                     }
                     break;
                  }
                  _loc1_ -= 16;
                  si32(_loc16_,_loc1_ + 8);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242,_loc1_ + 4);
                  si32(2,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                  _loc1_ += 16;
                  _loc14_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_abort_2E_b);
                  if(_loc14_ == 1)
                  {
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_abort();
                  }
                  §§goto(addr22f2);
               }
               while(true)
               {
                  _loc16_ = li32(_loc18_);
                  _loc14_ = _loc16_ + -16843009;
                  _loc20_ = _loc16_ & -2139062144;
                  _loc20_ = _loc20_ ^ -2139062144;
                  _loc14_ = _loc20_ & _loc14_;
                  if(_loc14_ != 0)
                  {
                     _loc14_ = _loc16_ & 0xFF;
                     if(_loc14_ == 0)
                     {
                        _loc18_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str4054;
                        break;
                     }
                     _loc14_ = li8(_loc18_ + 1);
                     if(_loc14_ == 0)
                     {
                        var _temp_369:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str4054);
                        _loc18_ += _temp_369;
                        break;
                     }
                     _loc14_ = li8(_loc18_ + 2);
                     if(_loc14_ == 0)
                     {
                        var _temp_371:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str4054);
                        _loc18_ += _temp_371;
                        break;
                     }
                     _loc14_ = li8(_loc18_ + 3);
                     if(_loc14_ == 0)
                     {
                        var _temp_373:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str4054);
                        _loc18_ += _temp_373;
                        break;
                     }
                  }
                  _loc18_ += 4;
               }
               §§goto(addr2009);
            }
            _loc18_ = _loc19_ + 4;
            while(true)
            {
               _loc19_ = li32(_loc18_);
               _loc14_ = _loc19_ + -16843009;
               _loc20_ = _loc19_ & -2139062144;
               _loc20_ = _loc20_ ^ -2139062144;
               _loc14_ = _loc20_ & _loc14_;
               if(_loc14_ != 0)
               {
                  _loc14_ = _loc19_ & 0xFF;
                  if(_loc14_ == 0)
                  {
                     _loc13_ = _loc18_ - _loc16_;
                     break;
                  }
                  _loc14_ = li8(_loc18_ + 1);
                  if(_loc14_ == 0)
                  {
                     _loc14_ = 1 - _loc16_;
                     _loc13_ = _loc14_ + _loc18_;
                     break;
                  }
                  _loc14_ = li8(_loc18_ + 2);
                  if(_loc14_ == 0)
                  {
                     _loc14_ = 2 - _loc16_;
                     _loc13_ = _loc14_ + _loc18_;
                     break;
                  }
                  _loc14_ = li8(_loc18_ + 3);
                  if(_loc14_ == 0)
                  {
                     _loc14_ = 3 - _loc16_;
                     _loc13_ = _loc14_ + _loc18_;
                     break;
                  }
               }
               _loc18_ += 4;
            }
            §§goto(addr1e65);
         }
      }
      sample.MEncrypt.eax = _loc13_;
      _loc1_ = _loc25_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

