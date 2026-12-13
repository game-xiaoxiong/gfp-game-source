package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.ram;
   
   public function F_munmap() : void
   {
      var _temp_1:* = this;
      var _loc2_:int = 0;
      var _loc12_:int = 0;
      var _loc1_:int = 0;
      var _loc4_:int = 0;
      var _loc9_:int = 0;
      var _loc10_:int = 0;
      var _loc11_:int = 0;
      var _loc7_:int = 0;
      var _loc3_:int = sample.MEncrypt.ESP;
      _loc2_ = _loc3_;
      _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
      if(_loc4_ == -1)
      {
         _loc4_ = int(Boolean(workerClass));
         si32(_loc4_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
      }
      if(_loc4_ != 0)
      {
         var _temp_4:* = int(threadId);
         _loc3_ -= 16;
         var _loc5_:int = _temp_4 + 8;
         si32(_loc5_,_loc3_ + 4);
         si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._smmapMtx,_loc3_);
         sample.MEncrypt.ESP = _loc3_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_lock_id();
         _loc3_ += 16;
      }
      var _loc6_:int = li32(_loc2_ + 4);
      _loc5_ = li32(_loc2_);
      _loc6_ = _loc5_ + _loc6_;
      _loc6_ = _loc6_ + 4095;
      _loc7_ = _loc6_ >>> 12;
      _loc6_ = _loc5_ >> 31;
      _loc6_ = _loc6_ >>> 20;
      _loc5_ += _loc6_;
      _loc4_ = _loc5_ >> 12;
      if(_loc7_ != _loc4_)
      {
         do
         {
            _loc5_ = _loc4_ & 0x1F;
            _loc5_ = 1 << _loc5_;
            _loc5_ = _loc5_ ^ -1;
            _loc6_ = _loc4_ & -32;
            _loc6_ = _loc6_ >>> 3;
            _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockAllocBitSet + _loc6_;
            var _loc8_:int = li32(_loc6_);
            _loc5_ = _loc8_ & _loc5_;
            si32(_loc5_,_loc6_);
            _loc4_ += 1;
         }
         while(_loc7_ != _loc4_);
      }
      sample.MEncrypt.ESP = _loc3_ & -16;
      _loc7_ = (sample.MEncrypt.ram.length + 4095) / 4096;
      _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockCount);
      if(_loc7_ > _loc4_)
      {
         do
         {
            _loc5_ = _loc4_ & 0x1F;
            _loc5_ = 1 << _loc5_;
            _loc6_ = _loc4_ & -32;
            _loc6_ = _loc6_ >>> 3;
            _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockAllocBitSet + _loc6_;
            _loc8_ = li32(_loc6_);
            _loc5_ |= _loc8_;
            si32(_loc5_,_loc6_);
            _loc4_ += 1;
         }
         while(_loc7_ != _loc4_);
      }
      si32(_loc7_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockCount);
      _loc9_ = _loc7_ << 12;
      _loc10_ = _loc7_ + -1;
      _loc11_ = -1;
      do
      {
         _loc12_ = _loc9_;
         _loc4_ = _loc10_;
         _loc1_ = _loc11_;
         if(_loc4_ == -1)
         {
            break;
         }
         var _temp_21:* = _loc4_ & 0x1F;
         var _temp_26:* = 1 << _temp_21;
         var _temp_23:* = (_loc6_ = _loc4_ & -32) >>> 3;
         _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockAllocBitSet + _temp_23;
         _loc6_ = li32(_loc6_);
         var _temp_27:* = _loc6_ & _temp_26;
         _loc9_ = _loc12_ + -4096;
         _loc10_ = _loc4_ + -1;
         _loc11_ = _loc1_ + -1;
      }
      while(_temp_27 == 0);
      while(true)
      {
         _loc5_ = _loc1_ ^ -1;
         if(_loc5_ >= 256)
         {
            _loc3_ -= 16;
            si32(_loc12_,_loc3_ + 4);
            _loc7_ <<= 12;
            si32(_loc7_,_loc3_);
            sample.MEncrypt.ESP = _loc3_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_casRamLength();
            _loc3_ += 16;
            _loc1_ = sample.MEncrypt.eax;
            if(_loc1_ == -1)
            {
               _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
               if(_loc4_ == -1)
               {
                  _loc4_ = int(Boolean(workerClass));
                  si32(_loc4_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
               }
               if(_loc4_ != 0)
               {
                  _loc3_ -= 16;
                  si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._smmapMtx,_loc3_);
                  sample.MEncrypt.ESP = _loc3_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_unlock();
                  _loc3_ += 16;
               }
               si32(22,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
               _loc7_ = -1;
               break;
            }
            if(_loc1_ == _loc7_)
            {
               _loc5_ = _loc4_ + 1;
               si32(_loc5_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockCount);
            }
         }
         _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
         if(_loc4_ == -1)
         {
            _loc4_ = int(Boolean(workerClass));
            si32(_loc4_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
         }
         _loc7_ = 0;
         if(_loc4_ != 0)
         {
            _loc3_ -= 16;
            si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._smmapMtx,_loc3_);
            sample.MEncrypt.ESP = _loc3_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_unlock();
            _loc3_ += 16;
            _loc7_ = 0;
         }
         break;
      }
      sample.MEncrypt.eax = _loc7_;
      _loc3_ = _loc2_;
      sample.MEncrypt.ESP = _loc3_;
   }
}

