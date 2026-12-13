package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   
   public function F_extent_tree_szad_remove() : void
   {
      var _temp_1:* = this;
      var _loc14_:int = 0;
      var _loc10_:int = 0;
      var _loc2_:int = 0;
      var _loc11_:int = 0;
      var _loc3_:int = 0;
      var _loc5_:int = 0;
      var _loc13_:int = 0;
      var _loc12_:int = 0;
      var _loc9_:int = 0;
      var _loc7_:int = 0;
      var _loc4_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc14_ = _loc1_;
      _loc1_ -= 24;
      _loc2_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad);
      si32(_loc2_,_loc14_ - 24);
      _loc3_ = _loc14_ - 24;
      _loc5_ = _loc3_ | 4;
      _loc7_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4;
      var _loc8_:int = _loc7_ & -2;
      si32(_loc8_,_loc5_);
      _loc9_ = li32(_loc2_ + 20);
      _loc10_ = li32(_loc14_);
      _loc11_ = li32(_loc10_ + 20);
      _loc13_ = _loc12_ = 1;
      if(uint(_loc11_) >= uint(_loc9_))
      {
         _loc13_ = 0;
      }
      if(uint(_loc11_) <= uint(_loc9_))
      {
         _loc12_ = 0;
      }
      _loc8_ = _loc13_ & 1;
      _loc5_ = _loc12_ & 1;
      _loc13_ = _loc5_ - _loc8_;
      if(_loc11_ == _loc9_)
      {
         _loc12_ = li32(_loc2_ + 16);
         _loc11_ = li32(_loc10_ + 16);
         _loc9_ = _loc13_ = 1;
         if(uint(_loc11_) >= uint(_loc12_))
         {
            _loc9_ = 0;
         }
         if(uint(_loc11_) <= uint(_loc12_))
         {
            _loc13_ = 0;
         }
         _loc8_ = _loc9_ & 1;
         _loc5_ = _loc13_ & 1;
         _loc13_ = _loc5_ - _loc8_;
      }
      loop3:
      while(true)
      {
         if(_loc13_ <= -1)
         {
            _loc7_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4;
            _loc9_ = li32(_loc2_);
            _loc11_ = li32(_loc9_ + 4);
            var _temp_9:* = _loc11_ & 1;
            _loc3_ = _loc2_;
            if(_temp_9 == 0)
            {
               _loc8_ = li32(_loc9_);
               _loc8_ = li8(_loc8_ + 4);
               var _temp_12:* = _loc8_ & 1;
               _loc3_ = _loc2_;
               if(_temp_12 == 0)
               {
                  _loc8_ = _loc11_ | 1;
                  si32(_loc8_,_loc9_ + 4);
                  _loc7_ = li32(_loc2_ + 4);
                  _loc9_ = _loc7_ & -2;
                  _loc3_ = li32(_loc9_);
                  _loc11_ = li32(_loc3_ + 4);
                  _loc8_ = _loc11_ & 1;
                  if(_loc8_ != 0)
                  {
                     _loc8_ = _loc11_ & -2;
                     si32(_loc8_,_loc9_);
                     _loc8_ = li32(_loc3_ + 4);
                     _loc8_ = _loc8_ & 1;
                     _loc8_ = _loc8_ | _loc9_;
                     si32(_loc8_,_loc3_ + 4);
                     _loc8_ = li32(_loc2_ + 4);
                     _loc8_ = _loc8_ & 1;
                     _loc8_ = _loc8_ | _loc3_;
                     si32(_loc8_,_loc2_ + 4);
                     _loc8_ = _loc8_ & 1 | li32(_loc9_ = _loc3_ & -2);
                     si32(_loc8_,_loc2_ + 4);
                     si32(_loc2_,_loc9_);
                     _loc8_ = li32(_loc2_ + 4);
                     _loc3_ = _loc8_ & -2;
                     _loc7_ = li32(_loc3_ + 4);
                     _loc8_ = _loc7_ & 1;
                     if(_loc8_ != 0)
                     {
                        _loc8_ = _loc7_ & -2;
                        si32(_loc8_,_loc3_ + 4);
                        _loc8_ = li32(_loc2_ + 4);
                        _loc5_ = _loc8_ | 1;
                        si32(_loc5_,_loc2_ + 4);
                        _loc8_ &= -2;
                        _loc5_ = li32(_loc8_);
                        _loc5_ = _loc5_ | 1;
                        si32(_loc5_,_loc2_ + 4);
                        si32(_loc2_,_loc8_);
                        si32(_loc8_,_loc9_);
                     }
                     else
                     {
                        si32(_loc3_,_loc2_ + 4);
                     }
                  }
                  else
                  {
                     _loc8_ = _loc7_ | 1;
                     si32(_loc8_,_loc2_ + 4);
                     _loc8_ = li32(_loc9_);
                     _loc8_ = _loc8_ | 1;
                     si32(_loc8_,_loc2_ + 4);
                     si32(_loc2_,_loc9_);
                  }
                  _loc8_ = li32(_loc9_ + 4);
                  _loc8_ = _loc8_ & -2;
                  si32(_loc8_,_loc9_ + 4);
                  si32(_loc9_,_loc14_ - 24);
                  _loc3_ = _loc14_ - 24;
               }
               addr063f:
               _loc7_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4;
               if(_loc13_ == 0)
               {
                  break;
               }
            }
         }
         else
         {
            while(true)
            {
               if(_loc13_ != 0)
               {
                  _loc9_ = _loc2_;
                  if(_loc13_ == 1)
                  {
                     _loc11_ = _loc2_ + 4;
                  }
                  else
                  {
                     §§goto(addr063f);
                  }
               }
               else
               {
                  _loc11_ = _loc2_ + 4;
                  _loc9_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4;
                  _loc8_ = li32(_loc2_ + 4);
                  var _temp_42:* = _loc8_ & -2;
                  _loc7_ = _loc14_ - 24;
                  if(_temp_42 == _loc9_)
                  {
                     _loc3_ = li32(_loc2_);
                     _loc7_ = _loc9_;
                     if(_loc3_ != _loc9_)
                     {
                        _loc8_ = li32(_loc3_ + 4);
                        _loc8_ = _loc8_ & -2;
                        si32(_loc8_,_loc2_);
                        _loc8_ = li32(_loc3_ + 4);
                        _loc8_ = _loc8_ & 1;
                        _loc8_ = _loc8_ | _loc2_;
                        si32(_loc8_,_loc3_ + 4);
                        var _temp_50:* = _loc2_ & -2;
                        _loc8_ = (_loc5_ = (_loc5_ = li32(_loc2_ + 4)) & 1) | _temp_50;
                        si32(_loc8_,_loc3_ + 4);
                        _loc8_ = li32(_loc2_ + 4);
                        _loc8_ = _loc8_ | 1;
                        si32(_loc8_,_loc2_ + 4);
                        var _temp_56:* = int(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4);
                        _loc8_ = (_loc5_ = (_loc5_ = li32(_loc3_ + 4)) & 1) | _temp_56;
                        si32(_loc8_,_loc3_ + 4);
                        _loc7_ = _loc3_;
                     }
                     si32(_loc7_,_loc14_ - 24);
                     _loc3_ = _loc14_ - 24;
                     _loc7_ = _loc9_;
                     _loc9_ = _loc2_;
                     if(_loc13_ != 1)
                     {
                        §§goto(addr063f);
                     }
                  }
               }
               _loc13_ = li32(_loc11_);
               _loc9_ = _loc13_ & -2;
               _loc8_ = li32(_loc9_);
               _loc8_ = li8(_loc8_ + 4);
               _loc8_ = _loc8_ & 1;
               _loc3_ = _loc2_;
               if(_loc8_ == 0)
               {
                  _loc3_ = li32(_loc2_);
                  _loc9_ = li32(_loc3_ + 4);
                  _loc8_ = _loc9_ & 1;
                  if(_loc8_ != 0)
                  {
                     _loc12_ = _loc9_ & -2;
                     _loc9_ = li32(_loc12_);
                     _loc8_ = li8(_loc9_ + 4);
                     _loc8_ = _loc8_ & 1;
                     if(_loc8_ != 0)
                     {
                        var _temp_70:* = _loc13_ & 1;
                        _loc8_ = (_loc5_ = (_loc5_ = li32(_loc12_ + 4)) & -2) | _temp_70;
                        si32(_loc8_,_loc12_ + 4);
                        _loc8_ = li32(_loc9_ + 4);
                        _loc8_ = _loc8_ & -2;
                        si32(_loc8_,_loc9_ + 4);
                        _loc5_ = li32(_loc3_ + 4);
                        var _temp_77:* = _loc5_ & 1;
                        _loc8_ = (_loc5_ = li32(_loc9_ = _loc5_ & -2)) | _temp_77;
                        si32(_loc8_,_loc3_ + 4);
                        si32(_loc3_,_loc9_);
                        si32(_loc9_,_loc2_);
                        _loc8_ = li32(_loc9_ + 4);
                        _loc8_ = _loc8_ & -2;
                        si32(_loc8_,_loc2_);
                        _loc8_ = li32(_loc9_ + 4);
                        _loc8_ = _loc8_ & 1;
                        _loc8_ = _loc8_ | _loc2_;
                        si32(_loc8_,_loc9_ + 4);
                        _loc8_ = li32(_loc11_);
                        var _temp_87:* = _loc8_ & 1;
                        var _loc6_:int;
                        _loc5_ = (_loc6_ = li32(_loc8_ &= -2)) | _temp_87;
                        si32(_loc5_,_loc11_);
                        si32(_loc2_,_loc8_);
                        _loc5_ = li32(_loc9_ + 4);
                        _loc5_ = _loc5_ & 1;
                        _loc8_ = _loc5_ | _loc8_;
                        si32(_loc8_,_loc9_ + 4);
                     }
                     else
                     {
                        var _temp_92:* = _loc13_ & 1;
                        _loc8_ = _loc12_ | _temp_92;
                        si32(_loc8_,_loc3_ + 4);
                        _loc8_ = li32(_loc12_ + 4);
                        _loc8_ = _loc8_ | 1;
                        si32(_loc8_,_loc12_ + 4);
                        _loc9_ = li32(_loc2_);
                        _loc8_ = li32(_loc9_ + 4);
                        _loc8_ = _loc8_ & -2;
                        si32(_loc8_,_loc2_);
                        _loc8_ = li32(_loc9_ + 4);
                        _loc8_ = _loc8_ & 1;
                        _loc8_ = _loc8_ | _loc2_;
                        si32(_loc8_,_loc9_ + 4);
                        _loc8_ = li32(_loc11_);
                        var _temp_105:* = _loc8_ & 1;
                        _loc5_ = (_loc6_ = li32(_loc8_ &= -2)) | _temp_105;
                        si32(_loc5_,_loc11_);
                        si32(_loc2_,_loc8_);
                        _loc5_ = li32(_loc9_ + 4);
                        _loc5_ = _loc5_ & 1;
                        _loc8_ = _loc5_ | _loc8_;
                        si32(_loc8_,_loc9_ + 4);
                     }
                     _loc8_ = li32(_loc11_);
                     _loc8_ = _loc8_ | 1;
                     si32(_loc8_,_loc11_);
                  }
                  else
                  {
                     _loc8_ = _loc13_ | 1;
                     si32(_loc8_,_loc11_);
                     _loc13_ = li32(_loc3_);
                     _loc9_ = li32(_loc13_ + 4);
                     _loc8_ = _loc9_ & 1;
                     if(_loc8_ != 0)
                     {
                        _loc8_ = _loc9_ & -2;
                        si32(_loc8_,_loc13_ + 4);
                        _loc9_ = li32(_loc2_);
                        _loc8_ = li32(_loc9_ + 4);
                        _loc8_ = _loc8_ & -2;
                        si32(_loc8_,_loc2_);
                        _loc8_ = li32(_loc9_ + 4);
                        _loc8_ = _loc8_ & 1;
                        _loc8_ = _loc8_ | _loc2_;
                        si32(_loc8_,_loc9_ + 4);
                        _loc8_ = li32(_loc11_);
                        var _temp_126:* = _loc8_ & 1;
                        _loc5_ = (_loc6_ = li32(_loc8_ &= -2)) | _temp_126;
                        si32(_loc5_,_loc11_);
                        si32(_loc2_,_loc8_);
                        _loc5_ = li32(_loc9_ + 4);
                        _loc5_ = _loc5_ & 1;
                        _loc8_ = _loc5_ | _loc8_;
                        si32(_loc8_,_loc9_ + 4);
                     }
                     else
                     {
                        _loc8_ = li32(_loc3_ + 4);
                        _loc8_ = _loc8_ | 1;
                        si32(_loc8_,_loc3_ + 4);
                        _loc5_ = li32(_loc11_);
                        var _temp_136:* = _loc5_ & 1;
                        _loc8_ = (_loc5_ = li32(_loc9_ = _loc5_ & -2)) | _temp_136;
                        si32(_loc8_,_loc11_);
                        si32(_loc2_,_loc9_);
                     }
                  }
                  si32(_loc9_,_loc14_ - 24);
                  _loc3_ = _loc14_ - 24;
               }
               break;
            }
         }
         _loc13_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4;
         while(true)
         {
            loop1:
            while(true)
            {
               _loc2_ = _loc3_;
               _loc3_ = _loc9_;
               while(true)
               {
                  _loc9_ = li32(_loc3_ + 20);
                  _loc11_ = li32(_loc10_ + 20);
                  _loc12_ = _loc4_ = 1;
                  if(uint(_loc11_) >= uint(_loc9_))
                  {
                     _loc12_ = 0;
                  }
                  if(uint(_loc11_) <= uint(_loc9_))
                  {
                     _loc4_ = 0;
                  }
                  _loc5_ = _loc12_ & 1;
                  _loc8_ = _loc4_ & 1;
                  _loc12_ = _loc8_ - _loc5_;
                  if(_loc11_ == _loc9_)
                  {
                     _loc11_ = li32(_loc3_ + 16);
                     _loc12_ = li32(_loc10_ + 16);
                     _loc9_ = _loc4_ = 1;
                     if(uint(_loc12_) >= uint(_loc11_))
                     {
                        _loc9_ = 0;
                     }
                     if(uint(_loc12_) <= uint(_loc11_))
                     {
                        _loc4_ = 0;
                     }
                     _loc8_ = _loc9_ & 1;
                     _loc5_ = _loc4_ & 1;
                     _loc12_ = _loc5_ - _loc8_;
                  }
                  if(_loc12_ > -1)
                  {
                     break loop1;
                  }
                  _loc9_ = li32(_loc3_);
                  if(_loc9_ == _loc13_)
                  {
                     break;
                  }
                  _loc11_ = li32(_loc9_ + 4);
                  _loc8_ = _loc11_ & 1;
                  if(_loc8_ == 0)
                  {
                     _loc8_ = li32(_loc9_);
                     _loc8_ = li8(_loc8_ + 4);
                     _loc8_ = _loc8_ & 1;
                     if(_loc8_ == 0)
                     {
                        _loc8_ = _loc11_ | 1;
                        si32(_loc8_,_loc9_ + 4);
                        _loc4_ = li32(_loc3_ + 4);
                        _loc9_ = _loc4_ & -2;
                        _loc12_ = li32(_loc9_);
                        _loc11_ = li32(_loc12_ + 4);
                        _loc8_ = _loc11_ & 1;
                        if(_loc8_ != 0)
                        {
                           _loc8_ = _loc11_ & -2;
                           si32(_loc8_,_loc9_);
                           _loc8_ = li32(_loc12_ + 4);
                           _loc8_ = _loc8_ & 1;
                           _loc8_ = _loc8_ | _loc9_;
                           si32(_loc8_,_loc12_ + 4);
                           _loc8_ = li32(_loc3_ + 4);
                           _loc8_ = _loc8_ & 1;
                           _loc8_ = _loc8_ | _loc12_;
                           si32(_loc8_,_loc3_ + 4);
                           _loc8_ = _loc8_ & 1 | li32(_loc9_ = _loc12_ & -2);
                           si32(_loc8_,_loc3_ + 4);
                           si32(_loc3_,_loc9_);
                           _loc8_ = li32(_loc3_ + 4);
                           _loc11_ = _loc8_ & -2;
                           _loc12_ = li32(_loc11_ + 4);
                           _loc8_ = _loc12_ & 1;
                           if(_loc8_ != 0)
                           {
                              _loc8_ = _loc12_ & -2;
                              si32(_loc8_,_loc11_ + 4);
                              _loc5_ = li32(_loc3_ + 4);
                              _loc8_ = _loc5_ | 1;
                              si32(_loc8_,_loc3_ + 4);
                              _loc8_ = _loc5_ & -2;
                              _loc5_ = li32(_loc8_);
                              _loc5_ = _loc5_ | 1;
                              si32(_loc5_,_loc3_ + 4);
                              si32(_loc3_,_loc8_);
                              si32(_loc8_,_loc9_);
                           }
                           else
                           {
                              si32(_loc11_,_loc3_ + 4);
                           }
                        }
                        else
                        {
                           _loc8_ = _loc4_ | 1;
                           si32(_loc8_,_loc3_ + 4);
                           _loc8_ = li32(_loc9_);
                           _loc8_ = _loc8_ | 1;
                           si32(_loc8_,_loc3_ + 4);
                           si32(_loc3_,_loc9_);
                        }
                        _loc8_ = li32(_loc2_);
                        if(_loc8_ == _loc3_)
                        {
                           si32(_loc9_,_loc2_);
                           _loc3_ = _loc9_;
                        }
                        else
                        {
                           _loc8_ = li32(_loc2_ + 4);
                           _loc8_ = _loc8_ & 1;
                           _loc8_ = _loc8_ | _loc9_;
                           si32(_loc8_,_loc2_ + 4);
                           _loc3_ = _loc9_;
                        }
                        continue;
                     }
                  }
                  continue loop1;
               }
               _loc8_ = li32(_loc7_);
               if(_loc8_ == _loc10_)
               {
                  si32(_loc3_,_loc7_);
               }
               else
               {
                  _loc8_ = li32(_loc7_ + 4);
                  _loc8_ = _loc8_ & 1;
                  _loc8_ = _loc8_ | _loc3_;
                  si32(_loc8_,_loc7_ + 4);
               }
               _loc8_ = li32(_loc10_);
               si32(_loc8_,_loc3_);
               _loc8_ = li32(_loc10_ + 4);
               _loc8_ = _loc8_ & -2;
               _loc5_ = li32(_loc3_ + 4);
               _loc5_ = _loc5_ & 1;
               _loc5_ = _loc5_ | _loc8_;
               si32(_loc5_,_loc3_ + 4);
               _loc5_ = li32(_loc10_ + 4);
               _loc5_ = _loc5_ & 1;
               _loc8_ = _loc5_ | _loc8_;
               si32(_loc8_,_loc3_ + 4);
               _loc8_ = li32(_loc2_);
               if(_loc8_ == _loc3_)
               {
                  _loc8_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4;
                  si32(_loc8_,_loc2_);
                  break loop3;
               }
               var _temp_194:* = int(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4);
               _loc8_ = (_loc5_ = (_loc5_ = li32(_loc2_ + 4)) & 1) | _temp_194;
               si32(_loc8_,_loc2_ + 4);
               break loop3;
            }
            _loc11_ = li32(_loc3_ + 4);
            _loc9_ = _loc11_ & -2;
            if(_loc12_ == 0)
            {
               _loc7_ = _loc2_;
               if(_loc9_ == _loc13_)
               {
                  _loc10_ = li32(_loc3_);
                  if(_loc10_ != _loc13_)
                  {
                     _loc8_ = li32(_loc10_ + 4);
                     _loc8_ = _loc8_ & -2;
                     si32(_loc8_,_loc3_);
                     _loc8_ = li32(_loc10_ + 4);
                     _loc8_ = _loc8_ & 1;
                     _loc8_ = _loc8_ | _loc3_;
                     si32(_loc8_,_loc10_ + 4);
                     var _temp_205:* = _loc3_ & -2;
                     _loc8_ = (_loc5_ = (_loc5_ = li32(_loc3_ + 4)) & 1) | _temp_205;
                     si32(_loc8_,_loc10_ + 4);
                     _loc8_ = li32(_loc3_ + 4);
                     _loc8_ = _loc8_ | 1;
                     si32(_loc8_,_loc3_ + 4);
                     var _temp_211:* = int(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4);
                     _loc8_ = (_loc5_ = (_loc5_ = li32(_loc10_ + 4)) & 1) | _temp_211;
                     si32(_loc8_,_loc10_ + 4);
                     _loc13_ = _loc10_;
                  }
                  _loc8_ = li32(_loc2_);
                  if(_loc8_ == _loc3_)
                  {
                     si32(_loc13_,_loc2_);
                     break loop3;
                  }
                  _loc8_ = li32(_loc2_ + 4);
                  _loc8_ = _loc8_ & 1;
                  _loc8_ = _loc8_ | _loc13_;
                  si32(_loc8_,_loc2_ + 4);
                  break loop3;
               }
            }
            _loc8_ = li32(_loc9_);
            _loc8_ = li8(_loc8_ + 4);
            _loc8_ = _loc8_ & 1;
            if(_loc8_ == 0)
            {
               _loc12_ = li32(_loc3_);
               _loc9_ = li32(_loc12_ + 4);
               _loc8_ = _loc9_ & 1;
               if(_loc8_ != 0)
               {
                  _loc4_ = _loc9_ & -2;
                  _loc9_ = li32(_loc4_);
                  _loc8_ = li8(_loc9_ + 4);
                  _loc8_ = _loc8_ & 1;
                  if(_loc8_ != 0)
                  {
                     var _temp_229:* = _loc11_ & 1;
                     _loc8_ = (_loc5_ = (_loc5_ = li32(_loc4_ + 4)) & -2) | _temp_229;
                     si32(_loc8_,_loc4_ + 4);
                     _loc8_ = li32(_loc9_ + 4);
                     _loc8_ = _loc8_ & -2;
                     si32(_loc8_,_loc9_ + 4);
                     _loc5_ = li32(_loc12_ + 4);
                     var _temp_236:* = _loc5_ & 1;
                     _loc8_ = (_loc5_ = li32(_loc9_ = _loc5_ & -2)) | _temp_236;
                     si32(_loc8_,_loc12_ + 4);
                     si32(_loc12_,_loc9_);
                     si32(_loc9_,_loc3_);
                     _loc8_ = li32(_loc9_ + 4);
                     _loc8_ = _loc8_ & -2;
                     si32(_loc8_,_loc3_);
                     _loc8_ = li32(_loc9_ + 4);
                     _loc8_ = _loc8_ & 1;
                     _loc8_ = _loc8_ | _loc3_;
                     si32(_loc8_,_loc9_ + 4);
                     _loc8_ = li32(_loc3_ + 4);
                     var _temp_246:* = _loc8_ & 1;
                     _loc5_ = (_loc6_ = li32(_loc8_ &= -2)) | _temp_246;
                     si32(_loc5_,_loc3_ + 4);
                     si32(_loc3_,_loc8_);
                     _loc5_ = li32(_loc9_ + 4);
                     _loc5_ = _loc5_ & 1;
                     _loc8_ = _loc5_ | _loc8_;
                     si32(_loc8_,_loc9_ + 4);
                  }
                  else
                  {
                     var _temp_251:* = _loc11_ & 1;
                     _loc8_ = _loc4_ | _temp_251;
                     si32(_loc8_,_loc12_ + 4);
                     _loc8_ = li32(_loc4_ + 4);
                     _loc8_ = _loc8_ | 1;
                     si32(_loc8_,_loc4_ + 4);
                     _loc9_ = li32(_loc3_);
                     _loc8_ = li32(_loc9_ + 4);
                     _loc8_ = _loc8_ & -2;
                     si32(_loc8_,_loc3_);
                     _loc8_ = li32(_loc9_ + 4);
                     _loc8_ = _loc8_ & 1;
                     _loc8_ = _loc8_ | _loc3_;
                     si32(_loc8_,_loc9_ + 4);
                     _loc8_ = li32(_loc3_ + 4);
                     var _temp_264:* = _loc8_ & 1;
                     _loc5_ = (_loc6_ = li32(_loc8_ &= -2)) | _temp_264;
                     si32(_loc5_,_loc3_ + 4);
                     si32(_loc3_,_loc8_);
                     _loc5_ = li32(_loc9_ + 4);
                     _loc5_ = _loc5_ & 1;
                     _loc8_ = _loc5_ | _loc8_;
                     si32(_loc8_,_loc9_ + 4);
                  }
                  _loc8_ = li32(_loc3_ + 4);
                  _loc8_ = _loc8_ | 1;
                  si32(_loc8_,_loc3_ + 4);
               }
               else
               {
                  _loc8_ = _loc9_ | 1;
                  si32(_loc8_,_loc12_ + 4);
                  _loc11_ = li32(_loc12_);
                  _loc9_ = li32(_loc11_ + 4);
                  _loc8_ = _loc9_ & 1;
                  if(_loc8_ != 0)
                  {
                     _loc8_ = _loc9_ & -2;
                     si32(_loc8_,_loc11_ + 4);
                     _loc9_ = li32(_loc3_);
                     _loc8_ = li32(_loc9_ + 4);
                     _loc8_ = _loc8_ & -2;
                     si32(_loc8_,_loc3_);
                     _loc8_ = li32(_loc9_ + 4);
                     _loc8_ = _loc8_ & 1;
                     _loc8_ = _loc8_ | _loc3_;
                     si32(_loc8_,_loc9_ + 4);
                     _loc8_ = li32(_loc3_ + 4);
                     var _temp_285:* = _loc8_ & 1;
                     _loc5_ = (_loc6_ = li32(_loc8_ &= -2)) | _temp_285;
                     si32(_loc5_,_loc3_ + 4);
                     si32(_loc3_,_loc8_);
                     _loc5_ = li32(_loc9_ + 4);
                     _loc5_ = _loc5_ & 1;
                     _loc8_ = _loc5_ | _loc8_;
                     si32(_loc8_,_loc9_ + 4);
                  }
                  else
                  {
                     _loc5_ = li32(_loc3_ + 4);
                     var _temp_293:* = _loc5_ & 1;
                     _loc8_ = (_loc5_ = li32(_loc9_ = _loc5_ & -2)) | _temp_293;
                     si32(_loc8_,_loc3_ + 4);
                     si32(_loc3_,_loc9_);
                  }
               }
               _loc8_ = li32(_loc2_);
               if(_loc8_ == _loc3_)
               {
                  si32(_loc9_,_loc2_);
                  _loc3_ = _loc2_;
               }
               else
               {
                  _loc8_ = li32(_loc2_ + 4);
                  _loc8_ = _loc8_ & 1;
                  _loc8_ = _loc8_ | _loc9_;
                  si32(_loc8_,_loc2_ + 4);
                  _loc3_ = _loc2_;
               }
            }
         }
         break;
      }
      _loc8_ = li32(_loc14_ - 24);
      si32(_loc8_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad);
      _loc1_ = _loc14_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

