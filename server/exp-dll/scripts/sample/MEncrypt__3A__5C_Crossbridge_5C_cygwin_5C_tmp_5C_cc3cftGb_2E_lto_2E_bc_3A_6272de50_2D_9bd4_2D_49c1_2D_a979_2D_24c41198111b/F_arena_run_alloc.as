package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   
   public function F_arena_run_alloc() : void
   {
      var _temp_1:* = this;
      var _loc16_:int = 0;
      var _loc5_:int = 0;
      var _loc2_:int = 0;
      var _loc13_:int = 0;
      var _loc12_:int = 0;
      var _loc9_:int = 0;
      var _loc6_:int = 0;
      var _loc11_:int = 0;
      var _loc10_:int = 0;
      var _loc4_:int = 0;
      var _loc3_:int = 0;
      var _loc7_:int = 0;
      var _loc14_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc16_ = _loc1_;
      _loc2_ = li32(_loc16_ + 4);
      _loc3_ = _loc2_ & -4096;
      _loc5_ = li32(_loc16_);
      _loc7_ = _loc5_ + 48;
      _loc9_ = _loc5_ + 44;
      _loc11_ = 0;
      _loc12_ = li32(_loc16_ + 12);
      _loc13_ = li32(_loc16_ + 8);
      _loc14_ = _loc9_;
      loop0:
      while(true)
      {
         _loc14_ = li32(_loc14_);
         while(true)
         {
            _loc6_ = _loc11_;
            if(_loc7_ == _loc14_)
            {
               break loop0;
            }
            var _loc15_:int = li32(_loc14_ + 8);
            _loc6_ = _loc15_ & -4096;
            _loc10_ = _loc4_ = 1;
            if(uint(_loc3_) >= uint(_loc6_))
            {
               _loc10_ = 0;
            }
            if(uint(_loc3_) <= uint(_loc6_))
            {
               _loc4_ = 0;
            }
            _loc15_ = _loc10_ & 1;
            var _loc8_:int = _loc4_ & 1;
            _loc10_ = _loc8_ - _loc15_;
            if(_loc3_ == _loc6_)
            {
               _loc10_ = -1;
               if(_loc14_ == 0)
               {
                  _loc10_ = 0;
               }
            }
            if(_loc10_ <= -1)
            {
               break;
            }
            _loc6_ = _loc14_;
            if(_loc10_ < 1)
            {
               break loop0;
            }
            _loc15_ = li32(_loc14_ + 4);
            _loc14_ = _loc15_ & -2;
         }
         _loc11_ = _loc14_;
      }
      if(_loc6_ != 0)
      {
         var _temp_7:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask);
         _loc1_ -= 32;
         si32(_loc12_,_loc1_ + 16);
         si32(_loc13_,_loc1_ + 12);
         si32(_loc2_,_loc1_ + 8);
         si32(_loc5_,_loc1_);
         var _temp_8:* = _temp_7 ^ -1;
         _loc15_ = _loc6_ & _temp_8;
         var _temp_10:* = int(_loc15_ + 16);
         _loc8_ = _loc6_ - _temp_10;
         _loc8_ = (uint(_loc8_)) / 12;
         _loc8_ = _loc8_ << 12;
         _loc3_ = _loc8_ + _loc15_;
         si32(_loc3_,_loc1_ + 4);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_run_split();
         _loc1_ += 32;
      }
      else
      {
         _loc14_ = li32(_loc5_ + 36);
         if(_loc14_ != 0)
         {
            si32(0,_loc5_ + 36);
            addr02e3:
            _loc15_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_chunk_header_npages);
            _loc1_ -= 16;
            si32(_loc9_,_loc1_);
            _loc15_ *= 12;
            _loc15_ = _loc14_ + _loc15_;
            _loc15_ = _loc15_ + 16;
            si32(_loc15_,_loc1_ + 4);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_avail_tree_insert();
            _loc1_ += 16;
            _loc3_ = 0;
            if(_loc14_ != 0)
            {
               var _temp_19:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_chunk_header_npages);
               _loc1_ -= 32;
               si32(_loc12_,_loc1_ + 16);
               si32(_loc13_,_loc1_ + 12);
               si32(_loc2_,_loc1_ + 8);
               si32(_loc5_,_loc1_);
               _loc15_ = _temp_19 << 12;
               _loc3_ = _loc15_ + _loc14_;
               si32(_loc3_,_loc1_ + 4);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_run_split();
               _loc1_ += 32;
            }
         }
         else
         {
            var _temp_22:* = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize);
            _loc1_ -= 16;
            si32(1,_loc1_ + 4);
            si32(_temp_22,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_chunk_alloc();
            _loc3_ = 0;
            _loc1_ += 16;
            _loc14_ = sample.MEncrypt.eax;
            if(_loc14_ != 0)
            {
               si32(_loc5_,_loc14_);
               _loc3_ = 0;
               si32(_loc3_,_loc14_ + 12);
               _loc15_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_chunk_header_npages);
               if(_loc15_ != 0)
               {
                  _loc3_ = 0;
                  do
                  {
                     _loc15_ = _loc3_ * 3;
                     _loc15_ = _loc15_ << 2;
                     _loc15_ = _loc14_ + _loc15_;
                     si32(0,_loc15_ + 24);
                     _loc3_ += 1;
                     _loc15_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_chunk_header_npages);
                  }
                  while(uint(_loc3_) < uint(_loc15_));
               }
               _loc11_ = _loc3_ * 12;
               _loc15_ = _loc14_ + _loc11_;
               _loc8_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_maxclass);
               _loc8_ = _loc8_ | 4;
               si32(_loc8_,_loc15_ + 24);
               _loc3_ += 1;
               _loc15_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunk_npages);
               _loc7_ = _loc15_ + -1;
               if((uint(_loc7_)) > uint(_loc3_))
               {
                  _loc15_ = _loc11_ + _loc14_;
                  _loc11_ = _loc15_ + 36;
                  do
                  {
                     si32(4,_loc11_);
                     _loc3_ += 1;
                     _loc11_ += 12;
                  }
                  while(_loc15_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunk_npages), _loc7_ = _loc15_ + -1, (uint(_loc7_)) > uint(_loc3_));
               }
               _loc15_ = _loc7_ * 12;
               _loc15_ = _loc14_ + _loc15_;
               _loc8_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_maxclass);
               _loc8_ = _loc8_ | 4;
               si32(_loc8_,_loc15_ + 24);
               §§goto(addr02e3);
            }
         }
      }
      sample.MEncrypt.eax = _loc3_;
      _loc1_ = _loc16_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

