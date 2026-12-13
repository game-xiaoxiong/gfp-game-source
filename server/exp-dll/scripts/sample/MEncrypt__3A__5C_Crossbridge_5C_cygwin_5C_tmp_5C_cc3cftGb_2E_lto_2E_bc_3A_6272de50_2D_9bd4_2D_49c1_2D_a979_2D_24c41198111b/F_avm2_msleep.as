package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.F__sync_synchronize;
   import sample.MEncrypt.eax;
   
   public function F_avm2_msleep() : void
   {
      var _temp_1:* = this;
      var _loc17_:int = 0;
      var _loc4_:int = 0;
      var _loc6_:int = 0;
      var _loc13_:int = 0;
      var _loc3_:int = 0;
      var _loc10_:int = 0;
      var _loc11_:int = 0;
      var _loc9_:Number = NaN;
      var _loc14_:Number = NaN;
      var _loc16_:int = 0;
      var _loc15_:int = 0;
      var _loc5_:Number = NaN;
      var _loc2_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc17_ = _loc1_;
      _loc1_ -= 32;
      _loc5_ = new Date().time;
      _loc2_ = 0;
      _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
      if(_loc3_ == 1)
      {
         _loc4_ = li32(_loc17_ + 4);
         _loc6_ = li32(_loc4_) & 0x7FFFFFFF;
         var _temp_3:* = li32(_loc17_);
         si32(2,_loc17_ - 24);
         si32(_temp_3,_loc17_ - 20);
         si32(_loc4_,_loc17_ - 16);
         si32(_loc6_,_loc17_ - 12);
         si32(int(threadId),_loc17_ - 8);
         if(li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b) == 1)
         {
            threadArbMutexLock();
         }
         _loc3_ = li32(_loc17_ + 8);
         var _loc7_:Number = _loc3_;
         _loc9_ = _loc7_ + _loc5_;
         var _loc8_:int = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead);
         si32(_loc8_,_loc17_ - 32);
         _loc2_ = _loc17_ - 32;
         si32(_loc2_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead);
         _loc1_ -= 16;
         si32(_loc4_,_loc1_);
         sample.MEncrypt.ESP = _loc1_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_unlock();
         _loc1_ += 16;
         if(_loc3_ == 0)
         {
            _loc10_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead;
            if(li32(_loc17_ - 24) != 0)
            {
               do
               {
                  _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
                  if(_loc3_ != 0)
                  {
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt.F__sync_synchronize();
                     _loc11_ = int(threadArbCondWait(3000));
                     sample.MEncrypt.ESP = _loc1_;
                     sample.MEncrypt.F__sync_synchronize();
                  }
                  _loc9_ = new Date().time;
                  _loc10_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead;
                  _loc3_ = li32(_loc17_ - 24);
               }
               while(_loc3_ != 0);
            }
         }
         else
         {
            while(true)
            {
               _loc10_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead;
               if(_loc5_ >= _loc9_)
               {
                  break;
               }
               _loc10_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sArbRequestHead;
               if(li32(_loc17_ - 24) == 0)
               {
                  break;
               }
               if(li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b) == 1)
               {
                  var _loc12_:Number;
                  _loc13_ = _loc12_ = _loc9_ - _loc5_;
                  _loc14_ = -1;
                  if(_loc13_ != 0)
                  {
                     _loc14_ = _loc13_;
                  }
                  _loc15_ = 1;
                  _loc5_ = 3000;
                  _loc16_ = _loc15_;
                  if(_loc14_ <= _loc5_)
                  {
                     _loc16_ = 0;
                  }
                  if(_loc14_ >= 0)
                  {
                     _loc15_ = 0;
                  }
                  _loc3_ = _loc15_ | _loc16_;
                  if(_loc3_ == 0)
                  {
                     _loc5_ = _loc14_;
                  }
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt.F__sync_synchronize();
                  _loc10_ = int(threadArbCondWait(_loc5_));
                  sample.MEncrypt.ESP = _loc1_;
                  sample.MEncrypt.F__sync_synchronize();
               }
               _loc5_ = new Date().time;
            }
         }
         while(true)
         {
            _loc11_ = _loc10_;
            _loc10_ = li32(_loc11_);
            if(_loc10_ == 0)
            {
               break;
            }
            if(_loc10_ == _loc2_)
            {
               si32(li32(_loc10_),_loc11_);
               break;
            }
         }
         _loc3_ = li32(_loc17_ - 24);
         if(_loc3_ != 0)
         {
            _loc1_ -= 16;
            si32(_loc6_,_loc1_ + 4);
            si32(_loc4_,_loc1_);
            sample.MEncrypt.ESP = _loc1_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_lock_id();
            _loc1_ += 16;
         }
         _loc3_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._sIsThreaded_2E_b);
         if(_loc3_ == 1)
         {
            threadArbMutexUnlock();
         }
         _loc2_ = 1;
         _loc3_ = li32(_loc17_ - 24);
         if(_loc3_ != 0)
         {
            _loc2_ = 0;
         }
         _loc2_ &= 1;
      }
      sample.MEncrypt.eax = _loc2_;
      _loc1_ = _loc17_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

