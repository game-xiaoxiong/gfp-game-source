package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.ram;
   
   public function F_base_pages_alloc() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc3_:int = 0;
      var _loc6_:int = 0;
      var _loc5_:int = 0;
      var _loc7_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li32(_loc1_);
      loop1:
      while(true)
      {
         var _loc4_:int = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_mmap_2E_b);
         if(_loc4_ == 0)
         {
            if(_loc3_ != 0)
            {
               _loc2_ -= 16;
               _loc5_ = 0;
               si32(_loc5_,_loc2_);
               _loc4_ = _loc3_ + 4095;
               _loc6_ = _loc4_ & -4096;
               si32(_loc6_,_loc2_ + 4);
               sample.MEncrypt.ESP = _loc2_;
               sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_pages_map();
               _loc2_ += 16;
               _loc7_ = sample.MEncrypt.eax;
               if(_loc7_ != 0)
               {
                  si32(_loc7_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
                  _loc4_ = _loc7_ + _loc6_;
                  si32(_loc4_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_past_addr);
                  break;
               }
            }
         }
         _loc5_ = 1;
         _loc4_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._opt_dss_2E_b);
         if(_loc4_ == 0)
         {
            _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_prev);
            if(_loc4_ != -1)
            {
               var _loc8_:int = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask);
               _loc6_ = int(_loc8_ + _loc3_) & (_loc8_ ^ -1);
               while(true)
               {
                  _loc5_ = sample.MEncrypt.ram.length;
                  if(_loc5_ == -1)
                  {
                     si32(12,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                  }
                  si32(_loc5_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_max);
                  _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize_mask);
                  _loc4_ = _loc4_ & _loc5_;
                  _loc8_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._chunksize);
                  _loc5_ = _loc8_ - _loc4_;
                  _loc7_ = _loc6_;
                  if(uint(_loc5_) >= uint(_loc3_))
                  {
                     _loc7_ = 0;
                  }
                  _loc5_ = _loc7_ + _loc5_;
                  if(_loc5_ == 0)
                  {
                     _loc7_ = sample.MEncrypt.ram.length;
                  }
                  else
                  {
                     _loc4_ = _loc5_ + 4095;
                     var _temp_16:* = _loc4_ & -4096;
                     _loc7_ = int(sbrk(_temp_16,4096));
                  }
                  if(_loc7_ == -1)
                  {
                     si32(12,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                  }
                  si32(_loc7_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_prev);
                  _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_max);
                  if(_loc7_ == _loc4_)
                  {
                     _loc4_ = _loc7_ + _loc5_;
                     si32(_loc4_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_max);
                     si32(_loc7_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_next_addr);
                     si32(_loc4_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._base_past_addr);
                     _loc5_ = 0;
                     break loop1;
                  }
                  _loc5_ = 1;
                  if(_loc7_ == -1)
                  {
                     break loop1;
                  }
               }
            }
         }
         break;
      }
      sample.MEncrypt.eax = _loc5_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

