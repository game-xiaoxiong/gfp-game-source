package sample.MEncrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_abort;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_malloc;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_base_pages_alloc;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_chunk_alloc;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_ad_insert;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_malloc_init;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str49;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___progname;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_maxclass;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arenas;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_past_addr;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_junk_2E_b;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_sysv_2E_b;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_xmalloc_2E_b;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_zero_2E_b;
   
   public function F_malloc() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc7_:int = 0;
      var _loc3_:int = 0;
      var _loc4_:int = 0;
      var _loc9_:int = 0;
      var _loc8_:int = 0;
      var _loc5_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_malloc_init();
      _loc3_ = sample.MEncrypt.eax;
      loop6:
      while(true)
      {
         if(_loc3_ == 0)
         {
            while(true)
            {
               _loc4_ = li32(_loc1_);
               if(_loc4_ == 0)
               {
                  _loc4_ = 1;
                  if(li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_sysv_2E_b) != 0)
                  {
                     break;
                  }
               }
               _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_maxclass);
               if(uint(_loc3_) >= uint(_loc4_))
               {
                  var _temp_4:* = li32(li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arenas));
                  _loc2_ -= 16;
                  si32(0,_loc2_ + 8);
                  si32(_loc4_,_loc2_ + 4);
                  si32(_temp_4,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_malloc();
                  _loc2_ += 16;
                  _loc5_ = sample.MEncrypt.eax;
               }
               else
               {
                  var _loc6_:int = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask);
                  _loc7_ = int(_loc6_ + _loc4_) & (_loc6_ ^ -1);
                  if(_loc7_ == 0)
                  {
                     break;
                  }
                  _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
                  if(_loc4_ != 0)
                  {
                     si32(li32(_loc4_),sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
                  }
                  else
                  {
                     _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
                     var _temp_10:* = int(_loc4_ + 64);
                     _loc6_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_past_addr);
                     if(uint(_temp_10) > uint(_loc6_))
                     {
                        _loc2_ -= 16;
                        si32(64,_loc2_);
                        sample.MEncrypt.ESP = _loc2_;
                        sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_base_pages_alloc();
                        _loc2_ += 16;
                        if(sample.MEncrypt.eax != 0)
                        {
                           break;
                        }
                        _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
                     }
                     _loc3_ = _loc4_ + 64;
                     si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
                     if(_loc4_ == 0)
                     {
                        break;
                     }
                  }
                  _loc2_ -= 16;
                  si32(0,_loc2_ + 4);
                  si32(_loc7_,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_chunk_alloc();
                  _loc2_ += 16;
                  _loc5_ = sample.MEncrypt.eax;
                  if(_loc5_ == 0)
                  {
                     si32(li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes),_loc4_);
                     si32(_loc4_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_nodes);
                     break;
                  }
                  si32(_loc5_,_loc4_ + 16);
                  si32(_loc7_,_loc4_ + 20);
                  _loc2_ -= 16;
                  si32(_loc4_,_loc2_ + 4);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._huge,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_extent_tree_ad_insert();
                  _loc2_ += 16;
                  if(li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_junk_2E_b) == 1)
                  {
                     _loc2_ -= 16;
                     si32(_loc7_,_loc2_ + 8);
                     si32(165,_loc2_ + 4);
                     si32(_loc5_,_loc2_);
                     sample.MEncrypt.ESP = _loc2_;
                     sample.MEncrypt.Fmemset();
                     _loc2_ += 16;
                     break loop6;
                  }
                  if(li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_zero_2E_b) == 1)
                  {
                     _loc2_ -= 16;
                     si32(_loc7_,_loc2_ + 8);
                     si32(0,_loc2_ + 4);
                     si32(_loc5_,_loc2_);
                     sample.MEncrypt.ESP = _loc2_;
                     sample.MEncrypt.Fmemset();
                     _loc2_ += 16;
                  }
               }
               if(_loc5_ == 0)
               {
                  break;
               }
               break loop6;
            }
         }
         _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_xmalloc_2E_b);
         if(_loc3_ == 1)
         {
            _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___progname);
            _loc8_ = _loc4_ & -4;
            _loc6_ = li32(_loc8_);
            var _temp_22:* = int(_loc6_ + -16843009);
            if(((_loc6_ = (_loc6_ &= -2139062144) ^ -2139062144) & _temp_22) != 0)
            {
               _loc5_ = _loc8_ + 4;
               _loc9_ = 0;
               while(true)
               {
                  _loc7_ = _loc4_ + _loc9_;
                  if((uint(_loc7_)) < uint(_loc5_))
                  {
                     if(li8(_loc7_) == 0)
                     {
                        break;
                     }
                     _loc9_ += 1;
                     continue;
                  }
               }
               addr036b:
               _loc2_ -= 16;
               si32(_loc9_,_loc2_ + 8);
               si32(_loc4_,_loc2_ + 4);
               si32(2,_loc2_);
               sample.MEncrypt.ESP = _loc2_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
               _loc2_ += 16;
               _loc4_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str49 & -4;
               _loc6_ = li32(_loc4_);
               _loc3_ = _loc6_ + -16843009;
               _loc6_ &= -2139062144;
               _loc6_ = _loc6_ ^ -2139062144;
               _loc3_ = _loc6_ & _loc3_;
               _loc5_ = _loc4_ + 4;
               _loc7_ = 0;
               if(_loc3_ != 0)
               {
                  do
                  {
                     _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str49 + _loc7_;
                     _loc5_ = _loc4_ + 4;
                     if(uint(_loc3_) < uint(_loc5_))
                     {
                        continue;
                     }
                  }
                  while(_loc5_ = _loc4_ + 4, _loc8_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str49, if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str49) <= uint(_loc5_))
                  {
                     _loc8_ = _loc5_;
                  }, _loc3_ = _loc8_ ^ -1, _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str49 + _loc3_, if((uint(_loc5_)) <= 4294967251)
                  {
                     _loc5_ = -45;
                  }, _loc5_ ^= -1, _loc7_ += 1, _loc7_ != 45);
                  addr04f8:
                  _loc2_ -= 16;
                  si32(_loc5_,_loc2_ + 8);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str49,_loc2_ + 4);
                  si32(2,_loc2_);
                  _loc4_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242 & -4;
                  _loc5_ = _loc4_ + 4;
                  _loc7_ = 0;
                  _loc8_ = 1;
                  if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242) < uint(_loc5_))
                  {
                     _loc8_ = _loc7_;
                  }
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                  _loc2_ += 16;
                  _loc6_ = li32(_loc4_);
                  _loc3_ = _loc6_ + -16843009;
                  _loc6_ &= -2139062144;
                  _loc6_ = _loc6_ ^ -2139062144;
                  _loc3_ = _loc6_ & _loc3_;
                  loop8:
                  while(true)
                  {
                     if(_loc3_ != 0)
                     {
                        var _temp_36:* = _loc8_ & 1;
                        _loc8_ = _loc7_;
                        if(_temp_36 == 0)
                        {
                           break;
                        }
                     }
                     while(true)
                     {
                        _loc8_ = li32(_loc5_);
                        _loc3_ = _loc8_ + -16843009;
                        _loc6_ = _loc8_ & -2139062144;
                        _loc6_ = _loc6_ ^ -2139062144;
                        _loc3_ = _loc6_ & _loc3_;
                        if(_loc3_ != 0)
                        {
                           if((_loc8_ & 0xFF) == 0)
                           {
                              _loc8_ = _loc5_ - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242;
                              break loop8;
                           }
                           if(li8(_loc5_ + 1) == 0)
                           {
                              var _temp_40:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc8_ = _loc5_ + _temp_40;
                              break loop8;
                           }
                           if(li8(_loc5_ + 2) == 0)
                           {
                              var _temp_41:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc8_ = _loc5_ + _temp_41;
                              break loop8;
                           }
                           if(li8(_loc5_ + 3) == 0)
                           {
                              var _temp_42:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc8_ = _loc5_ + _temp_42;
                              break loop8;
                           }
                        }
                        _loc5_ += 4;
                     }
                     break;
                  }
                  _loc2_ -= 16;
                  si32(_loc8_,_loc2_ + 8);
                  si32(2,_loc2_);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242,_loc2_ + 4);
                  _loc5_ = _loc4_ + 4;
                  _loc8_ = 1;
                  if(uint(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242) < uint(_loc5_))
                  {
                     _loc8_ = _loc7_;
                  }
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                  _loc2_ += 16;
                  _loc6_ = li32(_loc4_);
                  _loc3_ = _loc6_ + -16843009;
                  _loc6_ &= -2139062144;
                  _loc6_ = _loc6_ ^ -2139062144;
                  _loc3_ = _loc6_ & _loc3_;
                  loop9:
                  while(true)
                  {
                     if(_loc3_ != 0)
                     {
                        if((_loc8_ & 1) == 0)
                        {
                           break;
                        }
                     }
                     while(true)
                     {
                        _loc4_ = li32(_loc5_);
                        _loc3_ = _loc4_ + -16843009;
                        _loc6_ = _loc4_ & -2139062144;
                        _loc6_ = _loc6_ ^ -2139062144;
                        _loc3_ = _loc6_ & _loc3_;
                        if(_loc3_ != 0)
                        {
                           if((_loc4_ & 0xFF) == 0)
                           {
                              _loc7_ = _loc5_ - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242;
                              break loop9;
                           }
                           if(li8(_loc5_ + 1) == 0)
                           {
                              var _temp_50:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc7_ = _loc5_ + _temp_50;
                              break loop9;
                           }
                           if(li8(_loc5_ + 2) == 0)
                           {
                              var _temp_51:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc7_ = _loc5_ + _temp_51;
                              break loop9;
                           }
                           if(li8(_loc5_ + 3) == 0)
                           {
                              var _temp_52:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242);
                              _loc7_ = _loc5_ + _temp_52;
                              break loop9;
                           }
                        }
                        _loc5_ += 4;
                     }
                     break;
                  }
                  _loc2_ -= 16;
                  si32(_loc7_,_loc2_ + 8);
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str242,_loc2_ + 4);
                  si32(2,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_write();
                  _loc2_ += 16;
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_abort();
                  addr07ab:
                  si32(12,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                  _loc5_ = 0;
                  break;
               }
               while(true)
               {
                  _loc4_ = li32(_loc5_);
                  _loc3_ = _loc4_ + -16843009;
                  _loc6_ = _loc4_ & -2139062144;
                  _loc6_ = _loc6_ ^ -2139062144;
                  _loc3_ = _loc6_ & _loc3_;
                  if(_loc3_ != 0)
                  {
                     if((_loc4_ & 0xFF) == 0)
                     {
                        _loc5_ -= sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str49;
                        break;
                     }
                     if(li8(_loc5_ + 1) == 0)
                     {
                        var _temp_58:* = int(1 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str49);
                        _loc5_ += _temp_58;
                        break;
                     }
                     if(li8(_loc5_ + 2) == 0)
                     {
                        var _temp_59:* = int(2 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str49);
                        _loc5_ += _temp_59;
                        break;
                     }
                     if(li8(_loc5_ + 3) == 0)
                     {
                        var _temp_60:* = int(3 - sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str49);
                        _loc5_ += _temp_60;
                        break;
                     }
                  }
                  _loc5_ += 4;
               }
               §§goto(addr04f8);
            }
            _loc5_ = _loc8_ + 4;
            while(true)
            {
               _loc7_ = li32(_loc5_);
               _loc3_ = _loc7_ + -16843009;
               _loc6_ = _loc7_ & -2139062144;
               _loc6_ = _loc6_ ^ -2139062144;
               _loc3_ = _loc6_ & _loc3_;
               if(_loc3_ != 0)
               {
                  if((_loc7_ & 0xFF) == 0)
                  {
                     _loc9_ = _loc5_ - _loc4_;
                     break;
                  }
                  if(li8(_loc5_ + 1) == 0)
                  {
                     _loc9_ = int(1 - _loc4_) + _loc5_;
                     break;
                  }
                  if(li8(_loc5_ + 2) == 0)
                  {
                     _loc9_ = int(2 - _loc4_) + _loc5_;
                     break;
                  }
                  if(li8(_loc5_ + 3) == 0)
                  {
                     _loc9_ = int(3 - _loc4_) + _loc5_;
                     break;
                  }
               }
               _loc5_ += 4;
            }
            §§goto(addr036b);
         }
         §§goto(addr07ab);
      }
      sample.MEncrypt.eax = _loc5_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

