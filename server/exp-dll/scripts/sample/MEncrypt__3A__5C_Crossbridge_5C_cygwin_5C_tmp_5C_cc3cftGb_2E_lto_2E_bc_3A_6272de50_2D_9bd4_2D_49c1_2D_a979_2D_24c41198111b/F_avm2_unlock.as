package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.F__sync_synchronize;
   
   public function F_avm2_unlock() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc3_:int = 0;
      var _loc4_:int = 0;
      var _loc8_:int = 0;
      var _loc5_:int = 0;
      var _loc7_:int = 0;
      var _loc9_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li32(_loc1_);
      loop1:
      while(true)
      {
         _loc4_ = li32(_loc3_);
         if(_loc4_ >= 0)
         {
            _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
            if(_loc5_ == -1)
            {
               _loc5_ = int(Boolean(workerClass));
               si32(_loc5_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
            }
            if(_loc5_ != 0)
            {
               _loc5_ = casi32(_loc3_,_loc4_,0);
            }
            else
            {
               _loc5_ = li32(_loc3_);
               if(_loc5_ == _loc4_)
               {
                  si32(0,_loc3_);
               }
            }
            if(_loc5_ == _loc4_)
            {
               break;
            }
         }
         var _loc6_:int = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
         if(_loc6_ == 1)
         {
            threadArbMutexLock();
         }
         _loc4_ = 0;
         _loc7_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead);
         _loc5_ = _loc4_;
         while(true)
         {
            if(_loc7_ != 0)
            {
               do
               {
                  _loc6_ = li32(_loc7_ + 8);
                  if(_loc6_ == 1)
                  {
                     _loc8_ = li32(_loc7_ + 16);
                     _loc9_ = 1;
                     if(_loc8_ != _loc3_)
                     {
                        _loc9_ = 0;
                     }
                     _loc6_ = _loc9_ & 1;
                     _loc4_ = _loc6_ + _loc4_;
                     if(_loc8_ == _loc3_)
                     {
                        _loc5_ = _loc7_;
                     }
                  }
               }
               while(_loc7_ = li32(_loc7_), _loc7_ != 0);
               if(_loc5_ != 0)
               {
                  _loc9_ = li32(_loc5_ + 20);
                  _loc8_ = _loc9_ | -2147483648;
                  if(_loc4_ <= 1)
                  {
                     _loc8_ = _loc9_;
                  }
                  si32(_loc8_,_loc3_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt.F__sync_synchronize();
                  si32(0,_loc5_ + 8);
                  _loc3_ = li32(_loc5_ + 24);
                  _loc6_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
                  if(_loc6_ == 1)
                  {
                     var _temp_13:* = _loc3_ & 0x1F;
                     var _temp_15:* = 1 << _temp_13;
                     sample.MEncrypt.ESP = _loc2_;
                     sample.MEncrypt.F__sync_synchronize();
                     threadArbCondsNotify(_temp_15);
                     break;
                  }
                  break loop1;
               }
            }
            si32(0,_loc3_);
            sample.MEncrypt.ESP = _loc2_;
            sample.MEncrypt.F__sync_synchronize();
            break;
         }
         _loc6_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
         if(_loc6_ == 1)
         {
            threadArbMutexUnlock();
         }
         break;
      }
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

