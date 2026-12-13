package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.F_malloc;
   import sample.MEncrypt.eax;
   
   public function F_load_msgcat() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc5_:int = 0;
      var _loc6_:int = 0;
      var _loc3_:int = 0;
      var _loc4_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc2_ -= 96;
      _loc2_ -= 16;
      si32(0,_loc2_ + 8);
      si32(0,_loc2_ + 4);
      _loc3_ = li32(_loc1_);
      si32(_loc3_,_loc2_);
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_open();
      _loc4_ = -1;
      _loc2_ += 16;
      _loc5_ = sample.MEncrypt.eax;
      if(_loc5_ != -1)
      {
         _loc2_ -= 16;
         si32(int(_loc1_ - 96),_loc2_ + 4);
         si32(_loc5_,_loc2_);
         sample.MEncrypt.ESP = _loc2_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_fstat();
         _loc2_ += 16;
         if(sample.MEncrypt.eax != 0)
         {
            _loc2_ -= 16;
            si32(_loc5_,_loc2_);
            sample.MEncrypt.ESP = _loc2_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_close();
            _loc2_ += 16;
            _loc4_ = -1;
         }
         else
         {
            var _temp_6:* = li32(_loc1_ - 48);
            _loc2_ -= 32;
            si32(_loc5_,_loc2_ + 16);
            si32(1,_loc2_ + 12);
            si32(1,_loc2_ + 8);
            si32(_temp_6,_loc2_ + 4);
            si32(0,_loc2_);
            sample.MEncrypt.ESP = _loc2_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_mmap();
            _loc2_ += 32;
            _loc6_ = sample.MEncrypt.eax;
            _loc2_ -= 16;
            si32(_loc5_,_loc2_);
            sample.MEncrypt.ESP = _loc2_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_close();
            _loc2_ += 16;
            _loc4_ = -1;
            if(_loc6_ != -1)
            {
               if(li32(_loc6_) != -1979741953)
               {
                  var _temp_9:* = li32(_loc1_ - 48);
                  _loc2_ -= 16;
                  si32(_temp_9,_loc2_ + 4);
                  si32(_loc6_,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_munmap();
                  _loc2_ += 16;
                  si32(22,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                  _loc4_ = -1;
               }
               else
               {
                  _loc2_ -= 16;
                  si32(8,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt.F_malloc();
                  _loc2_ += 16;
                  _loc4_ = sample.MEncrypt.eax;
                  if(_loc4_ == 0)
                  {
                     var _temp_13:* = li32(_loc1_ - 48);
                     _loc2_ -= 16;
                     si32(_temp_13,_loc2_ + 4);
                     si32(_loc6_,_loc2_);
                     sample.MEncrypt.ESP = _loc2_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_munmap();
                     _loc2_ += 16;
                     _loc4_ = -1;
                  }
                  else
                  {
                     si32(_loc6_,_loc4_);
                     si32(li32(_loc1_ - 48),_loc4_ + 4);
                  }
               }
            }
         }
      }
      sample.MEncrypt.eax = _loc4_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

