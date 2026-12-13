package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   
   public function F_mmap() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc9_:int = 0;
      var _loc8_:int = 0;
      var _loc7_:int = 0;
      var _loc6_:int = 0;
      var _loc5_:int = 0;
      var _loc3_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc2_ -= 16;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._osreldate_2E_1512);
      if(_loc3_ == 0)
      {
         si32(1,_loc1_ - 12);
         si32(24,_loc1_ - 8);
         si32(0,_loc1_ - 16);
         si32(4,_loc1_ - 4);
         _loc2_ -= 32;
         si32(0,_loc2_ + 16);
         var _loc4_:int = _loc1_ - 4;
         si32(_loc4_,_loc2_ + 12);
         _loc4_ = _loc1_ - 16;
         si32(_loc4_,_loc2_ + 8);
         si32(2,_loc2_ + 4);
         _loc4_ = _loc1_ - 12;
         si32(_loc4_,_loc2_);
         sample.MEncrypt.ESP = _loc2_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_sysctl();
         _loc2_ += 32;
         while(true)
         {
            _loc4_ = sample.MEncrypt.eax;
            if(_loc4_ == 0)
            {
               _loc3_ = li32(_loc1_ - 16);
               if(_loc3_ >= 1)
               {
                  _loc4_ = li32(_loc1_ - 4);
                  if(_loc4_ == 4)
                  {
                     si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._osreldate_2E_1512);
                     break;
                  }
               }
            }
            _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._osreldate_2E_1512);
            break;
         }
      }
      _loc5_ = li32(_loc1_ + 16);
      _loc6_ = li32(_loc1_ + 12);
      _loc7_ = li32(_loc1_ + 8);
      _loc8_ = li32(_loc1_ + 4);
      _loc9_ = li32(_loc1_);
      if(_loc3_ >= 700051)
      {
         _loc2_ -= 32;
         si32(0,_loc2_ + 24);
         si32(0,_loc2_ + 20);
         si32(_loc5_,_loc2_ + 16);
         si32(_loc6_,_loc2_ + 12);
         si32(_loc7_,_loc2_ + 8);
         si32(_loc8_,_loc2_ + 4);
         si32(_loc9_,_loc2_);
         sample.MEncrypt.ESP = _loc2_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_mmap();
         _loc2_ += 32;
         _loc9_ = sample.MEncrypt.eax;
      }
      else
      {
         _loc2_ -= 32;
         si32(_loc5_,_loc2_ + 16);
         si32(_loc6_,_loc2_ + 12);
         si32(_loc7_,_loc2_ + 8);
         si32(_loc8_,_loc2_ + 4);
         si32(_loc9_,_loc2_);
         sample.MEncrypt.ESP = _loc2_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F___sys_freebsd6_mmap();
         _loc2_ += 32;
         _loc9_ = sample.MEncrypt.eax;
      }
      sample.MEncrypt.eax = _loc9_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

