package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.F__sync_synchronize;
   
   public function F_avm2_lock_id() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc5_:int = 0;
      var _loc9_:int = 0;
      var _loc8_:int = 0;
      var _loc3_:int = 0;
      var _loc7_:int = 0;
      var _loc4_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc2_ -= 32;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
      if(_loc3_ == -1)
      {
         _loc3_ = int(Boolean(workerClass));
         si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
      }
      _loc4_ = li32(_loc1_ + 4);
      _loc5_ = li32(_loc1_);
      if(_loc3_ == 0)
      {
         var _loc6_:int = li32(_loc5_);
         if(_loc6_ == 0)
         {
            si32(_loc4_,_loc5_);
         }
         else
         {
            addr0088:
            _loc6_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
            if(_loc6_ == 1)
            {
               threadArbMutexLock();
            }
            _loc7_ = li32(_loc5_);
            _loc3_ = int(Boolean(workerClass));
            do
            {
               _loc8_ = _loc7_;
               _loc7_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
               if(_loc7_ == -1)
               {
                  si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                  _loc7_ = _loc3_;
               }
               _loc9_ = _loc8_ | -2147483648;
               if(_loc7_ != 0)
               {
                  _loc7_ = casi32(_loc5_,_loc8_,_loc9_);
               }
               else
               {
                  _loc7_ = li32(_loc5_);
                  if(_loc7_ == _loc8_)
                  {
                     si32(_loc9_,_loc5_);
                  }
               }
            }
            while(_loc7_ != _loc8_);
            if(_loc8_ == 0)
            {
               si32(_loc4_,_loc5_);
               sample.MEncrypt.ESP = _loc2_;
               sample.MEncrypt.F__sync_synchronize();
            }
            else
            {
               si32(1,_loc1_ - 24);
               si32(_loc5_,_loc1_ - 16);
               si32(_loc4_,_loc1_ - 12);
               _loc6_ = int(threadId);
               si32(_loc6_,_loc1_ - 8);
               _loc6_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead);
               si32(_loc6_,_loc1_ - 32);
               _loc5_ = _loc1_ - 32;
               si32(_loc5_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead);
               do
               {
                  _loc6_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
                  if(_loc6_ == 1)
                  {
                     sample.MEncrypt.ESP = _loc2_;
                     sample.MEncrypt.F__sync_synchronize();
                     _loc4_ = int(threadArbCondWait(3000));
                     sample.MEncrypt.ESP = _loc2_;
                     sample.MEncrypt.F__sync_synchronize();
                  }
                  _loc4_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead;
               }
               while(_loc6_ = li32(_loc1_ - 24), _loc6_ != 0);
               while(true)
               {
                  _loc3_ = _loc4_;
                  _loc4_ = li32(_loc3_);
                  if(_loc4_ == 0)
                  {
                     break;
                  }
                  if(_loc4_ == _loc5_)
                  {
                     _loc6_ = li32(_loc4_);
                     si32(_loc6_,_loc3_);
                     break;
                  }
               }
            }
            _loc6_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
            if(_loc6_ == 1)
            {
               threadArbMutexUnlock();
            }
         }
      }
      else
      {
         _loc6_ = casi32(_loc5_,0,_loc4_);
         if(_loc6_ != 0)
         {
            §§goto(addr0088);
         }
      }
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

