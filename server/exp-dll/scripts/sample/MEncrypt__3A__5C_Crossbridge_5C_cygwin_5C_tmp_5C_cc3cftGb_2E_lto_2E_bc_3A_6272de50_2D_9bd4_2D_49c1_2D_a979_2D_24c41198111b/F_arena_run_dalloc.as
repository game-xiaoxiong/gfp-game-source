package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   
   public function F_arena_run_dalloc() : void
   {
      var _temp_1:* = this;
      var _loc20_:int = 0;
      var _loc17_:int = 0;
      var _loc3_:int = 0;
      var _loc5_:int = 0;
      var _loc15_:int = 0;
      var _loc7_:int = 0;
      var _loc10_:int = 0;
      var _loc6_:int = 0;
      var _loc19_:int = 0;
      var _loc12_:int = 0;
      var _loc8_:int = 0;
      var _loc2_:int = 0;
      var _loc13_:int = 0;
      var _loc9_:int = 0;
      var _loc11_:int = 0;
      var _loc4_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc20_ = _loc1_;
      _loc1_ -= 32;
      _loc2_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask);
      _loc2_ ^= -1;
      _loc3_ = li32(_loc20_ + 4);
      _loc5_ = _loc3_ & _loc2_;
      _loc7_ = _loc3_ - _loc5_;
      _loc9_ = _loc7_ >>> 12;
      _loc11_ = _loc9_ * 12;
      _loc13_ = _loc5_ + _loc11_;
      _loc15_ = li32(_loc13_ + 24);
      _loc2_ = _loc15_ & 2;
      _loc17_ = li32(_loc20_);
      if(_loc2_ != 0)
      {
         _loc15_ &= -4096;
      }
      else
      {
         _loc15_ = li32(li32(_loc3_) + 24);
      }
      _loc3_ = _loc15_ >>> 12;
      if(_loc3_ != 0)
      {
         _loc19_ = int(int((_loc7_ >>> 12) * 12) + _loc5_) + 24;
         _loc7_ = _loc3_;
         do
         {
            si32(8,_loc19_);
            _loc19_ += 12;
         }
         while(_loc7_ += -1, _loc7_ != 0);
      }
      _loc7_ = li32(_loc5_ + 12);
      if(_loc7_ == 0)
      {
         _loc6_ = li32(_loc17_ + 4);
         _loc4_ = _loc20_ - 32;
         var _temp_9:* = _loc4_ | 4;
         si32(_loc6_,_temp_9);
         _loc7_ = _loc17_ + 8;
         si32(_loc7_ & -2,_loc20_ - 24);
         _loc10_ = 0;
         _loc19_ = _loc7_;
         loop1:
         while(true)
         {
            _loc8_ = _loc6_;
            _loc12_ = _loc4_;
            while(true)
            {
               if(_loc7_ == _loc8_)
               {
                  break loop1;
               }
               _loc10_ = li32(_loc8_ + 4);
               _loc6_ = li32(_loc10_ + 8);
               if((_loc6_ & 1) == 0)
               {
                  break;
               }
               if((li8(li32(_loc10_ + 4) + 8) & 1) == 0)
               {
                  break;
               }
               si32(_loc6_ & -2,_loc8_ + 4);
               si32(li32(_loc10_ + 8) & 1 | _loc8_,_loc10_ + 8);
               _loc2_ = li32(_loc10_ + 4);
               var _loc14_:int = li32(_loc2_ + 8);
               _loc14_ = _loc14_ & -2;
               si32(_loc14_,_loc2_ + 8);
               if(li32(_loc12_ + 4) == _loc8_)
               {
                  si32(_loc10_,_loc12_ + 4);
                  _loc8_ = _loc10_;
                  break;
               }
               var _temp_15:* = li32(_loc12_ + 8) & 1 | _loc10_;
               si32(_temp_15,_loc12_ + 8);
               si32(_temp_15 & 1 | li32((_loc6_ = _loc10_ & -2) + 4),_loc12_ + 8);
               si32(_loc12_,_loc6_ + 4);
               var _temp_19:* = li32(_loc12_ + 8) & 1;
               si32((_loc14_ = (_loc14_ = li32(_loc6_ + 8)) & -2) | _temp_19,_loc6_ + 8);
               si32(li32(_loc12_ + 8) | 1,_loc12_ + 8);
               if(li32(_loc19_ + 4) == _loc12_)
               {
                  si32(_loc6_,_loc19_ + 4);
               }
               else
               {
                  si32(li32(_loc19_ + 8) & 1 | _loc6_,_loc19_ + 8);
               }
               _loc12_ = _loc8_ = 1;
               if(uint(_loc6_) <= uint(_loc5_))
               {
                  _loc12_ = 0;
               }
               if(uint(_loc6_) >= uint(_loc5_))
               {
                  _loc8_ = 0;
               }
               _loc14_ = _loc12_ & 1;
               _loc2_ = _loc8_ & 1;
               _loc10_ = _loc2_ - _loc14_;
               if(_loc10_ <= -1)
               {
                  _loc8_ = li32(_loc6_ + 4);
                  _loc12_ = _loc6_;
               }
               else
               {
                  _loc8_ = li32(_loc6_ + 8) & -2;
                  _loc12_ = _loc6_;
               }
            }
            _loc19_ = _loc6_ = 1;
            if(uint(_loc8_) <= uint(_loc5_))
            {
               _loc19_ = 0;
            }
            if(uint(_loc8_) >= uint(_loc5_))
            {
               _loc6_ = 0;
            }
            _loc2_ = _loc19_ & 1;
            _loc14_ = _loc6_ & 1;
            _loc10_ = _loc14_ - _loc2_;
            if(_loc10_ <= -1)
            {
               _loc6_ = li32(_loc8_ + 4);
               _loc4_ = _loc8_;
               _loc19_ = _loc12_;
            }
            else
            {
               _loc6_ = li32(_loc8_ + 8) & -2;
               _loc4_ = _loc8_;
               _loc19_ = _loc12_;
            }
         }
         si32(_loc7_,_loc5_ + 4);
         si32(_loc7_ | 1,_loc5_ + 8);
         if(_loc10_ >= 1)
         {
            var _temp_23:* = li32(_loc12_ + 8) & 1 | _loc5_;
            si32(_temp_23,_loc12_ + 8);
            si32(_temp_23 & 1 | li32((_loc8_ = _loc5_ & -2) + 4),_loc12_ + 8);
            si32(_loc12_,_loc8_ + 4);
            var _temp_27:* = li32(_loc12_ + 8) & 1;
            si32((_loc14_ = (_loc14_ = li32(_loc8_ + 8)) & -2) | _temp_27,_loc8_ + 8);
            si32(li32(_loc12_ + 8) | 1,_loc12_ + 8);
            if(li32(_loc19_ + 4) == _loc12_)
            {
               si32(_loc8_,_loc19_ + 4);
            }
            else
            {
               _loc7_ = li32(_loc19_ + 8);
               if((_loc7_ & -2) == _loc12_)
               {
                  si32(_loc7_ & 1 | _loc8_,_loc19_ + 8);
               }
            }
         }
         else
         {
            si32(_loc5_,_loc12_ + 4);
         }
         _loc2_ = _loc20_ - 32;
         _loc2_ |= 4;
         _loc2_ = li32(_loc2_);
         si32(_loc2_,_loc17_ + 4);
         _loc14_ = li32(_loc2_ + 8);
         _loc14_ = _loc14_ & -2;
         si32(_loc14_,_loc2_ + 8);
         _loc7_ = li32(_loc5_ + 12);
      }
      _loc2_ = _loc7_ + _loc3_;
      si32(_loc2_,_loc5_ + 12);
      _loc2_ = li32(_loc17_ + 40);
      _loc2_ += _loc3_;
      si32(_loc2_,_loc17_ + 40);
      _loc2_ = li32(_loc13_ + 24);
      _loc2_ &= 4095;
      _loc2_ |= _loc15_;
      si32(_loc2_,_loc13_ + 24);
      _loc2_ = _loc3_ + _loc9_;
      _loc3_ = _loc2_ * 12;
      _loc14_ = _loc3_ + _loc5_;
      var _loc18_:int = li32(_loc14_ + 12);
      _loc18_ = _loc18_ & 0x0FFF;
      _loc18_ = _loc18_ | _loc15_;
      si32(_loc18_,_loc14_ + 12);
      _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunk_npages);
      if(uint(_loc2_) < uint(_loc14_))
      {
         _loc7_ = li32(int(_loc5_ + _loc3_) + 24);
         if((_loc7_ & 1) == 0)
         {
            _loc1_ -= 16;
            si32(int(_loc17_ + 44),_loc1_);
            _loc2_ = _loc5_ + 16;
            _loc14_ = _loc2_ + _loc3_;
            si32(_loc14_,_loc1_ + 4);
            _loc14_ = _loc7_ & -4096;
            _loc15_ = _loc14_ + _loc15_;
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_avail_tree_remove();
            _loc1_ += 16;
            _loc14_ = li32(_loc13_ + 24);
            _loc14_ = _loc14_ & 0x0FFF;
            _loc14_ = _loc14_ | _loc15_;
            si32(_loc14_,_loc13_ + 24);
            var _temp_42:* = _loc15_ >>> 12;
            _loc14_ = _loc9_ + _temp_42;
            _loc14_ = _loc14_ * 12;
            _loc2_ = _loc14_ + _loc2_;
            _loc14_ = li32(_loc2_ - 4);
            _loc14_ = _loc14_ & 0x0FFF;
            _loc14_ = _loc14_ | _loc15_;
            si32(_loc14_,_loc2_ - 4);
         }
      }
      _loc2_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_chunk_header_npages);
      if(uint(_loc9_) > uint(_loc2_))
      {
         _loc13_ = li32(int(_loc11_ + _loc5_) + 12);
         if((_loc13_ & 1) == 0)
         {
            _loc1_ -= 16;
            si32(int(_loc17_ + 44),_loc1_);
            var _temp_49:* = _loc13_ >>> 12;
            _loc9_ -= _temp_49;
            var _temp_52:* = int(_loc9_ * 12);
            _loc18_ = (_loc14_ = _loc5_ + 16) + _temp_52;
            si32(_loc18_,_loc1_ + 4);
            _loc2_ = (_loc13_ & -4096) + _loc15_;
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_avail_tree_remove();
            _loc1_ += 16;
            var _loc16_:int = li32(_loc18_ + 8);
            _loc16_ = _loc16_ & 0x0FFF;
            _loc16_ = _loc16_ | _loc2_;
            si32(_loc16_,_loc18_ + 8);
            var _temp_58:* = _loc2_ >>> 12;
            _loc18_ = _loc9_ + _temp_58;
            _loc18_ = _loc18_ * 12;
            _loc14_ = _loc18_ + _loc14_;
            _loc18_ = li32(_loc14_ - 4);
            _loc18_ = _loc18_ & 0x0FFF;
            si32(_loc18_ | _loc2_,_loc14_ - 4);
         }
      }
      _loc1_ -= 16;
      _loc13_ = _loc17_ + 44;
      si32(_loc13_,_loc1_);
      _loc14_ = _loc9_ * 12;
      _loc2_ = _loc5_ + 16;
      _loc14_ = _loc2_ + _loc14_;
      si32(_loc14_,_loc1_ + 4);
      sample.MEncrypt.ESP = _loc1_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_avail_tree_insert();
      _loc1_ += 16;
      _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_chunk_header_npages);
      _loc14_ = _loc9_ * 12;
      _loc2_ += _loc14_;
      _loc2_ = li32(_loc2_ + 8);
      _loc14_ = _loc2_ & -4095;
      _loc2_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_maxclass);
      if(_loc14_ == _loc2_)
      {
         _loc11_ = li32(_loc17_ + 36);
         if(_loc11_ != 0)
         {
            if(li32(_loc11_ + 12) != 0)
            {
               var _temp_69:* = li32(_loc5_);
               _loc1_ -= 16;
               si32(_loc11_,_loc1_ + 4);
               si32(int(_temp_69 + 4),_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_chunk_tree_dirty_remove();
               _loc1_ += 16;
               si32(int(li32(_loc17_ + 40) - li32((_loc11_ = li32(_loc17_ + 36)) + 12)),_loc17_ + 40);
            }
            _loc2_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize);
            _loc1_ -= 16;
            si32(_loc2_,_loc1_ + 4);
            si32(_loc11_,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_chunk_dealloc();
            _loc1_ += 16;
            _loc9_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_chunk_header_npages);
         }
         _loc1_ -= 16;
         si32(_loc13_,_loc1_);
         _loc2_ = _loc9_ * 12;
         _loc2_ = _loc5_ + _loc2_;
         _loc2_ += 16;
         si32(_loc2_,_loc1_ + 4);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_avail_tree_remove();
         _loc1_ += 16;
         si32(_loc5_,_loc17_ + 36);
      }
      _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dirty_max);
      _loc9_ = li32(_loc17_ + 40);
      if((uint(_loc9_)) > uint(_loc5_))
      {
         var _temp_75:* = _loc5_ >>> 1;
         if(uint(_loc9_) > uint(_temp_75))
         {
            _loc5_ = _loc17_ + 8;
            _loc9_ = _loc17_ + 4;
            loop3:
            do
            {
               _loc13_ = li32(_loc17_ + 4);
               do
               {
                  _loc11_ = _loc13_;
                  _loc2_ = li32(_loc11_ + 8);
               }
               while(_loc13_ = _loc2_ & -2, _loc13_ != _loc5_);
               _loc13_ = 0;
               if(_loc5_ != _loc11_)
               {
                  _loc13_ = _loc11_;
               }
               _loc11_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunk_npages);
               while(true)
               {
                  _loc3_ = _loc11_;
                  _loc2_ = li32(_loc13_ + 12);
                  if(_loc2_ == 0)
                  {
                     break;
                  }
                  _loc11_ = _loc3_ + -1;
                  var _temp_78:* = int(_loc3_ * 12);
                  _loc15_ = _loc13_ + _temp_78;
                  _loc7_ = li32(_loc15_ + 12);
                  if((_loc7_ & 8) != 0)
                  {
                     si32(_loc7_ ^ 8,_loc15_ + 12);
                     _loc11_ = _loc3_ + -1;
                     _loc7_ = -1;
                     while(true)
                     {
                        _loc2_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_chunk_header_npages);
                        if(uint(_loc11_) <= uint(_loc2_))
                        {
                           break;
                        }
                        var _temp_83:* = int(_loc11_ * 3) << 2;
                        _loc15_ = _loc13_ + _temp_83;
                        _loc3_ = li32(_loc15_ + 12);
                        if((_loc3_ & 8) == 0)
                        {
                           break;
                        }
                        si32(_loc3_ ^ 8,_loc15_ + 12);
                        _loc7_ += -1;
                        _loc11_ += -1;
                     }
                     _loc2_ = li32(_loc13_ + 12);
                     _loc2_ += _loc7_;
                     si32(_loc2_,_loc13_ + 12);
                     _loc2_ = li32(_loc17_ + 40);
                     _loc3_ = _loc2_ + _loc7_;
                     si32(_loc3_,_loc17_ + 40);
                     _loc15_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dirty_max);
                     _loc2_ = _loc15_ >>> 1;
                     if(uint(_loc3_) > uint(_loc2_))
                     {
                        continue;
                     }
                     if(li32(_loc13_ + 12) == 0)
                     {
                        break;
                     }
                     continue loop3;
                  }
               }
               _loc1_ -= 16;
               si32(_loc13_,_loc1_ + 4);
               si32(_loc9_,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_chunk_tree_dirty_remove();
               _loc1_ += 16;
               _loc3_ = li32(_loc17_ + 40);
               _loc15_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dirty_max);
            }
            while(_loc2_ = _loc15_ >>> 1, uint(_loc3_) > uint(_loc2_));
         }
      }
      _loc1_ = _loc20_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

