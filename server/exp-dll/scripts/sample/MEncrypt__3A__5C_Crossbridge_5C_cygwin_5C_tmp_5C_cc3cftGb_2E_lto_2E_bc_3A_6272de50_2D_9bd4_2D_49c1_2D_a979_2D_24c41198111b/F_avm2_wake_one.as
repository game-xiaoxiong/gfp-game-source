package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.F__sync_synchronize;
   
   public function F_avm2_wake_one() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc4_:int = 0;
      var _loc9_:int = 0;
      var _loc8_:int = 0;
      var _loc3_:int = 0;
      var _loc6_:int = 0;
      var _loc5_:int = 0;
      var _loc7_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
      if(_loc3_ == 1)
      {
         threadArbMutexLock();
      }
      _loc4_ = li32(_loc1_);
      _loc5_ = 0;
      while(true)
      {
         _loc6_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead);
         if(_loc6_ != 0)
         {
            do
            {
               _loc3_ = li32(_loc6_ + 8);
               if(_loc3_ == 2)
               {
                  if(li32(_loc6_ + 12) == _loc4_)
                  {
                     _loc5_ = _loc6_;
                  }
               }
            }
            while(_loc6_ = li32(_loc6_), _loc6_ != 0);
            if(_loc5_ != 0)
            {
               _loc6_ = li32(_loc5_ + 16);
               _loc7_ = li32(_loc6_);
               _loc8_ = int(Boolean(workerClass));
               do
               {
                  _loc4_ = _loc7_;
                  _loc7_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                  if(_loc7_ == -1)
                  {
                     si32(_loc8_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
                     _loc7_ = _loc8_;
                  }
                  _loc9_ = _loc4_ | -2147483648;
                  if(_loc7_ != 0)
                  {
                     _loc7_ = casi32(_loc6_,_loc4_,_loc9_);
                  }
                  else
                  {
                     _loc7_ = li32(_loc6_);
                     if(_loc7_ == _loc4_)
                     {
                        si32(_loc9_,_loc6_);
                     }
                  }
               }
               while(_loc7_ != _loc4_);
               if(_loc4_ != 0)
               {
                  si32(1,_loc5_ + 8);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt.F__sync_synchronize();
               }
               else
               {
                  var _temp_9:* = li32(_loc5_ + 16);
                  var _loc10_:int;
                  si32(_loc10_ = li32(_loc5_ + 20),_temp_9);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt.F__sync_synchronize();
                  si32(0,_loc5_ + 8);
                  _loc5_ = li32(_loc5_ + 24);
                  if(li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b) != 1)
                  {
                     break;
                  }
                  var _temp_11:* = _loc5_ & 0x1F;
                  var _temp_13:* = 1 << _temp_11;
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt.F__sync_synchronize();
                  threadArbCondsNotify(_temp_13);
               }
            }
         }
         _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
         if(_loc3_ == 1)
         {
            threadArbMutexUnlock();
         }
         break;
      }
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

