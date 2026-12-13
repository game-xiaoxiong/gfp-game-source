package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.si8;
   import avm2.intrinsics.memory.sxi8;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.F_malloc;
   import sample.MEncrypt.Fmemcpy;
   import sample.MEncrypt.eax;
   
   public function F_strerror_r() : void
   {
      var _temp_1:* = this;
      var _loc22_:int = 0;
      var _loc7_:int = 0;
      var _loc5_:int = 0;
      var _loc3_:int = 0;
      var _loc9_:int = 0;
      var _loc10_:int = 0;
      var _loc8_:int = 0;
      var _loc16_:int = 0;
      var _loc18_:int = 0;
      var _loc6_:int = 0;
      var _loc2_:int = 0;
      var _loc19_:int = 0;
      var _loc11_:int = 0;
      var _loc4_:int = 0;
      var _loc13_:int = 0;
      var _loc12_:int = 0;
      var _loc20_:int = 0;
      var _loc21_:int = 0;
      var _loc14_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc22_ = _loc1_;
      _loc1_ -= 1168;
      _loc2_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str172;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
      _loc5_ = li32(_loc22_ + 4);
      _loc7_ = li32(_loc22_);
      while(true)
      {
         _loc9_ = li8(_loc2_);
         if(_loc9_ == 0)
         {
            break;
         }
         if(_loc9_ == 47)
         {
            if(_loc2_ != 0)
            {
               _loc1_ -= 16;
               si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str172,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_load_msgcat();
               _loc1_ += 16;
               _loc11_ = sample.MEncrypt.eax;
               §§goto(addr0d72);
            }
            break;
         }
         _loc2_ += 1;
      }
      _loc2_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 192);
      loop30:
      while(true)
      {
         if(_loc2_ != 0)
         {
            _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 192;
            _loc13_ = _loc9_ & -4;
            var _loc15_:int = li32(_loc13_);
            var _temp_36:* = int(_loc15_ + -16843009);
            var _temp_37:* = (_loc15_ = (_loc15_ &= -2139062144) ^ -2139062144) & _temp_36;
            _loc11_ = _loc13_ + 4;
            _loc19_ = 0;
            if(_temp_37 != 0)
            {
               while(true)
               {
                  _loc6_ = _loc9_ + _loc19_;
                  _loc11_ = _loc13_ + 4;
                  if(uint(_loc6_) < uint(_loc11_))
                  {
                     var _loc17_:int = li8(_loc6_);
                     if(_loc17_ == 0)
                     {
                        break;
                     }
                     _loc19_ += 1;
                     continue;
                  }
               }
               addr022d:
               if(uint(_loc19_) <= 31)
               {
                  _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 193;
                  _loc6_ = _loc2_;
                  loop31:
                  while(true)
                  {
                     if(_loc2_ == 46)
                     {
                        _loc19_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 193);
                        if(_loc19_ == 0)
                        {
                           break;
                        }
                        _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 193;
                        _loc6_ = 46;
                        if(_loc19_ == 46)
                        {
                           _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 193;
                           var _temp_41:* = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 194);
                           _loc6_ = _loc2_;
                           if(_temp_41 == 0)
                           {
                              break;
                           }
                        }
                     }
                     while(true)
                     {
                        _loc2_ = _loc6_ & 0xFF;
                        if(_loc2_ == 0)
                        {
                           break loop30;
                        }
                        if(_loc2_ == 47)
                        {
                           _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 192;
                           if(_loc11_ != 1)
                           {
                              break loop31;
                           }
                           break loop30;
                        }
                        var _temp_42:* = int(_loc11_ + 1);
                        _loc6_ = li8(_loc11_);
                        _loc11_ += 1;
                     }
                     break loop30;
                  }
               }
               addr02d3:
               _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str1200;
               break;
            }
            while(true)
            {
               _loc6_ = li32(_loc11_);
               _loc17_ = _loc6_ + -16843009;
               _loc15_ = _loc6_ & -2139062144;
               _loc15_ = _loc15_ ^ -2139062144;
               _loc17_ = _loc15_ & _loc17_;
               if(_loc17_ != 0)
               {
                  _loc17_ = _loc6_ & 0xFF;
                  if(_loc17_ == 0)
                  {
                     var _temp_48:* = int(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 192);
                     _loc19_ = _loc11_ - _temp_48;
                     break;
                  }
                  _loc17_ = li8(_loc11_ + 1);
                  if(_loc17_ == 0)
                  {
                     var _temp_50:* = int(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 192);
                     var _temp_51:* = int(1 - _temp_50);
                     _loc19_ = _loc11_ + _temp_51;
                     break;
                  }
                  _loc17_ = li8(_loc11_ + 2);
                  if(_loc17_ == 0)
                  {
                     var _temp_53:* = int(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 192);
                     var _temp_54:* = int(2 - _temp_53);
                     _loc19_ = _loc11_ + _temp_54;
                     break;
                  }
                  _loc17_ = li8(_loc11_ + 3);
                  if(_loc17_ == 0)
                  {
                     var _temp_56:* = int(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._current_categories + 192);
                     var _temp_57:* = int(3 - _temp_56);
                     _loc19_ = _loc11_ + _temp_57;
                     break;
                  }
               }
               _loc11_ += 4;
            }
            §§goto(addr022d);
         }
         §§goto(addr02d3);
      }
      _loc6_ = _loc9_ & -4;
      _loc15_ = li32(_loc6_);
      _loc17_ = _loc15_ + -16843009;
      _loc15_ &= -2139062144;
      _loc15_ = _loc15_ ^ -2139062144;
      _loc17_ = _loc15_ & _loc17_;
      if(_loc17_ != 0)
      {
         _loc19_ = _loc6_ + 4;
         _loc2_ = 0;
         while(true)
         {
            _loc11_ = _loc9_ + _loc2_;
            if((uint(_loc11_)) < uint(_loc19_))
            {
               _loc17_ = li8(_loc11_);
               if(_loc17_ == 0)
               {
                  break;
               }
               _loc2_ += 1;
               continue;
            }
         }
         §§goto(addr03fa);
      }
      _loc2_ = _loc6_ + 4;
      while(true)
      {
         _loc11_ = li32(_loc2_);
         _loc17_ = _loc11_ + -16843009;
         _loc15_ = _loc11_ & -2139062144;
         _loc15_ = _loc15_ ^ -2139062144;
         _loc17_ = _loc15_ & _loc17_;
         if(_loc17_ != 0)
         {
            _loc17_ = _loc11_ & 0xFF;
            if(_loc17_ == 0)
            {
               _loc2_ -= _loc9_;
               break;
            }
            _loc17_ = li8(_loc2_ + 1);
            if(_loc17_ == 0)
            {
               _loc17_ = 1 - _loc9_;
               _loc2_ = _loc17_ + _loc2_;
               break;
            }
            _loc17_ = li8(_loc2_ + 2);
            if(_loc17_ == 0)
            {
               _loc17_ = 2 - _loc9_;
               _loc2_ = _loc17_ + _loc2_;
               break;
            }
            _loc17_ = li8(_loc2_ + 3);
            if(_loc17_ == 0)
            {
               _loc17_ = 3 - _loc9_;
               _loc2_ = _loc17_ + _loc2_;
               break;
            }
         }
         _loc2_ += 4;
      }
      addr03fa:
      _loc1_ -= 16;
      _loc6_ = _loc2_ + 1;
      si32(_loc6_,_loc1_);
      sample.MEncrypt.ESP = _loc1_;
      sample.MEncrypt.F_malloc();
      _loc11_ = -1;
      _loc1_ += 16;
      _loc2_ = sample.MEncrypt.eax;
      if(_loc2_ != 0)
      {
         _loc1_ -= 16;
         si32(_loc6_,_loc1_ + 8);
         si32(_loc9_,_loc1_ + 4);
         si32(_loc2_,_loc1_);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt.Fmemcpy();
         _loc1_ += 16;
         _loc11_ = _loc2_;
         while(true)
         {
            _loc19_ = li8(_loc11_);
            _loc6_ = _loc2_;
            if(_loc19_ == 0)
            {
               break;
            }
            if(_loc19_ == 64)
            {
               _loc6_ = _loc2_;
               if(_loc11_ != 0)
               {
                  si8(0,_loc11_);
                  _loc6_ = _loc2_;
               }
               break;
            }
            _loc11_ += 1;
         }
         while(true)
         {
            _loc13_ = li8(_loc6_);
            _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str2201;
            _loc19_ = _loc2_;
            if(_loc13_ == 0)
            {
               break;
            }
            if(_loc13_ == 95)
            {
               _loc11_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str2201;
               _loc19_ = _loc2_;
               if(_loc6_ != 0)
               {
                  si8(0,_loc6_);
                  _loc11_ = _loc19_ = _loc6_ + 1;
               }
               break;
            }
            _loc6_ += 1;
         }
         while(true)
         {
            _loc13_ = li8(_loc19_);
            _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str2201;
            if(_loc13_ == 0)
            {
               break;
            }
            if(_loc13_ == 46)
            {
               _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str2201;
               if(_loc19_ != 0)
               {
                  si8(0,_loc19_);
                  _loc6_ = _loc19_ + 1;
               }
               break;
            }
            _loc19_ += 1;
         }
         _loc13_ = 1;
         for(; (_loc19_ = li8((_loc17_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str3202 + _loc13_) - 1)) != 61; _loc13_ += 1)
         {
            if(_loc19_ != 0)
            {
               continue;
            }
            if(_loc13_ == 1)
            {
               break;
            }
            addr0689:
            _loc19_ = 0;
            _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._environ);
            if(_loc4_ != 0)
            {
               _loc10_ = li32(_loc4_);
               _loc19_ = 0;
               if(_loc10_ != 0)
               {
                  loop32:
                  while(true)
                  {
                     if(_loc13_ == 1)
                     {
                        _loc4_ += 4;
                        while(true)
                        {
                           _loc19_ = 0;
                           if(_loc10_ == 0)
                           {
                              break loop32;
                           }
                           _loc17_ = _loc10_ + _loc13_;
                           _loc17_ = li8(_loc17_ - 1);
                           if(_loc17_ != 61)
                           {
                              continue;
                           }
                           var _temp_73:* = int(_loc4_ + 4);
                           _loc10_ = li32(_loc4_);
                           _loc4_ += 4;
                        }
                        break;
                     }
                     _loc8_ = _loc4_ + 4;
                     loop10:
                     while(true)
                     {
                        _loc19_ = 0;
                        if(_loc10_ == 0)
                        {
                           break loop32;
                        }
                        while(true)
                        {
                           _loc17_ = _loc10_ - _loc19_;
                           _loc4_ = li8(_loc17_);
                           _loc17_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str3202 - _loc19_;
                           _loc17_ = li8(_loc17_);
                           if(_loc4_ == _loc17_)
                           {
                              if(_loc4_ == 0)
                              {
                                 break;
                              }
                              var _temp_79:* = int(_loc13_ + _loc19_);
                              _loc19_ += -1;
                              if(_temp_79 == 2)
                              {
                                 break;
                              }
                              continue;
                           }
                           continue loop10;
                        }
                        _loc17_ = _loc10_ + _loc13_;
                        _loc17_ = li8(_loc17_ - 1);
                        if(_loc17_ != 61)
                        {
                           continue;
                        }
                        _loc17_ = _loc8_ + 4;
                        _loc10_ = li32(_loc8_);
                        _loc8_ = _loc17_;
                     }
                     break;
                     _loc19_ = _loc10_ + _loc13_;
                     break;
                  }
               }
            }
            _loc13_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str4203;
            _loc10_ = 0;
            if(_loc19_ != _loc10_)
            {
               _loc13_ = _loc19_;
            }
            _loc19_ = _loc13_ & -4;
            _loc15_ = li32(_loc19_);
            _loc17_ = _loc15_ + -16843009;
            _loc15_ &= -2139062144;
            _loc15_ = _loc15_ ^ -2139062144;
            _loc17_ = _loc15_ & _loc17_;
            if(_loc17_ != 0)
            {
               _loc8_ = _loc19_ + 4;
               while(true)
               {
                  _loc4_ = _loc13_ + _loc10_;
                  if((uint(_loc4_)) < uint(_loc8_))
                  {
                     _loc17_ = li8(_loc4_);
                     if(_loc17_ == 0)
                     {
                        break;
                     }
                     _loc10_ += 1;
                     continue;
                  }
               }
               §§goto(addr07cf);
            }
            _loc19_ += 4;
            while(true)
            {
               _loc10_ = li32(_loc19_);
               _loc17_ = _loc10_ + -16843009;
               _loc15_ = _loc10_ & -2139062144;
               _loc15_ = _loc15_ ^ -2139062144;
               _loc17_ = _loc15_ & _loc17_;
               if(_loc17_ != 0)
               {
                  _loc17_ = _loc10_ & 0xFF;
                  if(_loc17_ == 0)
                  {
                     _loc10_ = _loc19_ - _loc13_;
                     break;
                  }
                  _loc17_ = li8(_loc19_ + 1);
                  if(_loc17_ == 0)
                  {
                     _loc17_ = 1 - _loc13_;
                     _loc10_ = _loc17_ + _loc19_;
                     break;
                  }
                  _loc17_ = li8(_loc19_ + 2);
                  if(_loc17_ == 0)
                  {
                     _loc17_ = 2 - _loc13_;
                     _loc10_ = _loc17_ + _loc19_;
                     break;
                  }
                  _loc17_ = li8(_loc19_ + 3);
                  if(_loc17_ == 0)
                  {
                     _loc17_ = 3 - _loc13_;
                     _loc10_ = _loc17_ + _loc19_;
                     break;
                  }
               }
               _loc19_ += 4;
            }
            addr07cf:
            _loc1_ -= 16;
            _loc10_ += 1;
            si32(_loc10_,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt.F_malloc();
            _loc1_ += 16;
            _loc19_ = sample.MEncrypt.eax;
            if(_loc19_ != 0)
            {
               _loc1_ -= 16;
               si32(_loc10_,_loc1_ + 8);
               si32(_loc13_,_loc1_ + 4);
               si32(_loc19_,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt.Fmemcpy();
               _loc1_ += 16;
               _loc10_ = _loc22_ - 1024;
               _loc13_ = _loc10_ + 1022;
               _loc14_ = _loc19_;
               loop15:
               while(true)
               {
                  if(_loc14_ == 0)
                  {
                     _loc1_ -= 16;
                     si32(_loc2_,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
                     _loc1_ += 16;
                     _loc1_ -= 16;
                     si32(_loc19_,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
                     _loc1_ += 16;
                     si32(2,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                     _loc11_ = -1;
                     break;
                  }
                  _loc16_ = _loc14_ + 1;
                  loop16:
                  while(true)
                  {
                     _loc12_ = li8(_loc16_ - 1);
                     _loc4_ = 2;
                     do
                     {
                        _loc17_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str5204 - _loc4_;
                        _loc17_ = li8(_loc17_ + 2);
                        _loc8_ = _loc12_ & 0xFF;
                        if(_loc17_ == _loc8_)
                        {
                           break loop16;
                        }
                     }
                     while(_loc4_ += -1, _loc4_ != 0);
                     _loc16_ += 1;
                  }
                  _loc4_ = 0;
                  if(_loc8_ != 0)
                  {
                     si8(0,_loc16_ - 1);
                     _loc4_ = _loc16_;
                  }
                  _loc12_ = li8(_loc14_);
                  _loc8_ = _loc10_;
                  if(_loc12_ != 0)
                  {
                     loop18:
                     while(true)
                     {
                        _loc16_ = _loc12_ & 0xFF;
                        if(_loc16_ != 37)
                        {
                           if(_loc16_ == 0)
                           {
                              si8(0,_loc8_);
                              _loc1_ -= 16;
                              _loc17_ = _loc22_ - 1120;
                              si32(_loc17_,_loc1_ + 4);
                              _loc8_ = _loc22_ - 1024;
                              si32(_loc8_,_loc1_);
                              sample.MEncrypt.ESP = _loc1_;
                              sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_stat();
                              _loc1_ += 16;
                              var _temp_108:* = sample.MEncrypt.eax;
                              _loc14_ = _loc4_;
                              if(_temp_108 == 0)
                              {
                                 break;
                              }
                              continue loop15;
                           }
                           var _temp_109:* = int(_loc22_ - 1024);
                           _loc17_ = _loc8_ - _temp_109;
                           if((uint(_loc17_)) <= 1022)
                           {
                              si8(_loc12_,_loc8_);
                              _loc8_ += 1;
                              _loc16_ = _loc14_;
                              continue;
                           }
                        }
                        else
                        {
                           _loc18_ = si8(li8(_loc14_ + 1));
                           _loc16_ = _loc14_ + 1;
                           while(true)
                           {
                              if(_loc18_ <= 98)
                              {
                                 if(_loc18_ != 37)
                                 {
                                    if(_loc18_ != 76)
                                    {
                                       if(_loc18_ != 78)
                                       {
                                          addr0914:
                                          _loc17_ = _loc22_ - 1024;
                                          _loc17_ = _loc8_ - _loc17_;
                                          if((uint(_loc17_)) > 1022)
                                          {
                                             break;
                                          }
                                          _loc17_ = li8(_loc14_);
                                          si8(_loc17_,_loc8_);
                                          _loc8_ += 1;
                                          _loc16_ = _loc14_;
                                          continue loop18;
                                       }
                                       _loc12_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str172;
                                    }
                                    else
                                    {
                                       _loc12_ = _loc9_;
                                    }
                                    addr0949:
                                    _loc17_ = _loc22_ - 1024;
                                    _loc17_ = _loc17_ - _loc8_;
                                    _loc14_ = _loc17_ + 1023;
                                    _loc21_ = _loc12_;
                                    if(_loc14_ != 0)
                                    {
                                       _loc21_ = _loc13_ - _loc8_;
                                       _loc20_ = _loc8_;
                                       _loc18_ = _loc12_;
                                       do
                                       {
                                          if(_loc21_ != 0)
                                          {
                                             continue;
                                          }
                                          _loc21_ = _loc18_;
                                          if(_loc14_ != 0)
                                          {
                                             si8(0,_loc20_);
                                             _loc21_ = _loc18_;
                                          }
                                       }
                                       while(_loc17_ = li8(_loc18_), si8(_loc17_,_loc20_), _loc20_ += 1, _loc18_ += 1, _loc21_ += -1, _loc17_ != 0);
                                       addr09e7:
                                       _loc17_ = _loc12_ ^ -1;
                                       _loc17_ = _loc18_ + _loc17_;
                                       if((uint(_loc17_)) >= uint(_loc14_))
                                       {
                                          break;
                                       }
                                       _loc20_ = _loc12_ & -4;
                                       _loc15_ = li32(_loc20_);
                                       var _temp_121:* = int(_loc15_ + -16843009);
                                       _loc17_ = (_loc15_ = (_loc15_ &= -2139062144) ^ -2139062144) & _temp_121;
                                       if(_loc17_ != 0)
                                       {
                                          _loc18_ = _loc20_ + 4;
                                          _loc21_ = 0;
                                          while(true)
                                          {
                                             _loc14_ = _loc12_ + _loc21_;
                                             if((uint(_loc14_)) < uint(_loc18_))
                                             {
                                                _loc17_ = li8(_loc14_);
                                                if(_loc17_ == 0)
                                                {
                                                   break;
                                                }
                                                _loc21_ += 1;
                                                continue;
                                             }
                                          }
                                          addr0b7c:
                                          _loc8_ += _loc21_;
                                          continue loop18;
                                       }
                                       _loc14_ = _loc20_ + 4;
                                       while(true)
                                       {
                                          _loc18_ = li32(_loc14_);
                                          _loc17_ = _loc18_ + -16843009;
                                          _loc15_ = _loc18_ & -2139062144;
                                          _loc15_ = _loc15_ ^ -2139062144;
                                          _loc17_ = _loc15_ & _loc17_;
                                          if(_loc17_ != 0)
                                          {
                                             _loc17_ = _loc18_ & 0xFF;
                                             if(_loc17_ == 0)
                                             {
                                                _loc21_ = _loc14_ - _loc12_;
                                                break;
                                             }
                                             _loc17_ = li8(_loc14_ + 1);
                                             if(_loc17_ == 0)
                                             {
                                                _loc17_ = 1 - _loc12_;
                                                _loc21_ = _loc17_ + _loc14_;
                                                break;
                                             }
                                             _loc17_ = li8(_loc14_ + 2);
                                             if(_loc17_ == 0)
                                             {
                                                _loc17_ = 2 - _loc12_;
                                                _loc21_ = _loc17_ + _loc14_;
                                                break;
                                             }
                                             _loc17_ = li8(_loc14_ + 3);
                                             if(_loc17_ == 0)
                                             {
                                                _loc17_ = 3 - _loc12_;
                                                _loc21_ = _loc17_ + _loc14_;
                                                break;
                                             }
                                          }
                                          _loc14_ += 4;
                                       }
                                       §§goto(addr0b7c);
                                    }
                                    do
                                    {
                                       _loc18_ = _loc21_ + 1;
                                       _loc17_ = li8(_loc21_);
                                       _loc21_ = _loc18_;
                                    }
                                    while(_loc17_ != 0);
                                    §§goto(addr09e7);
                                 }
                                 else
                                 {
                                    _loc14_ = _loc16_;
                                 }
                                 §§goto(addr0914);
                              }
                              else if(_loc18_ != 99)
                              {
                                 _loc12_ = _loc2_;
                                 if(_loc18_ != 108)
                                 {
                                    if(_loc18_ == 116)
                                    {
                                       _loc12_ = _loc11_;
                                    }
                                    else
                                    {
                                       §§goto(addr0914);
                                    }
                                 }
                              }
                              else
                              {
                                 _loc12_ = _loc6_;
                              }
                              §§goto(addr0949);
                           }
                        }
                        _loc1_ -= 16;
                        si32(_loc2_,_loc1_);
                        sample.MEncrypt.ESP = _loc1_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
                        _loc1_ += 16;
                        _loc1_ -= 16;
                        si32(_loc19_,_loc1_);
                        sample.MEncrypt.ESP = _loc1_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
                        _loc1_ += 16;
                        si32(63,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                        _loc11_ = -1;
                        break loop15;
                        _loc12_ = li8(_loc16_ + 1);
                        _loc14_ = _loc16_ + 1;
                     }
                     _loc1_ -= 16;
                     si32(_loc2_,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
                     _loc1_ += 16;
                     _loc1_ -= 16;
                     si32(_loc19_,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
                     _loc1_ += 16;
                     _loc1_ -= 16;
                     si32(_loc8_,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_load_msgcat();
                     _loc1_ += 16;
                     _loc11_ = sample.MEncrypt.eax;
                     break;
                  }
                  _loc16_ = _loc14_ + -1;
                  _loc12_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str172;
                  _loc8_ = _loc22_ - 1024;
                  §§goto(addr0949);
               }
            }
            else
            {
               var _temp_145:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
               _loc1_ -= 16;
               si32(_loc2_,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
               _loc1_ += 16;
               si32(_temp_145,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
               _loc11_ = -1;
            }
            §§goto(addr0d72);
         }
         si32(22,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
         _loc19_ = 0;
         §§goto(addr0689);
      }
      addr0d72:
      _loc17_ = _loc7_ + -1;
      if((uint(_loc17_)) >= 93)
      {
         _loc1_ -= 16;
         si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str273,_loc1_ + 8);
         si32(65535,_loc1_ + 4);
         si32(_loc11_,_loc1_);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_catgets();
         _loc1_ += 16;
         _loc6_ = sample.MEncrypt.eax;
         _loc19_ = 0;
         si8(_loc19_,_loc22_ - 1121);
         _loc17_ = _loc7_ >> 31;
         _loc15_ = _loc7_ + _loc17_;
         _loc13_ = _loc15_ ^ _loc17_;
         _loc17_ = _loc22_ - 1156;
         _loc9_ = _loc17_ + 35;
         _loc2_ = _loc17_ + 34;
         do
         {
            _loc17_ = _loc13_;
            _loc15_ = (uint(_loc17_)) % 10;
            _loc15_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str71 + _loc15_;
            _loc15_ = li8(_loc15_);
            si8(_loc15_,_loc2_);
            _loc9_ += -1;
            _loc2_ += -1;
            _loc13_ = uint(_loc17_) / 10;
         }
         while(uint(_loc17_) > 9);
         if(_loc7_ <= -1)
         {
            si8(45,_loc2_);
            _loc9_ = _loc2_;
         }
         si8(32,_loc9_ - 1);
         _loc7_ = 58;
         si8(_loc7_,_loc9_ - 2);
         do
         {
            if(_loc19_ == -63)
            {
               var _temp_14:* = int(_loc5_ - _loc19_);
               si8(0,_temp_14);
               _loc6_ -= _loc19_;
               do
               {
                  _loc17_ = _loc6_ + 1;
                  _loc15_ = li8(_loc6_);
                  _loc2_ = 64;
                  _loc6_ = _loc17_;
               }
               while(_loc15_ != 0);
               break;
            }
            var _temp_13:* = int(_loc5_ - _loc19_);
            si8(_loc15_ = li8(_loc15_ = _loc6_ - _loc19_),_temp_13);
            _loc19_ += -1;
            _loc2_ = 64;
         }
         while(_loc15_ != 0);
         while(_loc2_ != 0)
         {
            _loc6_ = _loc5_ - _loc2_;
            _loc17_ = li8(_loc6_ + 64);
            if(_loc17_ == 0)
            {
               _loc5_ = _loc6_ + 64;
               _loc6_ = _loc9_ + -1;
               do
               {
                  _loc9_ = 1;
                  if(_loc2_ != 1)
                  {
                     si8(_loc7_,_loc5_);
                     _loc9_ = _loc2_ + -1;
                     _loc5_ += 1;
                  }
                  _loc17_ = _loc6_ + 1;
                  _loc7_ = li8(_loc6_);
                  _loc6_ = _loc17_;
                  _loc2_ = _loc9_;
               }
               while(_loc7_ != 0);
               si8(0,_loc5_);
               break;
            }
            _loc2_ += -1;
         }
      }
      else
      {
         _loc1_ -= 16;
         si32(_loc11_,_loc1_);
         si32(_loc7_,_loc1_ + 4);
         var _temp_17:* = _loc7_ << 2;
         _loc17_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sys_errlist + _temp_17;
         _loc17_ = li32(_loc17_);
         si32(_loc17_,_loc1_ + 8);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_catgets();
         _loc9_ = 0;
         _loc1_ += 16;
         _loc7_ = sample.MEncrypt.eax;
         do
         {
            if(_loc9_ == -63)
            {
               var _temp_24:* = int(_loc5_ - _loc9_);
               si8(0,_temp_24);
               _loc5_ = _loc7_ - _loc9_;
               do
               {
                  _loc17_ = _loc5_ + 1;
                  _loc15_ = li8(_loc5_);
                  _loc5_ = _loc17_;
               }
               while(_loc15_ != 0);
               break;
            }
            var _temp_23:* = int(_loc5_ - _loc9_);
            si8(_loc15_ = li8(_loc15_ = _loc7_ - _loc9_),_temp_23);
            _loc9_ += -1;
         }
         while(_loc15_ != 0);
      }
      _loc17_ = _loc11_ + -1;
      if((uint(_loc17_)) >= 4294967294)
      {
         si32(9,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
      }
      else
      {
         var _temp_27:* = li32(_loc11_);
         var _temp_26:* = li32(_loc11_ + 4);
         _loc1_ -= 16;
         si32(_temp_26,_loc1_ + 4);
         si32(_temp_27,_loc1_);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_munmap();
         _loc1_ += 16;
         if(_loc11_ != 0)
         {
            _loc1_ -= 16;
            si32(_loc11_,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
            _loc1_ += 16;
         }
      }
      si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
      _loc1_ = _loc22_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

