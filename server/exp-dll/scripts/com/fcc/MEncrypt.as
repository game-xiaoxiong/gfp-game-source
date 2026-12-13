package com.fcc
{
   import avm2.intrinsics.memory.*;
   import flash.utils.ByteArray;
   import flash.utils.getDefinitionByName;
   import sample.MEncrypt.CModule;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.F_malloc;
   import sample.MEncrypt.eax;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc;
   import sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str5;
   
   public function MEncrypt(param1:ByteArray, param2:int, param3:ByteArray) : void
   {
      var _temp_1:* = this;
      var _loc19_:* = undefined;
      var _loc18_:int = 0;
      var _loc6_:int = 0;
      var _loc8_:int = 0;
      var _loc17_:int = 0;
      var _loc11_:int = 0;
      var _loc10_:int = 0;
      var _loc13_:int = 0;
      var _loc14_:int = 0;
      var _loc15_:int = 0;
      var _loc16_:int = 0;
      var _loc7_:int = 0;
      var _loc9_:int = 0;
      var _loc4_:int;
      _loc18_ = _loc4_ = sample.MEncrypt.ESP;
      sample.MEncrypt.ESP = _loc4_ & -16;
      var _loc5_:int = int(getDefinitionByName("com.gfp.core.net.ConnectionServerAgent").size);
      if(_loc5_ == 5846)
      {
         sample.MEncrypt.ESP = _loc4_ & -16;
         _loc6_ = param2;
         _loc4_ -= 16;
         si32(_loc6_,_loc4_);
         sample.MEncrypt.ESP = _loc4_;
         sample.MEncrypt.F_malloc();
         _loc4_ += 16;
         _loc8_ = sample.MEncrypt.eax;
         sample.MEncrypt.ESP = _loc4_ & -16;
         CModule.writeBytes(_loc8_,_loc6_,param1);
         _loc4_ -= 16;
         _loc10_ = _loc6_ + 1;
         si32(_loc10_,_loc4_);
         sample.MEncrypt.ESP = _loc4_;
         sample.MEncrypt.F_malloc();
         _loc4_ += 16;
         _loc11_ = sample.MEncrypt.eax;
         _loc13_ = _loc8_;
         _loc14_ = _loc11_;
         _loc15_ = _loc6_;
         _loc16_ = 0;
         if(_loc6_ >= 1)
         {
            do
            {
               _loc17_ = li8(_loc13_);
               _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str5;
               _loc7_ = 0;
               if(_loc16_ != 25)
               {
                  _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str5 + _loc16_;
                  _loc7_ = _loc16_ + 1;
               }
               _loc5_ = li8(_loc9_);
               _loc5_ = _loc5_ ^ _loc17_;
               si8(_loc5_,_loc14_);
               _loc13_ += 1;
               _loc14_ += 1;
               _loc15_ += -1;
               _loc16_ = _loc7_;
            }
            while(_loc15_ != 0);
         }
         _loc17_ = _loc11_ + _loc6_;
         si8(0,_loc17_);
         _loc5_ = _loc6_ + -1;
         if(_loc5_ >= 0)
         {
            _loc15_ = 0 - _loc6_;
            if(_loc15_ <= -1)
            {
               _loc15_ = -1;
            }
            _loc5_ = _loc6_ + _loc15_;
            _loc6_ = _loc5_ + 1;
            do
            {
               _loc5_ = li8(_loc17_);
               var _loc12_:int = li8(_loc17_ - 1);
               _loc12_ = _loc12_ >>> 3;
               _loc5_ = _loc12_ | _loc5_;
               si8(_loc5_,_loc17_);
               _loc5_ = li8(_loc17_ - 1);
               _loc5_ = _loc5_ << 5;
               si8(_loc5_,_loc17_ - 1);
               _loc17_ += -1;
            }
            while(_loc6_ += -1, _loc6_ != 0);
         }
         _loc5_ = li8(_loc11_);
         _loc5_ = _loc5_ | 3;
         si8(_loc5_,_loc11_);
         if(_loc8_ != 0)
         {
            _loc4_ -= 16;
            si32(_loc8_,_loc4_);
            sample.MEncrypt.ESP = _loc4_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
            _loc4_ += 16;
         }
         sample.MEncrypt.ESP = _loc4_ & -16;
         CModule.readBytes(_loc11_,_loc10_,param3);
         if(_loc11_ != 0)
         {
            _loc4_ -= 16;
            si32(_loc11_,_loc4_);
            sample.MEncrypt.ESP = _loc4_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
            _loc4_ += 16;
         }
      }
      sample.MEncrypt.ESP = _loc4_ = _loc18_;
      return _loc19_;
   }
}

