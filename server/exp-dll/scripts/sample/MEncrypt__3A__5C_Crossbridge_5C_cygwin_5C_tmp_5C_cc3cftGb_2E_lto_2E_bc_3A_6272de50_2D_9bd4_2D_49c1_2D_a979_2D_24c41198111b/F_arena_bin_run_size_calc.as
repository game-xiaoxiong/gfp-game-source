package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   
   public function F_arena_bin_run_size_calc() : void
   {
      var _temp_1:* = this;
      var _loc20_:int = 0;
      var _loc2_:int = 0;
      var _loc3_:int = 0;
      var _loc17_:int = 0;
      var _loc4_:int = 0;
      var _loc10_:int = 0;
      var _loc6_:int = 0;
      var _loc7_:int = 0;
      var _loc9_:int = 0;
      var _loc13_:int = 0;
      var _loc18_:int = 0;
      var _loc8_:int = 0;
      var _loc19_:int = 0;
      var _loc14_:int = 0;
      var _loc12_:int = 0;
      var _loc16_:int = 0;
      var _loc5_:int = 0;
      var _loc11_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc20_ = _loc1_;
      _loc2_ = li32(_loc20_);
      _loc3_ = li32(_loc2_ + 20);
      _loc5_ = li32(_loc20_ + 4);
      _loc7_ = _loc5_ + -16;
      _loc9_ = (uint(_loc7_)) / uint(_loc3_);
      _loc7_ = _loc9_ ^ -1;
      _loc7_ = _loc3_ * _loc7_;
      _loc11_ = _loc5_ + _loc7_;
      do
      {
         _loc7_ = _loc9_ & 0x1F;
         _loc13_ = 1;
         if(_loc7_ == 0)
         {
            _loc13_ = 0;
         }
         _loc7_ = _loc13_ & 1;
         var _loc15_:int = _loc9_ >>> 5;
         _loc13_ = _loc7_ + _loc15_;
         _loc7_ = _loc13_ << 2;
         _loc7_ = _loc7_ + 12;
         _loc11_ += _loc3_;
         _loc9_ += -1;
      }
      while(uint(_loc7_) > uint(_loc11_));
      _loc9_ += 1;
      _loc7_ = _loc3_ * 488;
      if((uint(_loc7_)) >= 6145)
      {
         _loc17_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._arena_maxclass);
         _loc19_ = _loc5_ * 61;
         _loc6_ = 16 - _loc3_;
         _loc4_ = _loc3_ << 12;
         _loc10_ = 65536 - _loc4_;
         _loc8_ = _loc5_;
         _loc14_ = _loc9_;
         _loc12_ = _loc13_;
         _loc18_ = _loc11_;
         do
         {
            _loc5_ = _loc8_;
            _loc9_ = _loc14_;
            _loc13_ = _loc12_;
            _loc11_ = _loc18_;
            _loc7_ = _loc5_ + 4080;
            _loc14_ = (uint(_loc7_)) / uint(_loc3_);
            _loc7_ %= uint(_loc3_);
            _loc18_ = _loc6_ + _loc7_;
            _loc7_ <<= 12;
            _loc16_ = _loc10_ + _loc7_;
            _loc8_ = _loc5_ + 4096;
            do
            {
               _loc7_ = _loc14_ & 0x1F;
               _loc12_ = 1;
               if(_loc7_ == 0)
               {
                  _loc12_ = 0;
               }
               _loc15_ = _loc12_ & 1;
               _loc7_ = _loc14_ >>> 5;
               _loc12_ = _loc15_ + _loc7_;
               _loc7_ = _loc12_ << 2;
               _loc7_ = _loc7_ + 12;
               _loc18_ += _loc3_;
               _loc16_ += _loc4_;
               _loc14_ += -1;
            }
            while(uint(_loc7_) > uint(_loc18_));
            if(uint(_loc8_) > uint(_loc17_))
            {
               break;
            }
            if(uint(_loc8_) > 49152)
            {
               break;
            }
            _loc14_ += 1;
            _loc19_ += 249856;
         }
         while(uint(_loc16_) > uint(_loc19_));
      }
      else
      {
         _loc7_ = _loc5_ + 4080;
         _loc18_ = (uint(_loc7_)) / uint(_loc3_);
         _loc7_ %= uint(_loc3_);
         _loc7_ = _loc7_ + 16;
         _loc8_ = _loc7_ - _loc3_;
         do
         {
            _loc7_ = _loc18_ & 0x1F;
            _loc19_ = 1;
            if(_loc7_ == 0)
            {
               _loc19_ = 0;
            }
            _loc7_ = _loc19_ & 1;
            _loc15_ = _loc18_ >>> 5;
            _loc7_ += _loc15_;
            _loc7_ = _loc7_ << 2;
            _loc7_ = _loc7_ + 12;
            _loc8_ += _loc3_;
            _loc18_ += -1;
         }
         while(uint(_loc7_) > uint(_loc8_));
      }
      si32(_loc5_,_loc2_ + 24);
      si32(_loc9_,_loc2_ + 28);
      si32(_loc13_,_loc2_ + 32);
      si32(_loc11_,_loc2_ + 36);
      sample.MEncrypt.eax = _loc5_;
      _loc1_ = _loc20_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

