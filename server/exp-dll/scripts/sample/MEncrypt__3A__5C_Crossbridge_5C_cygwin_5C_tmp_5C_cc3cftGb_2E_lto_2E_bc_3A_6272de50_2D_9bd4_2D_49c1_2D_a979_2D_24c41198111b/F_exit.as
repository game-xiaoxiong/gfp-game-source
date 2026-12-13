package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.Exit;
   import sample.MEncrypt.ptr2fun;
   
   public function F_exit() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc4_:int = 0;
      var _loc7_:int = 0;
      var _loc6_:int = 0;
      var _loc9_:int = 0;
      var _loc8_:int = 0;
      var _loc10_:int = 0;
      var _loc3_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___atexit);
      if(_loc3_ != 0)
      {
         do
         {
            _loc4_ = li32(_loc3_ + 4);
            if(_loc4_ >= 1)
            {
               var _temp_3:* = _loc4_ << 4;
               _loc6_ = _loc3_ + _temp_3;
               _loc7_ = 0 - _loc4_;
               _loc4_ = 0;
               do
               {
                  var _loc5_:int = _loc4_ << 4;
                  _loc8_ = _loc6_ + _loc5_;
                  _loc9_ = li32(_loc8_ - 8);
                  if(_loc9_ != 0)
                  {
                     var _temp_6:* = _loc4_ << 2;
                     _loc10_ = li32(_loc8_);
                     _loc8_ = li32(_loc8_ - 4);
                     var _temp_7:* = _temp_6 << 2;
                     var _temp_8:* = int(_loc6_ + _temp_7);
                     si32(0,_temp_8 - 8);
                     if(_loc9_ != 1)
                     {
                        if(_loc9_ == 2)
                        {
                           _loc2_ -= 16;
                           si32(_loc10_,_loc2_);
                           sample.MEncrypt.ESP = _loc2_;
                           sample.MEncrypt.ptr2fun[_loc8_]();
                           _loc2_ += 16;
                        }
                     }
                     else
                     {
                        sample.MEncrypt.ESP = _loc2_;
                        sample.MEncrypt.ptr2fun[_loc8_]();
                     }
                  }
                  _loc4_ += -1;
               }
               while(_loc7_ != _loc4_);
            }
            _loc3_ = li32(_loc3_);
         }
         while(_loc3_ != 0);
      }
      _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___cleanup);
      if(_loc5_ != 0)
      {
         sample.MEncrypt.ESP = _loc2_;
         sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F__cleanup();
      }
      _loc5_ = li32(_loc1_);
      _loc2_ -= 16;
      si32(_loc5_,_loc2_ + 4);
      si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._delegateExitToActiveConsoleThunk,_loc2_);
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_avm2_ui_thunk();
      _loc2_ += 16;
      throw new Exit(_loc5_);
   }
}

