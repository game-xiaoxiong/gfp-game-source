package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.Fmemset;
   
   public function F_arena_run_split() : void
   {
      var _temp_1:* = this;
      var _loc18_:int = 0;
      var _loc17_:int = 0;
      var _loc10_:int = 0;
      var _loc9_:int = 0;
      var _loc5_:int = 0;
      var _loc16_:int = 0;
      var _loc4_:int = 0;
      var _loc6_:int = 0;
      var _loc13_:int = 0;
      var _loc15_:int = 0;
      var _loc2_:int = 0;
      var _loc3_:int = 0;
      var _loc8_:int = 0;
      var _loc11_:int = 0;
      var _loc7_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc18_ = _loc1_;
      _loc2_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask);
      _loc2_ ^= -1;
      _loc3_ = li32(_loc18_ + 4);
      _loc5_ = _loc3_ & _loc2_;
      _loc7_ = _loc3_ - _loc5_;
      _loc9_ = _loc7_ >>> 12;
      _loc11_ = _loc9_ * 12;
      _loc13_ = _loc5_ + _loc11_;
      _loc15_ = li32(_loc13_ + 24);
      _loc2_ = _loc13_ + 16;
      _loc16_ = li32(_loc5_ + 12);
      _loc1_ -= 16;
      si32(_loc2_,_loc1_ + 4);
      _loc17_ = li32(_loc18_);
      _loc6_ = _loc17_ + 44;
      si32(_loc6_,_loc1_);
      _loc4_ = _loc15_ >>> 12;
      sample.MEncrypt.ESP = _loc1_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_avail_tree_remove();
      _loc1_ += 16;
      _loc10_ = li32(_loc18_ + 8);
      _loc8_ = _loc10_ >>> 12;
      if(_loc4_ != _loc8_)
      {
         _loc2_ = int(_loc4_ - _loc8_) << 12;
         _loc15_ = _loc9_ + _loc8_;
         var _temp_11:* = int(_loc15_ * 12);
         var _loc14_:int;
         _loc15_ = (_loc14_ = _loc5_ + 16) + _temp_11;
         var _loc12_:int = li32(_loc15_ + 8);
         _loc12_ = _loc12_ & 0x0FFF;
         _loc12_ = _loc12_ | _loc2_;
         si32(_loc12_,_loc15_ + 8);
         _loc12_ = _loc9_ + _loc4_;
         _loc12_ = _loc12_ * 12;
         _loc14_ = _loc12_ + _loc14_;
         _loc12_ = li32(_loc14_ - 4);
         _loc12_ = _loc12_ & 0x0FFF;
         si32(_loc12_ | _loc2_,_loc14_ - 4);
         _loc1_ -= 16;
         si32(_loc15_,_loc1_ + 4);
         si32(_loc6_,_loc1_);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_avail_tree_insert();
         _loc1_ += 16;
      }
      _loc9_ = li32(_loc18_ + 12);
      if(_loc8_ == 0)
      {
         if(_loc9_ != 0)
         {
            addr02dc:
            _loc2_ = li32(_loc13_ + 24);
            _loc2_ |= _loc10_;
            si32(_loc2_,_loc13_ + 24);
         }
      }
      else
      {
         _loc3_ |= 1;
         if(_loc9_ != 0)
         {
            _loc3_ = 3;
         }
         _loc2_ = li32(_loc18_ + 16);
         if(_loc2_ == 0)
         {
            _loc11_ = int(_loc11_ + _loc5_) + 24;
            _loc8_ = _loc10_ >>> 12;
            do
            {
               _loc2_ = li8(_loc11_);
               _loc2_ &= 8;
               if(_loc2_ != 0)
               {
                  si32(int(li32(_loc5_ + 12) + -1),_loc5_ + 12);
                  si32(int(li32(_loc17_ + 40) + -1),_loc17_ + 40);
               }
               si32(_loc3_,_loc11_);
               _loc8_ += -1;
               _loc11_ += 12;
            }
            while(_loc8_ != 0);
         }
         else
         {
            _loc7_ = (_loc7_ & -4096) + _loc5_;
            _loc11_ = int(_loc11_ + _loc5_) + 24;
            do
            {
               _loc2_ = li8(_loc11_);
               _loc2_ &= 4;
               if(_loc2_ == 0)
               {
                  _loc1_ -= 16;
                  si32(4096,_loc1_ + 8);
                  si32(0,_loc1_ + 4);
                  si32(_loc7_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt.Fmemset();
                  _loc1_ += 16;
               }
               _loc2_ = li8(_loc11_);
               _loc2_ &= 8;
               if(_loc2_ != 0)
               {
                  si32(int(li32(_loc5_ + 12) + -1),_loc5_ + 12);
                  si32(int(li32(_loc17_ + 40) + -1),_loc17_ + 40);
               }
               si32(_loc3_,_loc11_);
               _loc7_ += 4096;
               _loc11_ += 12;
            }
            while(_loc8_ += -1, _loc8_ != 0);
         }
         if(_loc9_ != 0)
         {
            §§goto(addr02dc);
         }
      }
      _loc2_ = li32(_loc5_ + 12);
      if(_loc2_ == 0)
      {
         if(_loc16_ != 0)
         {
            _loc1_ -= 16;
            si32(_loc5_,_loc1_ + 4);
            si32(int(_loc17_ + 4),_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_arena_chunk_tree_dirty_remove();
            _loc1_ += 16;
         }
      }
      _loc1_ = _loc18_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

