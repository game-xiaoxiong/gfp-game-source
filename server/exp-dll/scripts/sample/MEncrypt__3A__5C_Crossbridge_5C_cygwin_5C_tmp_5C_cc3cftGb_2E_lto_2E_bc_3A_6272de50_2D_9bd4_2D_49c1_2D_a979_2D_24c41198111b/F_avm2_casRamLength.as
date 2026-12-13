package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.ram;
   import sample.MEncrypt.throwWhenOutOfMemory;
   
   public function F_avm2_casRamLength() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc5_:int = 0;
      var _loc4_:int = 0;
      var _loc3_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
      if(_loc3_ == -1)
      {
         _loc3_ = int(Boolean(workerClass));
         si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_haveWorkers_2E_4273);
      }
      _loc4_ = li32(_loc1_ + 4);
      _loc5_ = li32(_loc1_);
      if(_loc3_ != 0)
      {
         try
         {
            _loc5_ = int(sample.MEncrypt.ram.atomicCompareAndSwapLength(_loc5_,_loc4_));
         }
         catch(e:*)
         {
            var _temp_2:* = this;
            var _temp_3:* = e;
            if(throwWhenOutOfMemory)
            {
               throw e;
            }
            _loc5_ = -1;
         }
      }
      else
      {
         _loc5_ = sample.MEncrypt.ram.length;
         if(_loc5_ == _loc5_)
         {
            try
            {
               sample.MEncrypt.ram.length = _loc4_;
            }
            catch(e:*)
            {
               var _temp_6:* = this;
               var _temp_7:* = e;
               if(throwWhenOutOfMemory)
               {
                  throw e;
               }
               _loc5_ = -1;
            }
         }
      }
      sample.MEncrypt.eax = _loc5_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

