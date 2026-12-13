package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.F_malloc;
   import sample.MEncrypt.Fmemset;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.ram;
   
   public function F___sys_mmap() : void
   {
      var _temp_1:* = this;
      var _loc13_:int = 0;
      var _loc4_:int = 0;
      var _loc2_:int = 0;
      var _loc10_:int = 0;
      var _loc5_:int = 0;
      var _loc11_:int = 0;
      var _loc12_:int = 0;
      var _loc3_:int = 0;
      var _loc6_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc13_ = _loc1_;
      _loc2_ = li32(_loc13_ + 16);
      _loc3_ = li32(_loc13_ + 8);
      _loc4_ = li32(_loc13_ + 4);
      if(_loc2_ >= 0)
      {
         _loc6_ = 0;
         if(_loc2_ == 0)
         {
            var _temp_4:* = li32(_loc13_ + 24);
            var _temp_3:* = li32(_loc13_ + 20);
            var _loc9_:int = li32(_loc13_);
            _loc1_ -= 32;
            si32(_temp_3,_loc1_ + 20);
            si32(-1,_loc1_ + 16);
            si32(4096,_loc1_ + 12);
            si32(_loc3_,_loc1_ + 8);
            si32(_loc4_,_loc1_ + 4);
            si32(_loc9_,_loc1_);
            si32(_temp_4,_loc1_ + 24);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_mmap();
            _loc6_ = 0;
            _loc1_ += 32;
            _loc4_ = sample.MEncrypt.eax;
            if(_loc4_ != 0)
            {
               _loc1_ -= 16;
               si32(3145728,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt.F_malloc();
               _loc1_ += 16;
               _loc6_ = _loc4_;
            }
         }
      }
      else
      {
         loop6:
         while(true)
         {
            _loc6_ = li32(_loc13_ + 12);
            if(_loc6_ != 0)
            {
               var _loc7_:int = _loc6_ & 0x1000;
               if(_loc7_ == 0)
               {
                  si32(22,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                  _loc6_ = -1;
                  break;
               }
            }
            _loc7_ = _loc3_ & 4;
            if(_loc7_ != 0)
            {
               si32(22,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
               _loc6_ = -1;
               break;
            }
            _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
            if(_loc3_ == -1)
            {
               _loc3_ = int(Boolean(workerClass));
               si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
            }
            if(_loc3_ != 0)
            {
               var _temp_11:* = int(threadId);
               _loc1_ -= 16;
               _loc7_ = _temp_11 + 8;
               si32(_loc7_,_loc1_ + 4);
               si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._smmapMtx,_loc1_);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_lock_id();
               _loc1_ += 16;
            }
            _loc7_ = _loc4_ + 4095;
            _loc3_ = _loc7_ >>> 12;
            _loc2_ = 0 - _loc3_;
            while(true)
            {
               _loc10_ = sample.MEncrypt.ram.length;
               if(_loc10_ <= -1)
               {
                  sample.MEncrypt.ESP = _loc1_ & -16;
                  _loc6_ = (sample.MEncrypt.ram.length + 4095) / 4096;
               }
               else
               {
                  _loc7_ = _loc10_ + 4095;
                  _loc9_ = _loc7_ >> 31;
                  var _temp_24:* = _loc9_ >>> 20;
                  _loc7_ += _temp_24;
                  _loc6_ = _loc7_ >> 12;
               }
               _loc11_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockCount);
               if(_loc6_ > _loc11_)
               {
                  do
                  {
                     _loc7_ = _loc11_ & 0x1F;
                     _loc7_ = 1 << _loc7_;
                     _loc9_ = _loc11_ & -32;
                     _loc9_ = _loc9_ >>> 3;
                     _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockAllocBitSet + _loc9_;
                     var _loc8_:int = li32(_loc9_);
                     _loc7_ |= _loc8_;
                     si32(_loc7_,_loc9_);
                     _loc11_ += 1;
                  }
                  while(_loc6_ != _loc11_);
               }
               si32(_loc6_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockCount);
               _loc12_ = _loc6_;
               loop2:
               while(true)
               {
                  _loc5_ = _loc12_;
                  if(_loc5_ < _loc3_)
                  {
                     break;
                  }
                  _loc12_ = _loc2_ + _loc5_;
                  _loc11_ = _loc5_ - _loc3_;
                  while(_loc12_ < _loc5_)
                  {
                     var _temp_44:* = _loc12_ & 0x1F;
                     var _temp_49:* = 1 << _temp_44;
                     var _temp_46:* = (_loc9_ = _loc12_ & -32) >>> 3;
                     _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockAllocBitSet + _temp_46;
                     _loc9_ = li32(_loc9_);
                     _loc7_ = _loc9_ & _temp_49;
                     if(_loc7_ == 0)
                     {
                        _loc12_ += 1;
                        continue;
                     }
                     continue loop2;
                  }
                  if(_loc11_ >= 0)
                  {
                     _loc12_ = _loc2_;
                     if(_loc3_ != 0)
                     {
                        do
                        {
                           _loc9_ = _loc5_ + _loc12_;
                           _loc7_ = _loc9_ & 0x1F;
                           _loc7_ = 1 << _loc7_;
                           _loc9_ &= -32;
                           _loc9_ = _loc9_ >>> 3;
                           _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockAllocBitSet + _loc9_;
                           _loc8_ = li32(_loc9_);
                           _loc7_ |= _loc8_;
                           si32(_loc7_,_loc9_);
                        }
                        while(_loc12_ += 1, _loc12_ != 0);
                     }
                  }
                  if(_loc11_ <= -1)
                  {
                     break;
                  }
                  _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                  if(_loc3_ == -1)
                  {
                     _loc3_ = int(Boolean(workerClass));
                     si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                  }
                  if(_loc3_ != 0)
                  {
                     _loc1_ -= 16;
                     si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._smmapMtx,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_unlock();
                     _loc1_ += 16;
                  }
                  _loc6_ = _loc11_ << 12;
                  _loc1_ -= 16;
                  si32(_loc4_,_loc1_ + 8);
                  si32(0,_loc1_ + 4);
                  si32(_loc6_,_loc1_);
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt.Fmemset();
                  _loc1_ += 16;
                  break loop6;
               }
               _loc1_ -= 16;
               si32(_loc10_,_loc1_);
               _loc11_ = _loc6_ + _loc3_;
               _loc7_ = _loc11_ << 12;
               si32(_loc7_,_loc1_ + 4);
               sample.MEncrypt.ESP = _loc1_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_casRamLength();
               _loc1_ += 16;
               _loc5_ = sample.MEncrypt.eax;
               if(_loc5_ == -1)
               {
                  _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                  if(_loc4_ == -1)
                  {
                     _loc4_ = int(Boolean(workerClass));
                     si32(_loc4_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                  }
                  if(_loc4_ != 0)
                  {
                     _loc1_ -= 16;
                     si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._smmapMtx,_loc1_);
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_unlock();
                     _loc1_ += 16;
                  }
                  si32(12,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                  _loc6_ = -1;
                  break loop6;
               }
               if(_loc5_ != _loc10_)
               {
                  continue;
               }
               if(_loc3_ != 0)
               {
                  _loc2_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockCount);
                  do
                  {
                     _loc7_ = _loc2_ & 0x1F;
                     _loc7_ = 1 << _loc7_;
                     _loc9_ = _loc2_ & -32;
                     _loc9_ = _loc9_ >>> 3;
                     _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockAllocBitSet + _loc9_;
                     _loc8_ = li32(_loc9_);
                     _loc7_ |= _loc8_;
                     si32(_loc7_,_loc9_);
                     _loc2_ += 1;
                     _loc3_ += -1;
                  }
                  while(_loc3_ != 0);
               }
               si32(_loc11_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._mmapBlockCount);
               _loc11_ = _loc6_;
               §§goto(addr0430);
            }
            break;
         }
      }
      sample.MEncrypt.eax = _loc6_;
      _loc1_ = _loc13_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

