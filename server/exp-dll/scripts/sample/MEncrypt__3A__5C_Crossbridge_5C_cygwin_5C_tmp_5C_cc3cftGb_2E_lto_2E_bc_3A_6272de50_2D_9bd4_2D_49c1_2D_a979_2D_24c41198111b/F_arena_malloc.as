package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.Fmemset;
   import sample.MEncrypt.eax;
   
   public function F_arena_malloc() : void
   {
      var _temp_1:* = this;
      var _loc19_:int = 0;
      var _loc9_:int = 0;
      var _loc7_:int = 0;
      var _loc5_:int = 0;
      var _loc13_:int = 0;
      var _loc11_:int = 0;
      var _loc15_:int = 0;
      var _loc16_:int = 0;
      var _loc14_:int = 0;
      var _loc18_:int = 0;
      var _loc2_:int = 0;
      var _loc12_:int = 0;
      var _loc3_:int = 0;
      var _loc6_:int = 0;
      var _loc8_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc19_ = _loc1_;
      _loc2_ = 3840;
      _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sspace_max_2E_b);
      if(_loc3_ == 0)
      {
         _loc2_ = 0;
      }
      _loc5_ = li32(_loc19_ + 8);
      _loc7_ = li32(_loc19_ + 4);
      _loc9_ = li32(_loc19_);
      if(uint(_loc2_) < uint(_loc7_))
      {
         _loc1_ -= 16;
         si32(_loc5_,_loc1_ + 12);
         si32(1,_loc1_ + 8);
         si32(_loc9_,_loc1_);
         _loc7_ = int(_loc7_ + 4095) & -4096;
         si32(_loc7_,_loc1_ + 4);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_run_alloc();
         _loc13_ = 0;
         _loc1_ += 16;
         _loc2_ = sample.MEncrypt.eax;
         if(_loc2_ != 0)
         {
            _loc13_ = _loc2_;
            if(_loc5_ == 0)
            {
               if(li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_junk_2E_b) == 1)
               {
                  _loc1_ -= 16;
                  si32(_loc7_,_loc1_ + 8);
                  si32(165,_loc1_ + 4);
                  si32(_loc2_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt.Fmemset();
                  _loc1_ += 16;
                  _loc13_ = _loc2_;
                  break loop4;
               }
               var _temp_80:* = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_zero_2E_b);
               _loc13_ = _loc2_;
               if(_temp_80 == 1)
               {
                  _loc1_ -= 16;
                  si32(_loc7_,_loc1_ + 8);
                  si32(0,_loc1_ + 4);
                  si32(_loc2_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt.Fmemset();
                  _loc1_ += 16;
                  _loc13_ = _loc2_;
               }
            }
         }
         break loop4;
      }
      var _temp_2:* = int(li8(int(li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._size2bin) + _loc7_)) * 40);
      _loc2_ = _loc9_ + _temp_2;
      _loc11_ = li32(_loc2_ + 60);
      _loc7_ = li32(_loc2_ + 80);
      loop4:
      while(true)
      {
         while(true)
         {
            if(_loc11_ != 0)
            {
               if(li32(_loc11_ + 8) != 0)
               {
                  _loc13_ = li32(_loc11_ + 4);
                  var _temp_4:* = _loc13_ << 2;
                  _loc9_ = _loc11_ + _temp_4;
                  _loc15_ = li32(_loc9_ + 12);
                  if(_loc15_ == 0)
                  {
                     _loc16_ = li32(_loc2_ + 92);
                     _loc15_ = _loc7_ << 5;
                     _loc18_ = _loc9_ = 0;
                     _loc6_ = _loc13_;
                     while(true)
                     {
                        _loc12_ = _loc6_ + 1;
                        if(uint(_loc16_) <= uint(_loc12_))
                        {
                           break;
                        }
                        _loc18_ += _loc15_;
                        var _temp_7:* = _loc6_ << 2;
                        _loc8_ = _loc11_ + _temp_7;
                        _loc14_ = li32(_loc8_ + 16);
                        _loc6_ = _loc12_;
                        if(_loc14_ != 0)
                        {
                           var _temp_10:* = int(_loc14_ + -1);
                           var _loc4_:int;
                           var _temp_11:* = (_loc4_ = _loc14_ ^ -1) & _temp_10;
                           _loc4_ = _temp_11 - ((_loc4_ = _temp_11 >>> 1) & 0x55555555);
                           var _temp_15:* = int((_loc4_ & 0x33333333) + ((_loc4_ >>>= 2) & 0x33333333));
                           _loc4_ = int((int(_temp_15 + (_temp_15 >>> 4)) & 0x0F0F0F0F) * 16843009) >>> 24;
                           var _temp_16:* = 1 << _loc4_ ^ _loc14_;
                           _loc3_ = li32(_loc2_ + 96);
                           si32(_temp_16,_loc8_ + 16);
                           si32(_loc12_,_loc11_ + 4);
                           var _temp_17:* = _loc13_ << 5;
                           var _temp_18:* = int(_loc4_ + _temp_17);
                           var _temp_19:* = int(_loc7_ * _temp_18);
                           _loc9_ = int(int(_loc11_ + _loc3_) + _temp_19) + _loc18_;
                           break;
                        }
                     }
                  }
                  else
                  {
                     var _temp_21:* = int(_loc15_ + -1);
                     var _temp_22:* = (_loc4_ = _loc15_ ^ -1) & _temp_21;
                     _loc4_ = _temp_22 - ((_loc4_ = _temp_22 >>> 1) & 0x55555555);
                     var _temp_26:* = int((_loc4_ & 0x33333333) + ((_loc4_ >>>= 2) & 0x33333333));
                     _loc4_ = int((int(_temp_26 + (_temp_26 >>> 4)) & 0x0F0F0F0F) * 16843009) >>> 24;
                     var _temp_27:* = 1 << _loc4_ ^ _loc15_;
                     _loc3_ = li32(_loc2_ + 96);
                     si32(_temp_27,_loc9_ + 12);
                     var _temp_28:* = _loc13_ << 5;
                     _loc4_ += _temp_28;
                     var _temp_30:* = int(_loc4_ * _loc7_);
                     _loc9_ = int(_loc3_ + _loc11_) + _temp_30;
                  }
                  _loc3_ = li32(_loc11_ + 8);
                  _loc3_ += -1;
                  si32(_loc3_,_loc11_ + 8);
                  break;
               }
            }
            _loc13_ = _loc2_ + 60;
            _loc16_ = li32(_loc2_ + 64);
            _loc15_ = _loc2_ + 68;
            while(true)
            {
               _loc11_ = _loc16_;
               _loc16_ = li32(_loc11_);
               if(_loc16_ == _loc15_)
               {
                  break;
               }
            }
            _loc16_ = 0;
            if(_loc15_ != _loc11_)
            {
               _loc16_ = _loc11_;
            }
            if(_loc16_ != 0)
            {
               var _temp_33:* = int(_loc2_ + 64);
               _loc1_ -= 16;
               si32(_temp_33,_loc1_);
               si32(_loc16_,_loc1_ + 4);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_run_tree_remove();
               _loc1_ += 16;
               _loc11_ = li32(_loc16_ + 8) & -4096;
            }
            else
            {
               var _temp_35:* = li32(_loc2_ + 84);
               _loc1_ -= 16;
               _loc15_ = 0;
               si32(_loc15_,_loc1_ + 12);
               si32(_loc15_,_loc1_ + 8);
               si32(_temp_35,_loc1_ + 4);
               si32(_loc9_,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_run_alloc();
               _loc1_ += 16;
               _loc11_ = sample.MEncrypt.eax;
               if(_loc11_ == 0)
               {
                  _loc13_ = 0;
                  si32(_loc13_,_loc2_ + 60);
                  break loop4;
               }
               si32(_loc13_,_loc11_);
               if(li32(_loc2_ + 92) != 1)
               {
                  _loc15_ = 0;
                  do
                  {
                     _loc3_ = _loc15_ << 2;
                     _loc3_ = _loc11_ + _loc3_;
                     si32(-1,_loc3_ + 12);
                     _loc3_ = li32(_loc2_ + 92);
                     _loc3_ += -1;
                     _loc15_ += 1;
                  }
                  while(uint(_loc3_) > uint(_loc15_));
               }
               _loc3_ = li32(_loc2_ + 88);
               _loc9_ = _loc3_ & 0x1F;
               if(_loc9_ == 0)
               {
                  var _temp_39:* = _loc15_ << 2;
                  var _temp_40:* = int(_loc11_ + _temp_39);
                  si32(-1,_temp_40 + 12);
               }
               else
               {
                  var _temp_41:* = int(32 - _loc9_);
                  var _temp_43:* = -1 >>> _temp_41;
                  var _temp_42:* = _loc15_ << 2;
                  si32(_temp_43,int(_loc11_ + _temp_42) + 12);
               }
               si32(0,_loc11_ + 4);
               _loc3_ = li32(_loc2_ + 88);
               si32(_loc3_,_loc11_ + 8);
            }
            si32(_loc11_,_loc2_ + 60);
            _loc13_ = 0;
            if(_loc11_ != 0)
            {
               _loc13_ = li32(_loc11_ + 4);
               var _temp_45:* = _loc13_ << 2;
               _loc15_ = _loc11_ + _temp_45;
               _loc9_ = li32(_loc15_ + 12);
               if(_loc9_ == 0)
               {
                  _loc14_ = li32(_loc2_ + 92);
                  _loc9_ = 0;
                  _loc16_ = _loc13_;
                  _loc15_ = _loc9_;
                  while(true)
                  {
                     _loc6_ = _loc16_ + 1;
                     if(uint(_loc14_) <= uint(_loc6_))
                     {
                        break;
                     }
                     var _temp_48:* = _loc16_ << 2;
                     _loc8_ = _loc11_ + _temp_48;
                     _loc18_ = li32(_loc8_ + 16);
                     _loc15_ += 1;
                     _loc16_ = _loc6_;
                     if(_loc18_ != 0)
                     {
                        var _temp_50:* = int(_loc18_ + -1);
                        var _temp_51:* = (_loc18_ ^ -1) & _temp_50;
                        _loc4_ = _temp_51 - ((_loc4_ = _temp_51 >>> 1) & 0x55555555);
                        _loc4_ = (_loc4_ & 0x33333333) + ((_loc4_ >>>= 2) & 0x33333333);
                        var _temp_56:* = _loc4_ >>> 4;
                        var _loc10_:int = int((int(_loc4_ + _temp_56) & 0x0F0F0F0F) * 16843009) >>> 24;
                        var _temp_57:* = 1 << _loc10_ ^ _loc18_;
                        _loc4_ = li32(_loc2_ + 96);
                        _loc3_ = li32(_loc2_ + 80);
                        si32(_temp_57,_loc8_ + 16);
                        si32(_loc6_,_loc11_ + 4);
                        var _temp_58:* = _loc13_ << 5;
                        var _temp_59:* = int(_loc10_ + _temp_58);
                        var _temp_61:* = int(_loc3_ * _temp_59);
                        var _temp_62:* = int((_loc4_ = _loc11_ + _loc4_) + _temp_61);
                        _loc9_ = (int(_loc3_ * _loc15_) << 5) + _temp_62;
                        break;
                     }
                  }
               }
               else
               {
                  var _temp_63:* = int(_loc9_ + -1);
                  var _temp_64:* = (_loc9_ ^ -1) & _temp_63;
                  _loc4_ = _temp_64 - ((_loc4_ = _temp_64 >>> 1) & 0x55555555);
                  var _temp_68:* = int((_loc4_ & 0x33333333) + ((_loc4_ >>>= 2) & 0x33333333));
                  _loc4_ = int((int(_temp_68 + (_temp_68 >>> 4)) & 0x0F0F0F0F) * 16843009) >>> 24;
                  var _temp_69:* = 1 << _loc4_ ^ _loc9_;
                  _loc3_ = li32(_loc2_ + 96);
                  _loc10_ = li32(_loc2_ + 80);
                  si32(_temp_69,_loc15_ + 12);
                  var _temp_70:* = _loc13_ << 5;
                  var _temp_71:* = int(_loc4_ + _temp_70);
                  var _temp_72:* = int(_loc10_ * _temp_71);
                  _loc9_ = int(_loc3_ + _loc11_) + _temp_72;
               }
               _loc3_ = li32(_loc11_ + 8);
               _loc3_ += -1;
               si32(_loc3_,_loc11_ + 8);
               break;
            }
            break loop4;
         }
         _loc13_ = 0;
         if(_loc9_ != 0)
         {
            if(_loc5_ == 0)
            {
               if(li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_junk_2E_b) == 1)
               {
                  _loc1_ -= 16;
                  si32(_loc7_,_loc1_ + 8);
                  si32(165,_loc1_ + 4);
                  si32(_loc9_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt.Fmemset();
                  _loc1_ += 16;
                  _loc13_ = _loc9_;
                  break;
               }
               var _temp_74:* = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_zero_2E_b);
               _loc13_ = _loc9_;
               if(_temp_74 == 1)
               {
                  _loc1_ -= 16;
                  si32(_loc7_,_loc1_ + 8);
                  si32(0,_loc1_ + 4);
                  si32(_loc9_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt.Fmemset();
                  _loc1_ += 16;
                  _loc13_ = _loc9_;
               }
               break;
            }
            _loc1_ -= 16;
            si32(_loc7_,_loc1_ + 8);
            si32(0,_loc1_ + 4);
            si32(_loc9_,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt.Fmemset();
            _loc1_ += 16;
            _loc13_ = _loc9_;
         }
         break;
      }
      break loop4;
   }
}

