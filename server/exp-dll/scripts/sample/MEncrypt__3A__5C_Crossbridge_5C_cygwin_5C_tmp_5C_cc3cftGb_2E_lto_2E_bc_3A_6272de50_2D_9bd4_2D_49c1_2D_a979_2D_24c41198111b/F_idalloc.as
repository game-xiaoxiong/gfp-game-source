package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.Fmemset;
   
   public function F_idalloc() : void
   {
      var _temp_1:* = this;
      var _loc2_:int = 0;
      var _loc5_:int = 0;
      var _loc6_:int = 0;
      var _loc8_:int = 0;
      var _loc7_:int = 0;
      var _loc9_:int = 0;
      var _loc10_:int = 0;
      var _loc12_:int = 0;
      var _loc4_:int = 0;
      var _loc3_:int = sample.MEncrypt.ESP;
      _loc2_ = _loc3_;
      _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask);
      _loc4_ = _loc4_ ^ -1;
      _loc5_ = li32(_loc2_);
      _loc6_ = _loc5_ & _loc4_;
      if(_loc6_ != _loc5_)
      {
         _loc4_ = _loc5_ - _loc6_;
         _loc4_ = _loc4_ >>> 12;
         var _temp_7:* = int(_loc4_ * 12);
         _loc4_ = _loc6_ + _temp_7;
         _loc7_ = li32(_loc4_ + 24);
         var _temp_10:* = _loc7_ & 2;
         _loc8_ = li32(_loc6_);
         if(_temp_10 == 0)
         {
            _loc7_ &= -4096;
            _loc9_ = li32(_loc7_);
            _loc10_ = li32(_loc9_ + 20);
            _loc4_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_junk_2E_b);
            if(_loc4_ == 1)
            {
               _loc3_ -= 16;
               si32(_loc10_,_loc3_ + 8);
               si32(90,_loc3_ + 4);
               si32(_loc5_,_loc3_);
               sample.MEncrypt.ESP = _loc3_;
               sample.MEncrypt.Fmemset();
               _loc3_ += 16;
            }
            var _loc11_:int = _loc5_ - _loc7_;
            _loc4_ = li32(_loc9_ + 36);
            _loc5_ = _loc11_ - _loc4_;
            _loc12_ = _loc10_ + -1;
            _loc4_ = _loc12_ & _loc10_;
            if(_loc4_ == 0)
            {
               if(uint(_loc10_) <= 128)
               {
                  _loc4_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._log2_table_2E_10546 + _loc12_;
                  var _temp_18:* = li8(_loc4_);
                  _loc5_ >>>= _temp_18;
               }
               else if(uint(_loc10_) <= 32768)
               {
                  _loc4_ = _loc10_ >>> 8;
                  _loc4_ = _loc4_ + sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._log2_table_2E_10546;
                  _loc4_ = li8(_loc4_ - 1);
                  var _temp_22:* = int(_loc4_ + 8);
                  _loc5_ >>>= _temp_22;
               }
               else
               {
                  _loc5_ /= uint(_loc10_);
               }
            }
            else
            {
               _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._qspace_max);
               if((uint(_loc4_)) > uint(_loc10_))
               {
                  if(uint(_loc10_) <= 112)
                  {
                     _loc4_ = _loc10_ & -16;
                     _loc4_ = _loc4_ >>> 2;
                     _loc4_ = _loc4_ + sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._qsize_invs_2E_10547;
                     _loc4_ = li32(_loc4_ - 12);
                     _loc4_ = _loc4_ * _loc5_;
                     _loc5_ = _loc4_ >>> 21;
                  }
                  else
                  {
                     _loc5_ /= uint(_loc10_);
                  }
               }
               else
               {
                  _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._cspace_max);
                  if((uint(_loc4_)) > uint(_loc10_))
                  {
                     if(uint(_loc10_) <= 448)
                     {
                        _loc4_ = _loc10_ & -64;
                        _loc4_ = _loc4_ >>> 4;
                        _loc4_ = _loc4_ + sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._csize_invs_2E_10548;
                        _loc4_ = li32(_loc4_ - 12);
                        _loc4_ = _loc4_ * _loc5_;
                        _loc5_ = _loc4_ >>> 21;
                     }
                     else
                     {
                        _loc5_ /= uint(_loc10_);
                     }
                  }
                  else if(uint(_loc10_) <= 3839)
                  {
                     _loc4_ = _loc10_ & -256;
                     _loc4_ = _loc4_ >>> 6;
                     _loc4_ = _loc4_ + sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._ssize_invs_2E_10549;
                     _loc4_ = li32(_loc4_ - 12);
                     _loc4_ = _loc4_ * _loc5_;
                     _loc5_ = _loc4_ >>> 21;
                  }
                  else
                  {
                     _loc5_ /= uint(_loc10_);
                  }
               }
            }
            _loc10_ = _loc5_ >>> 5;
            _loc4_ = li32(_loc7_ + 4);
            if((uint(_loc4_)) > uint(_loc10_))
            {
               si32(_loc10_,_loc7_ + 4);
            }
            _loc4_ = _loc5_ & 0x1F;
            _loc4_ = 1 << _loc4_;
            _loc11_ = _loc10_ << 2;
            _loc11_ = _loc7_ + _loc11_;
            var _loc1_:int = li32(_loc11_ + 12);
            _loc4_ = _loc1_ | _loc4_;
            si32(_loc4_,_loc11_ + 12);
            _loc5_ = li32(_loc7_ + 8);
            _loc4_ = _loc5_ + 1;
            si32(_loc4_,_loc7_ + 8);
            _loc10_ = li32(_loc9_ + 28);
            if(_loc4_ == _loc10_)
            {
               _loc4_ = li32(_loc9_);
               if(_loc4_ == _loc7_)
               {
                  si32(0,_loc9_);
               }
               else if(_loc10_ != 1)
               {
                  _loc3_ -= 16;
                  _loc4_ = _loc9_ + 4;
                  si32(_loc4_,_loc3_);
                  _loc4_ = _loc7_ - _loc6_;
                  _loc4_ = _loc4_ >>> 12;
                  var _temp_49:* = int(_loc4_ * 12);
                  _loc4_ = _loc6_ + _temp_49;
                  _loc4_ = _loc4_ + 16;
                  si32(_loc4_,_loc3_ + 4);
                  sample.MEncrypt.ESP = _loc3_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_run_tree_remove();
                  _loc3_ += 16;
               }
               _loc3_ -= 16;
               si32(_loc7_,_loc3_ + 4);
               si32(_loc8_,_loc3_);
               sample.MEncrypt.ESP = _loc3_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_run_dalloc();
               _loc3_ += 16;
            }
            else if(_loc5_ == 0)
            {
               _loc8_ = li32(_loc9_);
               if(_loc8_ != _loc7_)
               {
                  if(_loc8_ == 0)
                  {
                     si32(_loc7_,_loc9_);
                  }
                  else if(uint(_loc7_) < uint(_loc8_))
                  {
                     _loc4_ = li32(_loc8_ + 8);
                     if(_loc4_ != 0)
                     {
                        var _temp_57:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask);
                        _loc3_ -= 16;
                        _loc4_ = _loc9_ + 4;
                        si32(_loc4_,_loc3_);
                        var _temp_58:* = _temp_57 ^ -1;
                        _loc4_ = _loc8_ & _temp_58;
                        _loc11_ = _loc8_ - _loc4_;
                        _loc11_ = _loc11_ >>> 12;
                        var _temp_61:* = int(_loc11_ * 12);
                        _loc4_ += _temp_61;
                        _loc4_ = _loc4_ + 16;
                        si32(_loc4_,_loc3_ + 4);
                        sample.MEncrypt.ESP = _loc3_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_run_tree_insert();
                        _loc3_ += 16;
                     }
                     si32(_loc7_,_loc9_);
                  }
                  else
                  {
                     _loc3_ -= 16;
                     _loc4_ = _loc9_ + 4;
                     si32(_loc4_,_loc3_);
                     _loc4_ = _loc7_ - _loc6_;
                     _loc4_ = _loc4_ >>> 12;
                     var _temp_68:* = int(_loc4_ * 12);
                     _loc4_ = _loc6_ + _temp_68;
                     _loc4_ = _loc4_ + 16;
                     si32(_loc4_,_loc3_ + 4);
                     sample.MEncrypt.ESP = _loc3_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_run_tree_insert();
                     _loc3_ += 16;
                  }
               }
            }
         }
         else
         {
            _loc4_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_junk_2E_b);
            if(_loc4_ == 1)
            {
               _loc3_ -= 16;
               si32(90,_loc3_ + 4);
               si32(_loc5_,_loc3_);
               _loc4_ = _loc7_ & -4096;
               si32(_loc4_,_loc3_ + 8);
               sample.MEncrypt.ESP = _loc3_;
               sample.MEncrypt.Fmemset();
               _loc3_ += 16;
            }
            _loc3_ -= 16;
            si32(_loc5_,_loc3_ + 4);
            si32(_loc8_,_loc3_);
            sample.MEncrypt.ESP = _loc3_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_run_dalloc();
            _loc3_ += 16;
         }
      }
      else
      {
         _loc8_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge);
         _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge + 4;
         while(_loc8_ != _loc6_)
         {
            _loc10_ = li32(_loc8_ + 16);
            if(_loc10_ == _loc5_)
            {
               break;
            }
            _loc7_ = _loc9_ = 1;
            if(uint(_loc10_) <= uint(_loc5_))
            {
               _loc7_ = 0;
            }
            if(uint(_loc10_) >= uint(_loc5_))
            {
               _loc9_ = 0;
            }
            _loc4_ = _loc7_ & 1;
            _loc11_ = _loc9_ & 1;
            _loc4_ = _loc11_ - _loc4_;
            if(_loc4_ <= -1)
            {
               _loc8_ = li32(_loc8_ + 8);
            }
            else
            {
               _loc4_ = li32(_loc8_ + 12);
               _loc8_ = _loc4_ & -2;
            }
         }
         _loc3_ -= 16;
         si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge,_loc3_);
         _loc7_ = 0;
         if(_loc8_ != _loc6_)
         {
            _loc7_ = _loc8_;
         }
         si32(_loc7_,_loc3_ + 4);
         sample.MEncrypt.ESP = _loc3_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_ad_remove();
         _loc3_ += 16;
         while(true)
         {
            _loc4_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_junk_2E_b);
            if(_loc4_ == 1)
            {
               _loc4_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dss_2E_b);
               _loc4_ = _loc4_ ^ 1;
               if(_loc4_ != 0)
               {
                  var _temp_85:* = li32(_loc7_ + 16);
                  var _temp_84:* = li32(_loc7_ + 20);
                  _loc3_ -= 16;
                  si32(_temp_84,_loc3_ + 8);
                  si32(90,_loc3_ + 4);
                  si32(_temp_85,_loc3_);
                  sample.MEncrypt.ESP = _loc3_;
                  sample.MEncrypt.Fmemset();
                  _loc3_ += 16;
                  break;
               }
            }
            break;
         }
         _loc4_ = li32(_loc7_ + 16);
         _loc11_ = li32(_loc7_ + 20);
         _loc3_ -= 16;
         si32(_loc11_,_loc3_ + 4);
         si32(_loc4_,_loc3_);
         sample.MEncrypt.ESP = _loc3_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_chunk_dealloc();
         _loc3_ += 16;
         _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
         si32(_loc4_,_loc7_);
         si32(_loc7_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
      }
      _loc3_ = _loc2_;
      sample.MEncrypt.ESP = _loc3_;
   }
}

