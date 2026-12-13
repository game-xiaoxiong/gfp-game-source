package sample.MEncrypt
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273;
   
   public function F__sync_synchronize() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc3_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
      if(_loc3_ == -1)
      {
         _loc3_ = int(Boolean(workerClass));
         si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
      }
      if(_loc3_ != 0)
      {
         mfence();
      }
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

