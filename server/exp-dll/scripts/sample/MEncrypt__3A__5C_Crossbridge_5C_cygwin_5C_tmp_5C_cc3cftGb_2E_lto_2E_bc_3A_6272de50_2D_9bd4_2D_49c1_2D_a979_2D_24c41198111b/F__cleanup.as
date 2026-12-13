package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.edx;
   import sample.MEncrypt.ptr2fun;
   
   public function F__cleanup() : void
   {
      var _temp_1:* = this;
      var _loc17_:int = 0;
      var _loc14_:int = 0;
      var _loc16_:int = 0;
      var _loc10_:int = 0;
      var _loc8_:int = 0;
      var _loc11_:int = 0;
      var _loc12_:int = 0;
      var _loc13_:int = 0;
      var _loc6_:int = 0;
      var _loc2_:int = 0;
      var _loc5_:int = 0;
      var _loc3_:int = 0;
      var _loc4_:int = 0;
      var _loc7_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc17_ = _loc1_;
      _loc2_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___sglue;
      do
      {
         _loc3_ = li32(_loc2_ + 4);
         if(_loc3_ >= 1)
         {
            _loc5_ = li32(_loc2_ + 8);
            do
            {
               _loc7_ = si16(li16(_loc5_ + 12));
               if(_loc7_ >= 1)
               {
                  var _loc9_:int = _loc7_ & 8;
                  if(_loc9_ != 0)
                  {
                     _loc11_ = li32(_loc5_ + 16);
                     if(_loc11_ != 0)
                     {
                        _loc12_ = li32(_loc5_);
                        si32(_loc11_,_loc5_);
                        var _temp_5:* = _loc7_ & 3;
                        _loc14_ = 0;
                        if(_temp_5 == 0)
                        {
                           _loc14_ = li32(_loc5_ + 20);
                        }
                        _loc12_ -= _loc11_;
                        si32(_loc14_,_loc5_ + 8);
                        while(_loc12_ > 0)
                        {
                           _loc9_ = _loc7_ & 0x0100;
                           if(_loc9_ != 0)
                           {
                              _loc14_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                              _loc1_ -= 16;
                              si32(2,_loc1_ + 4);
                              si32(_loc5_,_loc1_);
                              sample.MEncrypt.ESP = _loc1_;
                              sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F__sseek();
                              _loc1_ += 16;
                              _loc9_ = sample.MEncrypt.eax & sample.MEncrypt.edx;
                              if(_loc9_ == -1)
                              {
                                 _loc7_ = li16(_loc5_ + 12);
                                 _loc9_ = _loc7_ & 0x0400;
                                 if(_loc9_ != 0)
                                 {
                                    _loc9_ = _loc7_ | 0x40;
                                    si16(_loc9_,_loc5_ + 12);
                                    break;
                                 }
                              }
                              si32(_loc14_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                           }
                           _loc9_ = li32(_loc5_ + 44);
                           var _loc15_:int = li32(_loc5_ + 28);
                           _loc1_ -= 16;
                           si32(_loc12_,_loc1_ + 8);
                           si32(_loc11_,_loc1_ + 4);
                           si32(_loc15_,_loc1_);
                           sample.MEncrypt.ESP = _loc1_;
                           sample.MEncrypt.ptr2fun[_loc9_]();
                           _loc1_ += 16;
                           _loc14_ = sample.MEncrypt.eax;
                           _loc7_ = li16(_loc5_ + 12);
                           if(_loc14_ < 0)
                           {
                              _loc7_ &= 61439;
                              si16(_loc7_,_loc5_ + 12);
                              _loc9_ = _loc7_ | 0x40;
                              si16(_loc9_,_loc5_ + 12);
                              break;
                           }
                           while(true)
                           {
                              _loc9_ = _loc7_ & 0x1100;
                              if(_loc9_ == 4352)
                              {
                                 var _temp_14:* = _loc14_ ^ -1;
                                 _loc16_ = li32(_loc5_ + 80);
                                 _loc4_ = _loc6_ = 1;
                                 if(uint(_loc16_) <= uint(_temp_14))
                                 {
                                    _loc4_ = 0;
                                 }
                                 _loc10_ = li32(_loc5_ + 84);
                                 _loc8_ = _loc14_ >> 31;
                                 _loc13_ = 2147483647 - _loc8_;
                                 if(_loc10_ <= _loc13_)
                                 {
                                    _loc6_ = 0;
                                 }
                                 if(_loc10_ != _loc13_)
                                 {
                                    _loc4_ = _loc6_;
                                 }
                                 if(_loc4_ == 0)
                                 {
                                    _loc6_ = _loc16_ + _loc14_;
                                    si32(_loc6_,_loc5_ + 80);
                                    _loc4_ = _loc13_ = 1;
                                    if(uint(_loc6_) >= uint(_loc16_))
                                    {
                                       _loc4_ = 0;
                                    }
                                    if(uint(_loc6_) >= uint(_loc14_))
                                    {
                                       _loc13_ = _loc4_;
                                    }
                                    _loc9_ = _loc10_ + _loc8_;
                                    _loc9_ = _loc9_ + _loc13_;
                                    si32(_loc9_,_loc5_ + 84);
                                    break;
                                 }
                              }
                              _loc7_ &= 61439;
                              si16(_loc7_,_loc5_ + 12);
                              break;
                           }
                           if(_loc14_ <= 0)
                           {
                              _loc9_ = _loc7_ | 0x40;
                              si16(_loc9_,_loc5_ + 12);
                              break;
                           }
                           _loc11_ += _loc14_;
                           _loc12_ -= _loc14_;
                        }
                     }
                  }
               }
            }
            while(_loc5_ += 232, _loc3_ += -1, _loc3_ != 0);
         }
         _loc2_ = li32(_loc2_);
      }
      while(_loc2_ != 0);
      _loc1_ = _loc17_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

