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
   
   public function MDecrypt(param1:ByteArray, param2:int, param3:ByteArray) : void
   {
      var _loc17_:* = undefined;
      var _loc16_:int = 0;
      var _loc6_:int = 0;
      var _loc7_:int = 0;
      var _loc13_:int = 0;
      var _loc10_:int = 0;
      var _loc9_:int = 0;
      var _loc11_:int = 0;
      var _loc12_:int = 0;
      var _loc14_:int = 0;
      var _loc8_:int = 0;
      var _loc4_:int;
      _loc16_ = _loc4_ = sample.MEncrypt.ESP;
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
         _loc7_ = sample.MEncrypt.eax;
         sample.MEncrypt.ESP = _loc4_ & -16;
         CModule.writeBytes(_loc7_,_loc6_,param1);
         _loc4_ -= 16;
         _loc9_ = _loc6_ + -1;
         si32(_loc9_,_loc4_);
         sample.MEncrypt.ESP = _loc4_;
         sample.MEncrypt.F_malloc();
         _loc4_ += 16;
         _loc10_ = sample.MEncrypt.eax;
         if(_loc9_ >= 1)
         {
            _loc11_ = _loc7_ + 1;
            _loc12_ = _loc6_ + -1;
            _loc13_ = li8(_loc7_);
            _loc14_ = _loc10_;
            do
            {
               _loc5_ = _loc13_ & 0xE0;
               var _loc15_:int = _loc5_ >>> 5;
               _loc13_ = li8(_loc11_);
               _loc5_ = _loc13_ << 3;
               _loc5_ = _loc5_ | _loc15_;
               si8(_loc5_,_loc14_);
               _loc11_ += 1;
               _loc12_ += -1;
               _loc14_ += 1;
            }
            while(_loc12_ != 0);
            if(_loc9_ >= 1)
            {
               _loc11_ = _loc6_ + -1;
               _loc12_ = _loc10_;
               _loc8_ = 0;
               do
               {
                  _loc13_ = li8(_loc12_);
                  _loc14_ = 0;
                  _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str5;
                  if(_loc8_ != 25)
                  {
                     _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str5 + _loc8_;
                     _loc14_ = _loc8_ + 1;
                  }
                  _loc5_ = li8(_loc6_);
                  _loc5_ = _loc5_ ^ _loc13_;
                  si8(_loc5_,_loc12_);
                  _loc12_ += 1;
                  _loc11_ += -1;
                  _loc8_ = _loc14_;
               }
               while(_loc11_ != 0);
            }
         }
         if(_loc7_ != 0)
         {
            _loc4_ -= 16;
            si32(_loc7_,_loc4_);
            sample.MEncrypt.ESP = _loc4_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
            _loc4_ += 16;
         }
         sample.MEncrypt.ESP = _loc4_ & -16;
         CModule.readBytes(_loc10_,_loc9_,param3);
         if(_loc10_ != 0)
         {
            _loc4_ -= 16;
            si32(_loc10_,_loc4_);
            sample.MEncrypt.ESP = _loc4_;
            sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
            _loc4_ += 16;
         }
      }
      sample.MEncrypt.ESP = _loc4_ = _loc16_;
      return _loc17_;
   }
}

