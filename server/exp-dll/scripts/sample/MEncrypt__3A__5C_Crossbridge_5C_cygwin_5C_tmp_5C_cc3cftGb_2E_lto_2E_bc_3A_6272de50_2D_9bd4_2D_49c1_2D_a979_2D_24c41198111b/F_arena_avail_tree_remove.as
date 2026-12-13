package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   
   public function F_arena_avail_tree_remove() : void
   {
      var _temp_1:* = this;
      var _loc16_:int = 0;
      var _loc2_:int = 0;
      var _loc13_:int = 0;
      var _loc3_:int = 0;
      var _loc7_:int = 0;
      var _loc4_:int = 0;
      var _loc6_:int = 0;
      var _loc15_:int = 0;
      var _loc12_:int = 0;
      var _loc5_:int = 0;
      var _loc14_:int = 0;
      var _loc8_:int = 0;
      var _loc9_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc16_ = _loc1_;
      _loc1_ -= 16;
      _loc2_ = li32(_loc16_);
      _loc3_ = li32(_loc2_);
      si32(_loc3_,_loc16_ - 16);
      _loc5_ = _loc16_ - 16;
      _loc7_ = _loc5_ | 4;
      _loc9_ = _loc2_ + 4;
      var _loc11_:int = _loc9_ & -2;
      si32(_loc11_,_loc7_);
      _loc11_ = li32(_loc3_ + 8);
      _loc12_ = _loc11_ & -4096;
      _loc13_ = li32(_loc16_ + 4);
      _loc14_ = li32(_loc13_ + 8);
      _loc15_ = _loc14_ & -4096;
      _loc4_ = _loc6_ = 1;
      if(uint(_loc15_) >= uint(_loc12_))
      {
         _loc4_ = 0;
      }
      if(uint(_loc15_) <= uint(_loc12_))
      {
         _loc6_ = 0;
      }
      _loc7_ = _loc4_ & 1;
      _loc11_ = _loc6_ & 1;
      _loc4_ = _loc11_ - _loc7_;
      if(_loc15_ == _loc12_)
      {
         var _temp_9:* = _loc14_ & 0x10;
         _loc4_ = 0;
         if(_temp_9 == 0)
         {
            _loc4_ = _loc13_;
         }
         _loc15_ = _loc12_ = 1;
         if(uint(_loc4_) >= uint(_loc3_))
         {
            _loc15_ = 0;
         }
         if(uint(_loc4_) <= uint(_loc3_))
         {
            _loc12_ = 0;
         }
         _loc7_ = _loc15_ & 1;
         _loc11_ = _loc12_ & 1;
         _loc4_ = _loc11_ - _loc7_;
      }
      loop3:
      while(true)
      {
         if(_loc4_ <= -1)
         {
            _loc15_ = li32(_loc3_);
            _loc14_ = li32(_loc15_ + 4);
            var _temp_13:* = _loc14_ & 1;
            _loc12_ = _loc9_;
            _loc5_ = _loc3_;
            if(_temp_13 == 0)
            {
               _loc11_ = li32(_loc15_);
               _loc11_ = li8(_loc11_ + 4);
               var _temp_16:* = _loc11_ & 1;
               _loc5_ = _loc3_;
               if(_temp_16 == 0)
               {
                  _loc11_ = _loc14_ | 1;
                  si32(_loc11_,_loc15_ + 4);
                  _loc14_ = li32(_loc3_ + 4);
                  _loc15_ = _loc14_ & -2;
                  _loc12_ = li32(_loc15_);
                  _loc5_ = li32(_loc12_ + 4);
                  _loc11_ = _loc5_ & 1;
                  if(_loc11_ != 0)
                  {
                     _loc11_ = _loc5_ & -2;
                     si32(_loc11_,_loc15_);
                     _loc11_ = li32(_loc12_ + 4);
                     _loc11_ = _loc11_ & 1;
                     _loc11_ = _loc11_ | _loc15_;
                     si32(_loc11_,_loc12_ + 4);
                     _loc11_ = li32(_loc3_ + 4);
                     _loc11_ = _loc11_ & 1;
                     _loc11_ = _loc11_ | _loc12_;
                     si32(_loc11_,_loc3_ + 4);
                     _loc11_ = _loc11_ & 1 | li32(_loc15_ = _loc12_ & -2);
                     si32(_loc11_,_loc3_ + 4);
                     si32(_loc3_,_loc15_);
                     _loc11_ = li32(_loc3_ + 4);
                     _loc5_ = _loc11_ & -2;
                     _loc12_ = li32(_loc5_ + 4);
                     _loc11_ = _loc12_ & 1;
                     if(_loc11_ != 0)
                     {
                        _loc11_ = _loc12_ & -2;
                        si32(_loc11_,_loc5_ + 4);
                        _loc11_ = li32(_loc3_ + 4);
                        _loc7_ = _loc11_ | 1;
                        si32(_loc7_,_loc3_ + 4);
                        _loc11_ &= -2;
                        _loc7_ = li32(_loc11_);
                        _loc7_ = _loc7_ | 1;
                        si32(_loc7_,_loc3_ + 4);
                        si32(_loc3_,_loc11_);
                        si32(_loc11_,_loc15_);
                     }
                     else
                     {
                        si32(_loc5_,_loc3_ + 4);
                     }
                  }
                  else
                  {
                     _loc11_ = _loc14_ | 1;
                     si32(_loc11_,_loc3_ + 4);
                     _loc11_ = li32(_loc15_);
                     _loc11_ = _loc11_ | 1;
                     si32(_loc11_,_loc3_ + 4);
                     si32(_loc3_,_loc15_);
                  }
                  _loc11_ = li32(_loc15_ + 4);
                  _loc11_ = _loc11_ & -2;
                  si32(_loc11_,_loc15_ + 4);
                  si32(_loc15_,_loc16_ - 16);
                  _loc5_ = _loc16_ - 16;
               }
               addr066d:
               _loc12_ = _loc9_;
               if(_loc4_ == 0)
               {
                  break;
               }
            }
         }
         else
         {
            while(true)
            {
               if(_loc4_ != 0)
               {
                  _loc15_ = _loc3_;
                  if(_loc4_ == 1)
                  {
                     _loc14_ = _loc3_ + 4;
                     _loc12_ = _loc9_;
                  }
                  else
                  {
                     §§goto(addr066d);
                  }
               }
               else
               {
                  _loc14_ = _loc3_ + 4;
                  _loc11_ = li32(_loc3_ + 4);
                  var _temp_48:* = _loc11_ & -2;
                  _loc12_ = _loc16_ - 16;
                  if(_temp_48 == _loc9_)
                  {
                     _loc12_ = li32(_loc3_);
                     _loc5_ = _loc9_;
                     if(_loc12_ != _loc9_)
                     {
                        _loc11_ = li32(_loc12_ + 4);
                        _loc11_ = _loc11_ & -2;
                        si32(_loc11_,_loc3_);
                        _loc11_ = li32(_loc12_ + 4);
                        _loc11_ = _loc11_ & 1;
                        _loc11_ = _loc11_ | _loc3_;
                        si32(_loc11_,_loc12_ + 4);
                        var _temp_56:* = _loc3_ & -2;
                        _loc11_ = (_loc7_ = (_loc7_ = li32(_loc3_ + 4)) & 1) | _temp_56;
                        si32(_loc11_,_loc12_ + 4);
                        _loc11_ = li32(_loc3_ + 4);
                        _loc11_ = _loc11_ | 1;
                        si32(_loc11_,_loc3_ + 4);
                        _loc11_ = li32(_loc12_ + 4);
                        _loc11_ = _loc11_ & 1;
                        _loc11_ = _loc11_ | _loc9_;
                        si32(_loc11_,_loc12_ + 4);
                        _loc5_ = _loc12_;
                     }
                     si32(_loc5_,_loc16_ - 16);
                     _loc5_ = _loc16_ - 16;
                     _loc12_ = _loc9_;
                     _loc15_ = _loc3_;
                     if(_loc4_ != 1)
                     {
                        §§goto(addr066d);
                     }
                  }
               }
               _loc4_ = li32(_loc14_);
               _loc15_ = _loc4_ & -2;
               _loc11_ = li32(_loc15_);
               _loc11_ = li8(_loc11_ + 4);
               _loc11_ = _loc11_ & 1;
               _loc5_ = _loc3_;
               if(_loc11_ == 0)
               {
                  _loc5_ = li32(_loc3_);
                  _loc15_ = li32(_loc5_ + 4);
                  _loc11_ = _loc15_ & 1;
                  if(_loc11_ != 0)
                  {
                     _loc6_ = _loc15_ & -2;
                     _loc15_ = li32(_loc6_);
                     _loc11_ = li8(_loc15_ + 4);
                     _loc11_ = _loc11_ & 1;
                     if(_loc11_ != 0)
                     {
                        var _temp_76:* = _loc4_ & 1;
                        _loc11_ = (_loc7_ = (_loc7_ = li32(_loc6_ + 4)) & -2) | _temp_76;
                        si32(_loc11_,_loc6_ + 4);
                        _loc11_ = li32(_loc15_ + 4);
                        _loc11_ = _loc11_ & -2;
                        si32(_loc11_,_loc15_ + 4);
                        _loc7_ = li32(_loc5_ + 4);
                        var _temp_83:* = _loc7_ & 1;
                        _loc11_ = (_loc7_ = li32(_loc15_ = _loc7_ & -2)) | _temp_83;
                        si32(_loc11_,_loc5_ + 4);
                        si32(_loc5_,_loc15_);
                        si32(_loc15_,_loc3_);
                        _loc11_ = li32(_loc15_ + 4);
                        _loc11_ = _loc11_ & -2;
                        si32(_loc11_,_loc3_);
                        _loc11_ = li32(_loc15_ + 4);
                        _loc11_ = _loc11_ & 1;
                        _loc11_ = _loc11_ | _loc3_;
                        si32(_loc11_,_loc15_ + 4);
                        _loc11_ = li32(_loc14_);
                        var _temp_93:* = _loc11_ & 1;
                        var _loc10_:int;
                        _loc7_ = (_loc10_ = li32(_loc11_ &= -2)) | _temp_93;
                        si32(_loc7_,_loc14_);
                        si32(_loc3_,_loc11_);
                        _loc7_ = li32(_loc15_ + 4);
                        _loc7_ = _loc7_ & 1;
                        _loc11_ = _loc7_ | _loc11_;
                        si32(_loc11_,_loc15_ + 4);
                     }
                     else
                     {
                        var _temp_98:* = _loc4_ & 1;
                        _loc11_ = _loc6_ | _temp_98;
                        si32(_loc11_,_loc5_ + 4);
                        _loc11_ = li32(_loc6_ + 4);
                        _loc11_ = _loc11_ | 1;
                        si32(_loc11_,_loc6_ + 4);
                        _loc15_ = li32(_loc3_);
                        _loc11_ = li32(_loc15_ + 4);
                        _loc11_ = _loc11_ & -2;
                        si32(_loc11_,_loc3_);
                        _loc11_ = li32(_loc15_ + 4);
                        _loc11_ = _loc11_ & 1;
                        _loc11_ = _loc11_ | _loc3_;
                        si32(_loc11_,_loc15_ + 4);
                        _loc11_ = li32(_loc14_);
                        var _temp_111:* = _loc11_ & 1;
                        _loc7_ = (_loc10_ = li32(_loc11_ &= -2)) | _temp_111;
                        si32(_loc7_,_loc14_);
                        si32(_loc3_,_loc11_);
                        _loc7_ = li32(_loc15_ + 4);
                        _loc7_ = _loc7_ & 1;
                        _loc11_ = _loc7_ | _loc11_;
                        si32(_loc11_,_loc15_ + 4);
                     }
                     _loc11_ = li32(_loc14_);
                     _loc11_ = _loc11_ | 1;
                     si32(_loc11_,_loc14_);
                  }
                  else
                  {
                     _loc11_ = _loc4_ | 1;
                     si32(_loc11_,_loc14_);
                     _loc15_ = li32(_loc5_);
                     _loc4_ = li32(_loc15_ + 4);
                     _loc11_ = _loc4_ & 1;
                     if(_loc11_ != 0)
                     {
                        _loc11_ = _loc4_ & -2;
                        si32(_loc11_,_loc15_ + 4);
                        _loc15_ = li32(_loc3_);
                        _loc11_ = li32(_loc15_ + 4);
                        _loc11_ = _loc11_ & -2;
                        si32(_loc11_,_loc3_);
                        _loc11_ = li32(_loc15_ + 4);
                        _loc11_ = _loc11_ & 1;
                        _loc11_ = _loc11_ | _loc3_;
                        si32(_loc11_,_loc15_ + 4);
                        _loc11_ = li32(_loc14_);
                        var _temp_132:* = _loc11_ & 1;
                        _loc7_ = (_loc10_ = li32(_loc11_ &= -2)) | _temp_132;
                        si32(_loc7_,_loc14_);
                        si32(_loc3_,_loc11_);
                        _loc7_ = li32(_loc15_ + 4);
                        _loc7_ = _loc7_ & 1;
                        _loc11_ = _loc7_ | _loc11_;
                        si32(_loc11_,_loc15_ + 4);
                     }
                     else
                     {
                        _loc11_ = li32(_loc5_ + 4);
                        _loc11_ = _loc11_ | 1;
                        si32(_loc11_,_loc5_ + 4);
                        _loc7_ = li32(_loc14_);
                        var _temp_142:* = _loc7_ & 1;
                        _loc11_ = (_loc7_ = li32(_loc15_ = _loc7_ & -2)) | _temp_142;
                        si32(_loc11_,_loc14_);
                        si32(_loc3_,_loc15_);
                     }
                  }
                  si32(_loc15_,_loc16_ - 16);
                  _loc5_ = _loc16_ - 16;
               }
               break;
            }
         }
         while(true)
         {
            loop1:
            while(true)
            {
               _loc3_ = _loc5_;
               _loc5_ = _loc15_;
               while(true)
               {
                  _loc11_ = li32(_loc5_ + 8);
                  _loc4_ = _loc11_ & -4096;
                  _loc6_ = li32(_loc13_ + 8);
                  _loc15_ = _loc6_ & -4096;
                  _loc14_ = _loc8_ = 1;
                  if(uint(_loc15_) >= uint(_loc4_))
                  {
                     _loc14_ = 0;
                  }
                  if(uint(_loc15_) <= uint(_loc4_))
                  {
                     _loc8_ = 0;
                  }
                  _loc11_ = _loc14_ & 1;
                  _loc7_ = _loc8_ & 1;
                  _loc14_ = _loc7_ - _loc11_;
                  if(_loc15_ == _loc4_)
                  {
                     var _temp_147:* = _loc6_ & 0x10;
                     _loc14_ = _loc13_;
                     if(_temp_147 != 0)
                     {
                        _loc14_ = 0;
                     }
                     _loc4_ = _loc15_ = 1;
                     if(uint(_loc14_) >= uint(_loc5_))
                     {
                        _loc4_ = 0;
                     }
                     if(uint(_loc14_) <= uint(_loc5_))
                     {
                        _loc15_ = 0;
                     }
                     _loc11_ = _loc4_ & 1;
                     _loc7_ = _loc15_ & 1;
                     _loc14_ = _loc7_ - _loc11_;
                  }
                  if(_loc14_ > -1)
                  {
                     break loop1;
                  }
                  _loc15_ = li32(_loc5_);
                  if(_loc9_ == _loc15_)
                  {
                     break;
                  }
                  _loc4_ = li32(_loc15_ + 4);
                  _loc11_ = _loc4_ & 1;
                  if(_loc11_ == 0)
                  {
                     _loc11_ = li32(_loc15_);
                     _loc11_ = li8(_loc11_ + 4);
                     _loc11_ = _loc11_ & 1;
                     if(_loc11_ == 0)
                     {
                        _loc11_ = _loc4_ | 1;
                        si32(_loc11_,_loc15_ + 4);
                        _loc6_ = li32(_loc5_ + 4);
                        _loc15_ = _loc6_ & -2;
                        _loc4_ = li32(_loc15_);
                        _loc14_ = li32(_loc4_ + 4);
                        _loc11_ = _loc14_ & 1;
                        if(_loc11_ != 0)
                        {
                           _loc11_ = _loc14_ & -2;
                           si32(_loc11_,_loc15_);
                           _loc11_ = li32(_loc4_ + 4);
                           _loc11_ = _loc11_ & 1;
                           _loc11_ = _loc11_ | _loc15_;
                           si32(_loc11_,_loc4_ + 4);
                           _loc11_ = li32(_loc5_ + 4);
                           _loc11_ = _loc11_ & 1;
                           _loc11_ = _loc11_ | _loc4_;
                           si32(_loc11_,_loc5_ + 4);
                           _loc11_ = _loc11_ & 1 | li32(_loc15_ = _loc4_ & -2);
                           si32(_loc11_,_loc5_ + 4);
                           si32(_loc5_,_loc15_);
                           _loc11_ = li32(_loc5_ + 4);
                           _loc4_ = _loc11_ & -2;
                           _loc14_ = li32(_loc4_ + 4);
                           _loc11_ = _loc14_ & 1;
                           if(_loc11_ != 0)
                           {
                              _loc11_ = _loc14_ & -2;
                              si32(_loc11_,_loc4_ + 4);
                              _loc11_ = li32(_loc5_ + 4);
                              _loc7_ = _loc11_ | 1;
                              si32(_loc7_,_loc5_ + 4);
                              _loc11_ &= -2;
                              _loc7_ = li32(_loc11_);
                              _loc7_ = _loc7_ | 1;
                              si32(_loc7_,_loc5_ + 4);
                              si32(_loc5_,_loc11_);
                              si32(_loc11_,_loc15_);
                           }
                           else
                           {
                              si32(_loc4_,_loc5_ + 4);
                           }
                        }
                        else
                        {
                           _loc11_ = _loc6_ | 1;
                           si32(_loc11_,_loc5_ + 4);
                           _loc11_ = li32(_loc15_);
                           _loc11_ = _loc11_ | 1;
                           si32(_loc11_,_loc5_ + 4);
                           si32(_loc5_,_loc15_);
                        }
                        _loc11_ = li32(_loc3_);
                        if(_loc11_ == _loc5_)
                        {
                           si32(_loc15_,_loc3_);
                           _loc5_ = _loc15_;
                        }
                        else
                        {
                           _loc11_ = li32(_loc3_ + 4);
                           _loc11_ = _loc11_ & 1;
                           _loc11_ = _loc11_ | _loc15_;
                           si32(_loc11_,_loc3_ + 4);
                           _loc5_ = _loc15_;
                        }
                        continue;
                     }
                  }
                  continue loop1;
               }
               _loc11_ = li32(_loc12_);
               if(_loc11_ == _loc13_)
               {
                  si32(_loc5_,_loc12_);
               }
               else
               {
                  _loc11_ = li32(_loc12_ + 4);
                  _loc11_ = _loc11_ & 1;
                  _loc11_ = _loc11_ | _loc5_;
                  si32(_loc11_,_loc12_ + 4);
               }
               _loc11_ = li32(_loc13_);
               si32(_loc11_,_loc5_);
               _loc11_ = li32(_loc13_ + 4);
               _loc11_ = _loc11_ & -2;
               _loc7_ = li32(_loc5_ + 4);
               _loc7_ = _loc7_ & 1;
               _loc7_ = _loc7_ | _loc11_;
               si32(_loc7_,_loc5_ + 4);
               _loc7_ = li32(_loc13_ + 4);
               _loc7_ = _loc7_ & 1;
               _loc11_ = _loc7_ | _loc11_;
               si32(_loc11_,_loc5_ + 4);
               _loc11_ = li32(_loc3_);
               if(_loc11_ == _loc5_)
               {
                  si32(_loc9_,_loc3_);
                  break loop3;
               }
               _loc11_ = li32(_loc3_ + 4);
               _loc11_ = _loc11_ & 1;
               _loc11_ = _loc11_ | _loc9_;
               si32(_loc11_,_loc3_ + 4);
               break loop3;
            }
            _loc4_ = li32(_loc5_ + 4);
            _loc15_ = _loc4_ & -2;
            if(_loc14_ == 0)
            {
               _loc12_ = _loc3_;
               if(_loc15_ == _loc9_)
               {
                  _loc13_ = li32(_loc5_);
                  if(_loc13_ != _loc9_)
                  {
                     _loc11_ = li32(_loc13_ + 4);
                     _loc11_ = _loc11_ & -2;
                     si32(_loc11_,_loc5_);
                     _loc11_ = li32(_loc13_ + 4);
                     _loc11_ = _loc11_ & 1;
                     _loc11_ = _loc11_ | _loc5_;
                     si32(_loc11_,_loc13_ + 4);
                     var _temp_211:* = _loc5_ & -2;
                     _loc11_ = (_loc7_ = (_loc7_ = li32(_loc5_ + 4)) & 1) | _temp_211;
                     si32(_loc11_,_loc13_ + 4);
                     _loc11_ = li32(_loc5_ + 4);
                     _loc11_ = _loc11_ | 1;
                     si32(_loc11_,_loc5_ + 4);
                     _loc11_ = li32(_loc13_ + 4);
                     _loc11_ = _loc11_ & 1;
                     _loc11_ = _loc11_ | _loc9_;
                     si32(_loc11_,_loc13_ + 4);
                     _loc9_ = _loc13_;
                  }
                  _loc11_ = li32(_loc3_);
                  if(_loc11_ == _loc5_)
                  {
                     si32(_loc9_,_loc3_);
                     break loop3;
                  }
                  _loc11_ = li32(_loc3_ + 4);
                  _loc11_ = _loc11_ & 1;
                  _loc11_ = _loc11_ | _loc9_;
                  si32(_loc11_,_loc3_ + 4);
                  break loop3;
               }
            }
            _loc11_ = li32(_loc15_);
            _loc11_ = li8(_loc11_ + 4);
            _loc11_ = _loc11_ & 1;
            if(_loc11_ == 0)
            {
               _loc14_ = li32(_loc5_);
               _loc15_ = li32(_loc14_ + 4);
               _loc11_ = _loc15_ & 1;
               if(_loc11_ != 0)
               {
                  _loc15_ &= -2;
                  _loc6_ = li32(_loc15_);
                  _loc11_ = li8(_loc6_ + 4);
                  _loc11_ = _loc11_ & 1;
                  if(_loc11_ != 0)
                  {
                     var _temp_234:* = _loc4_ & 1;
                     _loc11_ = (_loc7_ = (_loc7_ = li32(_loc15_ + 4)) & -2) | _temp_234;
                     si32(_loc11_,_loc15_ + 4);
                     _loc11_ = li32(_loc6_ + 4);
                     _loc11_ = _loc11_ & -2;
                     si32(_loc11_,_loc6_ + 4);
                     _loc7_ = li32(_loc14_ + 4);
                     var _temp_241:* = _loc7_ & 1;
                     _loc11_ = (_loc7_ = li32(_loc15_ = _loc7_ & -2)) | _temp_241;
                     si32(_loc11_,_loc14_ + 4);
                     si32(_loc14_,_loc15_);
                     si32(_loc15_,_loc5_);
                     _loc11_ = li32(_loc15_ + 4);
                     _loc11_ = _loc11_ & -2;
                     si32(_loc11_,_loc5_);
                     _loc11_ = li32(_loc15_ + 4);
                     _loc11_ = _loc11_ & 1;
                     _loc11_ = _loc11_ | _loc5_;
                     si32(_loc11_,_loc15_ + 4);
                     _loc11_ = li32(_loc5_ + 4);
                     var _temp_251:* = _loc11_ & 1;
                     _loc7_ = (_loc10_ = li32(_loc11_ &= -2)) | _temp_251;
                     si32(_loc7_,_loc5_ + 4);
                     si32(_loc5_,_loc11_);
                     _loc7_ = li32(_loc15_ + 4);
                     _loc7_ = _loc7_ & 1;
                     _loc11_ = _loc7_ | _loc11_;
                     si32(_loc11_,_loc15_ + 4);
                  }
                  else
                  {
                     var _temp_256:* = _loc4_ & 1;
                     _loc11_ = _loc15_ | _temp_256;
                     si32(_loc11_,_loc14_ + 4);
                     _loc11_ = li32(_loc15_ + 4);
                     _loc11_ = _loc11_ | 1;
                     si32(_loc11_,_loc15_ + 4);
                     _loc15_ = li32(_loc5_);
                     _loc11_ = li32(_loc15_ + 4);
                     _loc11_ = _loc11_ & -2;
                     si32(_loc11_,_loc5_);
                     _loc11_ = li32(_loc15_ + 4);
                     _loc11_ = _loc11_ & 1;
                     _loc11_ = _loc11_ | _loc5_;
                     si32(_loc11_,_loc15_ + 4);
                     _loc11_ = li32(_loc5_ + 4);
                     var _temp_269:* = _loc11_ & 1;
                     _loc7_ = (_loc10_ = li32(_loc11_ &= -2)) | _temp_269;
                     si32(_loc7_,_loc5_ + 4);
                     si32(_loc5_,_loc11_);
                     _loc7_ = li32(_loc15_ + 4);
                     _loc7_ = _loc7_ & 1;
                     _loc11_ = _loc7_ | _loc11_;
                     si32(_loc11_,_loc15_ + 4);
                  }
                  _loc11_ = li32(_loc5_ + 4);
                  _loc11_ = _loc11_ | 1;
                  si32(_loc11_,_loc5_ + 4);
               }
               else
               {
                  _loc11_ = _loc15_ | 1;
                  si32(_loc11_,_loc14_ + 4);
                  _loc4_ = li32(_loc14_);
                  _loc15_ = li32(_loc4_ + 4);
                  _loc11_ = _loc15_ & 1;
                  if(_loc11_ != 0)
                  {
                     _loc11_ = _loc15_ & -2;
                     si32(_loc11_,_loc4_ + 4);
                     _loc15_ = li32(_loc5_);
                     _loc11_ = li32(_loc15_ + 4);
                     _loc11_ = _loc11_ & -2;
                     si32(_loc11_,_loc5_);
                     _loc11_ = li32(_loc15_ + 4);
                     _loc11_ = _loc11_ & 1;
                     _loc11_ = _loc11_ | _loc5_;
                     si32(_loc11_,_loc15_ + 4);
                     _loc11_ = li32(_loc5_ + 4);
                     var _temp_290:* = _loc11_ & 1;
                     _loc7_ = (_loc10_ = li32(_loc11_ &= -2)) | _temp_290;
                     si32(_loc7_,_loc5_ + 4);
                     si32(_loc5_,_loc11_);
                     _loc7_ = li32(_loc15_ + 4);
                     _loc7_ = _loc7_ & 1;
                     _loc11_ = _loc7_ | _loc11_;
                     si32(_loc11_,_loc15_ + 4);
                  }
                  else
                  {
                     _loc7_ = li32(_loc5_ + 4);
                     var _temp_298:* = _loc7_ & 1;
                     _loc11_ = (_loc7_ = li32(_loc15_ = _loc7_ & -2)) | _temp_298;
                     si32(_loc11_,_loc5_ + 4);
                     si32(_loc5_,_loc15_);
                  }
               }
               _loc11_ = li32(_loc3_);
               if(_loc11_ == _loc5_)
               {
                  si32(_loc15_,_loc3_);
                  _loc5_ = _loc3_;
               }
               else
               {
                  _loc11_ = li32(_loc3_ + 4);
                  _loc11_ = _loc11_ & 1;
                  _loc11_ = _loc11_ | _loc15_;
                  si32(_loc11_,_loc3_ + 4);
                  _loc5_ = _loc3_;
               }
            }
         }
         break;
      }
      _loc11_ = li32(_loc16_ - 16);
      si32(_loc11_,_loc2_);
      _loc1_ = _loc16_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

