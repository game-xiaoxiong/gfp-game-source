package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.tcbp;
   
   public function F_avm2_self_lock() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc4_:int = 0;
      var _loc3_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947;
      _loc4_ = tcbp;
      if(_loc4_ != -1)
      {
         _loc3_ = _loc4_ + 16;
      }
      _loc4_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947);
      if(_loc4_ == -1)
      {
         var _loc5_:int = int(realThreadId);
         _loc4_ = _loc5_ + 1;
         si32(_loc4_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947);
      }
      if(_loc4_ != 0)
      {
         if(_loc3_ != sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947)
         {
            si32(_loc4_,_loc3_);
            si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sLock_2E_3947);
         }
      }
      _loc5_ = int(realThreadId);
      _loc4_ = _loc5_ + 1;
      _loc5_ = li32(_loc3_);
      _loc5_ = _loc5_ & 0x7FFFFFFF;
      if(_loc5_ != _loc4_)
      {
         _loc2_ -= 16;
         si32(_loc4_,_loc2_ + 4);
         si32(_loc3_,_loc2_);
         sample.MEncrypt.ESP = _loc2_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_lock_id();
         _loc2_ += 16;
      }
      _loc3_ = tcbp;
      if(_loc3_ == -1)
      {
         _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
         _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962;
      }
      else
      {
         _loc3_ += 20;
         _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
         if(_loc5_ != 0)
         {
            if(_loc3_ != sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962)
            {
               _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
               si32(_loc5_,_loc3_);
               si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sCounter_2E_3962);
            }
         }
      }
      _loc5_ = li32(_loc3_);
      _loc5_ = _loc5_ + 1;
      si32(_loc5_,_loc3_);
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

