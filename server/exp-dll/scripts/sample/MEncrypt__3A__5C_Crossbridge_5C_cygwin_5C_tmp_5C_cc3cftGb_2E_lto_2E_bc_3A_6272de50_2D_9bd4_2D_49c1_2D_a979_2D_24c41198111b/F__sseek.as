package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.edx;
   import sample.MEncrypt.ptr2fun;
   
   public function F__sseek() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc4_:int = 0;
      var _loc7_:int = 0;
      var _loc3_:int = 0;
      var _loc10_:int = 0;
      var _loc5_:int = 0;
      var _loc6_:int = 0;
      var _loc8_:int = 0;
      var _loc9_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
      si32(0,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
      _loc4_ = li32(_loc1_);
      _loc5_ = li32(_loc4_ + 40);
      _loc6_ = li32(_loc4_ + 28);
      _loc2_ -= 16;
      _loc7_ = li32(_loc1_ + 4);
      si32(_loc7_,_loc2_ + 12);
      si32(0,_loc2_ + 8);
      si32(0,_loc2_ + 4);
      si32(_loc6_,_loc2_);
      sample.MEncrypt.ESP = _loc2_;
      sample.MEncrypt.ptr2fun[_loc5_]();
      _loc2_ += 16;
      _loc8_ = sample.MEncrypt.eax;
      _loc9_ = sample.MEncrypt.edx;
      _loc10_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
      if(_loc10_ == 0)
      {
         si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
      }
      if(_loc9_ <= -1)
      {
         if(_loc10_ != 0)
         {
            if(_loc10_ != 29)
            {
               _loc4_ += 12;
            }
            else
            {
               _loc5_ = li16(_loc4_ + 12);
               _loc5_ = _loc5_ & 0xFEFF;
               si16(_loc5_,_loc4_ + 12);
               _loc4_ += 12;
            }
         }
         else
         {
            if(_loc7_ == 1)
            {
               _loc9_ = li16(_loc4_ + 12);
            }
            else
            {
               _loc9_ = li32(_loc4_ + 48);
               if(_loc9_ != 0)
               {
                  var _temp_10:* = int(_loc4_ + 64);
                  if(_loc9_ != _temp_10)
                  {
                     _loc2_ -= 16;
                     si32(_loc9_,_loc2_);
                     sample.MEncrypt.ESP = _loc2_;
                     sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
                     _loc2_ += 16;
                  }
                  si32(0,_loc4_ + 48);
               }
               _loc5_ = li32(_loc4_ + 16);
               si32(_loc5_,_loc4_);
               si32(0,_loc4_ + 4);
               _loc5_ = li16(_loc4_ + 12);
               _loc9_ = _loc5_ & -33;
               si16(_loc9_,_loc4_ + 12);
            }
            _loc5_ = _loc9_ | 0x40;
            si16(_loc5_,_loc4_ + 12);
            si32(22,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
            _loc4_ += 12;
         }
         _loc5_ = li16(_loc4_);
         _loc5_ = _loc5_ & 0xEFFF;
         si16(_loc5_,_loc4_);
         _loc9_ = _loc8_ = -1;
      }
      else
      {
         _loc7_ = li16(_loc4_ + 12);
         _loc5_ = _loc7_ & 0x0400;
         if(_loc5_ != 0)
         {
            _loc5_ = _loc7_ | 0x1000;
            si16(_loc5_,_loc4_ + 12);
            si32(_loc9_,_loc4_ + 84);
            si32(_loc8_,_loc4_ + 80);
         }
      }
      sample.MEncrypt.eax = _loc8_;
      sample.MEncrypt.edx = _loc9_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

