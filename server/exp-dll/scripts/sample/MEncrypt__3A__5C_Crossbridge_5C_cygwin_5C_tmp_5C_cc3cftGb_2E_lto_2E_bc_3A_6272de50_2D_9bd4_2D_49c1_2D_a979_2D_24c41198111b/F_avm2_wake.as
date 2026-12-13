package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.F__sync_synchronize;
   import sample.MEncrypt.eax;
   
   public function F_avm2_wake() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc4_:int = 0;
      var _loc8_:int = 0;
      var _loc9_:int = 0;
      var _loc3_:int = 0;
      var _loc6_:int = 0;
      var _loc7_:int = 0;
      var _loc5_:int = 0;
      var _loc10_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
      if(_loc3_ == 1)
      {
         threadArbMutexLock();
      }
      _loc4_ = li32(_loc1_);
      _loc5_ = 0;
      _loc6_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead);
      _loc7_ = _loc5_;
      _loc8_ = _loc5_;
      loop3:
      while(true)
      {
         if(_loc6_ != 0)
         {
            do
            {
               _loc3_ = li32(_loc6_ + 8);
               if(_loc3_ == 2)
               {
                  if(li32(_loc6_ + 12) == _loc4_)
                  {
                     si32(_loc7_,_loc6_ + 4);
                     _loc5_ = 1;
                     _loc7_ = _loc6_;
                  }
               }
            }
            while(_loc6_ = li32(_loc6_), _loc6_ != 0);
            _loc4_ = 0;
            while(true)
            {
               if(_loc7_ != 0)
               {
                  do
                  {
                     _loc9_ = li32(_loc7_ + 16);
                     _loc10_ = li32(_loc9_);
                     do
                     {
                        _loc6_ = _loc10_;
                        _loc10_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                        if(_loc10_ == -1)
                        {
                           _loc10_ = int(Boolean(workerClass));
                           si32(_loc10_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                        }
                        _loc8_ = _loc6_ | -2147483648;
                        if(_loc10_ != 0)
                        {
                           _loc10_ = casi32(_loc9_,_loc6_,_loc8_);
                        }
                        else
                        {
                           _loc10_ = li32(_loc9_);
                           if(_loc10_ == _loc6_)
                           {
                              si32(_loc8_,_loc9_);
                           }
                        }
                     }
                     while(_loc10_ != _loc6_);
                     if(_loc6_ == 0)
                     {
                        var _temp_7:* = li32(_loc7_ + 16);
                        si32(li32(_loc7_ + 20),_temp_7);
                        sample.MEncrypt.ESP = _loc2_;
                        sample.MEncrypt.F__sync_synchronize();
                        si32(0,_loc7_ + 8);
                        var _temp_9:* = li32(_loc7_ + 24) & 0x1F;
                        _loc4_ = 1 << _temp_9 | _loc4_;
                     }
                     else
                     {
                        si32(1,_loc7_ + 8);
                     }
                  }
                  while(_loc7_ = li32(_loc7_ + 4), _loc7_ != 0);
                  if(_loc4_ != 0)
                  {
                     var _temp_11:* = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
                     _loc8_ = _loc5_;
                     if(_temp_11 == 1)
                     {
                        sample.MEncrypt.ESP = _loc2_;
                        sample.MEncrypt.F__sync_synchronize();
                        threadArbCondsNotify(_loc4_);
                        _loc8_ = _loc5_;
                        break;
                     }
                     break loop3;
                  }
               }
               _loc3_ = _loc5_ & 0xFF;
               _loc8_ = 0;
               if(_loc3_ != 0)
               {
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt.F__sync_synchronize();
                  _loc8_ = _loc5_;
               }
               break;
            }
         }
         _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
         if(_loc3_ == 1)
         {
            threadArbMutexUnlock();
         }
         break;
      }
      _loc3_ = _loc8_ & 0xFF;
      sample.MEncrypt.eax = _loc3_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

