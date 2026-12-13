package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   
   public function F_extent_tree_ad_remove() : void
   {
      var _temp_1:* = this;
      var _loc16_:int = 0;
      var _loc2_:int = 0;
      var _loc11_:int = 0;
      var _loc3_:int = 0;
      var _loc9_:int = 0;
      var _loc6_:int = 0;
      var _loc14_:int = 0;
      var _loc13_:int = 0;
      var _loc10_:int = 0;
      var _loc4_:int = 0;
      var _loc12_:int = 0;
      var _loc5_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc16_ = _loc1_;
      _loc1_ -= 24;
      _loc2_ = li32(_loc16_);
      _loc3_ = li32(_loc2_);
      si32(_loc3_,_loc16_ - 16);
      _loc5_ = _loc2_ + 4;
      var _loc7_:int = _loc5_ & -2;
      si32(_loc7_,_loc16_ - 12);
      _loc9_ = li32(_loc3_ + 16);
      _loc11_ = li32(_loc16_ + 4);
      _loc12_ = li32(_loc11_ + 16);
      _loc14_ = _loc13_ = 1;
      if(uint(_loc12_) >= uint(_loc9_))
      {
         _loc14_ = 0;
      }
      if(uint(_loc12_) <= uint(_loc9_))
      {
         _loc13_ = 0;
      }
      _loc7_ = _loc14_ & 1;
      loop3:
      while(true)
      {
         var _loc15_:int = _loc13_ & 1;
         _loc6_ = _loc15_ - _loc7_;
         if(_loc6_ <= -1)
         {
            _loc4_ = li32(_loc3_ + 8);
            _loc10_ = li32(_loc4_ + 12);
            var _temp_9:* = _loc10_ & 1;
            _loc14_ = _loc5_;
            _loc13_ = _loc3_;
            if(_temp_9 == 0)
            {
               _loc7_ = li32(_loc4_ + 8);
               _loc7_ = li8(_loc7_ + 12);
               var _temp_12:* = _loc7_ & 1;
               _loc13_ = _loc3_;
               if(_temp_12 == 0)
               {
                  _loc7_ = _loc10_ | 1;
                  si32(_loc7_,_loc4_ + 12);
                  _loc14_ = li32(_loc3_ + 12);
                  _loc4_ = _loc14_ & -2;
                  _loc13_ = li32(_loc4_ + 8);
                  _loc10_ = li32(_loc13_ + 12);
                  _loc7_ = _loc10_ & 1;
                  if(_loc7_ != 0)
                  {
                     _loc7_ = _loc10_ & -2;
                     si32(_loc7_,_loc4_ + 8);
                     _loc7_ = li32(_loc13_ + 12);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc4_;
                     si32(_loc7_,_loc13_ + 12);
                     _loc7_ = li32(_loc3_ + 12);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc13_;
                     si32(_loc7_,_loc3_ + 12);
                     _loc7_ = _loc7_ & 1 | li32((_loc4_ = _loc13_ & -2) + 8);
                     si32(_loc7_,_loc3_ + 12);
                     si32(_loc3_,_loc4_ + 8);
                     _loc7_ = li32(_loc3_ + 12);
                     _loc14_ = _loc7_ & -2;
                     _loc13_ = li32(_loc14_ + 12);
                     _loc7_ = _loc13_ & 1;
                     if(_loc7_ != 0)
                     {
                        _loc7_ = _loc13_ & -2;
                        si32(_loc7_,_loc14_ + 12);
                        _loc15_ = li32(_loc3_ + 12);
                        _loc7_ = _loc15_ | 1;
                        si32(_loc7_,_loc3_ + 12);
                        _loc7_ = _loc15_ & -2;
                        _loc15_ = li32(_loc7_ + 8);
                        _loc15_ = _loc15_ | 1;
                        si32(_loc15_,_loc3_ + 12);
                        si32(_loc3_,_loc7_ + 8);
                        si32(_loc7_,_loc4_ + 8);
                     }
                     else
                     {
                        si32(_loc14_,_loc3_ + 12);
                     }
                  }
                  else
                  {
                     _loc7_ = _loc14_ | 1;
                     si32(_loc7_,_loc3_ + 12);
                     _loc7_ = li32(_loc4_ + 8);
                     _loc7_ = _loc7_ | 1;
                     si32(_loc7_,_loc3_ + 12);
                     si32(_loc3_,_loc4_ + 8);
                  }
                  _loc7_ = li32(_loc4_ + 12);
                  _loc7_ = _loc7_ & -2;
                  si32(_loc7_,_loc4_ + 12);
                  si32(_loc4_,_loc16_ - 16);
                  _loc13_ = _loc16_ - 24;
               }
               addr065d:
               _loc14_ = _loc5_;
               if(_loc12_ == _loc9_)
               {
                  break;
               }
            }
         }
         else
         {
            while(true)
            {
               if(_loc6_ != 0)
               {
                  _loc13_ = _loc16_ - 24;
                  _loc4_ = _loc3_;
                  if(_loc6_ == 1)
                  {
                     _loc10_ = _loc3_ + 12;
                     _loc14_ = _loc5_;
                  }
                  else
                  {
                     §§goto(addr065d);
                  }
               }
               else
               {
                  _loc10_ = _loc3_ + 12;
                  _loc7_ = li32(_loc3_ + 12);
                  var _temp_44:* = _loc7_ & -2;
                  _loc14_ = _loc16_ - 24;
                  if(_temp_44 == _loc5_)
                  {
                     _loc14_ = li32(_loc3_ + 8);
                     _loc13_ = _loc5_;
                     if(_loc14_ != _loc5_)
                     {
                        _loc7_ = li32(_loc14_ + 12);
                        _loc7_ = _loc7_ & -2;
                        si32(_loc7_,_loc3_ + 8);
                        _loc7_ = li32(_loc14_ + 12);
                        _loc7_ = _loc7_ & 1;
                        _loc7_ = _loc7_ | _loc3_;
                        si32(_loc7_,_loc14_ + 12);
                        var _temp_52:* = _loc3_ & -2;
                        _loc7_ = (_loc15_ = (_loc15_ = li32(_loc3_ + 12)) & 1) | _temp_52;
                        si32(_loc7_,_loc14_ + 12);
                        _loc7_ = li32(_loc3_ + 12);
                        _loc7_ = _loc7_ | 1;
                        si32(_loc7_,_loc3_ + 12);
                        _loc7_ = li32(_loc14_ + 12);
                        _loc7_ = _loc7_ & 1;
                        _loc7_ = _loc7_ | _loc5_;
                        si32(_loc7_,_loc14_ + 12);
                        _loc13_ = _loc14_;
                     }
                     si32(_loc13_,_loc16_ - 16);
                     _loc13_ = _loc16_ - 24;
                     _loc14_ = _loc5_;
                     _loc4_ = _loc3_;
                     if(_loc6_ != 1)
                     {
                        §§goto(addr065d);
                     }
                  }
               }
               _loc12_ = li32(_loc10_);
               _loc4_ = _loc12_ & -2;
               _loc7_ = li32(_loc4_ + 8);
               _loc7_ = li8(_loc7_ + 12);
               _loc7_ = _loc7_ & 1;
               _loc13_ = _loc3_;
               if(_loc7_ == 0)
               {
                  _loc13_ = li32(_loc3_ + 8);
                  _loc4_ = li32(_loc13_ + 12);
                  _loc7_ = _loc4_ & 1;
                  if(_loc7_ != 0)
                  {
                     _loc4_ &= -2;
                     _loc9_ = li32(_loc4_ + 8);
                     _loc7_ = li8(_loc9_ + 12);
                     _loc7_ = _loc7_ & 1;
                     if(_loc7_ != 0)
                     {
                        var _temp_72:* = _loc12_ & 1;
                        _loc7_ = (_loc15_ = (_loc15_ = li32(_loc4_ + 12)) & -2) | _temp_72;
                        si32(_loc7_,_loc4_ + 12);
                        _loc7_ = li32(_loc9_ + 12);
                        _loc7_ = _loc7_ & -2;
                        si32(_loc7_,_loc9_ + 12);
                        _loc15_ = li32(_loc13_ + 12);
                        var _temp_79:* = _loc15_ & 1;
                        _loc7_ = (_loc15_ = li32((_loc4_ = _loc15_ & -2) + 8)) | _temp_79;
                        si32(_loc7_,_loc13_ + 12);
                        si32(_loc13_,_loc4_ + 8);
                        si32(_loc4_,_loc3_ + 8);
                        _loc7_ = li32(_loc4_ + 12);
                        _loc7_ = _loc7_ & -2;
                        si32(_loc7_,_loc3_ + 8);
                        _loc7_ = li32(_loc4_ + 12);
                        _loc7_ = _loc7_ & 1;
                        _loc7_ = _loc7_ | _loc3_;
                        si32(_loc7_,_loc4_ + 12);
                        _loc7_ = li32(_loc10_);
                        var _temp_89:* = _loc7_ & 1;
                        var _loc8_:int;
                        _loc15_ = (_loc8_ = li32((_loc7_ &= -2) + 8)) | _temp_89;
                        si32(_loc15_,_loc10_);
                        si32(_loc3_,_loc7_ + 8);
                        _loc15_ = li32(_loc4_ + 12);
                        _loc15_ = _loc15_ & 1;
                        _loc7_ = _loc15_ | _loc7_;
                        si32(_loc7_,_loc4_ + 12);
                     }
                     else
                     {
                        var _temp_94:* = _loc12_ & 1;
                        _loc7_ = _loc4_ | _temp_94;
                        si32(_loc7_,_loc13_ + 12);
                        _loc7_ = li32(_loc4_ + 12);
                        _loc7_ = _loc7_ | 1;
                        si32(_loc7_,_loc4_ + 12);
                        _loc4_ = li32(_loc3_ + 8);
                        _loc7_ = li32(_loc4_ + 12);
                        _loc7_ = _loc7_ & -2;
                        si32(_loc7_,_loc3_ + 8);
                        _loc7_ = li32(_loc4_ + 12);
                        _loc7_ = _loc7_ & 1;
                        _loc7_ = _loc7_ | _loc3_;
                        si32(_loc7_,_loc4_ + 12);
                        _loc7_ = li32(_loc10_);
                        var _temp_107:* = _loc7_ & 1;
                        _loc15_ = (_loc8_ = li32((_loc7_ &= -2) + 8)) | _temp_107;
                        si32(_loc15_,_loc10_);
                        si32(_loc3_,_loc7_ + 8);
                        _loc15_ = li32(_loc4_ + 12);
                        _loc15_ = _loc15_ & 1;
                        _loc7_ = _loc15_ | _loc7_;
                        si32(_loc7_,_loc4_ + 12);
                     }
                     _loc7_ = li32(_loc10_);
                     _loc7_ = _loc7_ | 1;
                     si32(_loc7_,_loc10_);
                  }
                  else
                  {
                     _loc7_ = _loc12_ | 1;
                     si32(_loc7_,_loc10_);
                     _loc4_ = li32(_loc13_ + 8);
                     _loc12_ = li32(_loc4_ + 12);
                     _loc7_ = _loc12_ & 1;
                     if(_loc7_ != 0)
                     {
                        _loc7_ = _loc12_ & -2;
                        si32(_loc7_,_loc4_ + 12);
                        _loc4_ = li32(_loc3_ + 8);
                        _loc7_ = li32(_loc4_ + 12);
                        _loc7_ = _loc7_ & -2;
                        si32(_loc7_,_loc3_ + 8);
                        _loc7_ = li32(_loc4_ + 12);
                        _loc7_ = _loc7_ & 1;
                        _loc7_ = _loc7_ | _loc3_;
                        si32(_loc7_,_loc4_ + 12);
                        _loc7_ = li32(_loc10_);
                        var _temp_128:* = _loc7_ & 1;
                        _loc15_ = (_loc8_ = li32((_loc7_ &= -2) + 8)) | _temp_128;
                        si32(_loc15_,_loc10_);
                        si32(_loc3_,_loc7_ + 8);
                        _loc15_ = li32(_loc4_ + 12);
                        _loc15_ = _loc15_ & 1;
                        _loc7_ = _loc15_ | _loc7_;
                        si32(_loc7_,_loc4_ + 12);
                     }
                     else
                     {
                        _loc7_ = li32(_loc13_ + 12);
                        _loc7_ = _loc7_ | 1;
                        si32(_loc7_,_loc13_ + 12);
                        _loc15_ = li32(_loc10_);
                        var _temp_138:* = _loc15_ & 1;
                        _loc7_ = (_loc15_ = li32((_loc4_ = _loc15_ & -2) + 8)) | _temp_138;
                        si32(_loc7_,_loc10_);
                        si32(_loc3_,_loc4_ + 8);
                     }
                  }
                  si32(_loc4_,_loc16_ - 16);
                  _loc13_ = _loc16_ - 24;
               }
               break;
            }
         }
         while(true)
         {
            loop1:
            while(true)
            {
               _loc3_ = _loc13_;
               _loc13_ = _loc4_;
               while(true)
               {
                  _loc10_ = li32(_loc13_ + 16);
                  _loc9_ = li32(_loc11_ + 16);
                  _loc12_ = _loc4_ = 1;
                  if(uint(_loc9_) >= uint(_loc10_))
                  {
                     _loc12_ = 0;
                  }
                  if(uint(_loc9_) <= uint(_loc10_))
                  {
                     _loc4_ = 0;
                  }
                  _loc7_ = _loc12_ & 1;
                  _loc15_ = _loc4_ & 1;
                  _loc7_ = _loc15_ - _loc7_;
                  if(_loc7_ > -1)
                  {
                     break loop1;
                  }
                  _loc4_ = li32(_loc13_ + 8);
                  if(_loc5_ == _loc4_)
                  {
                     break;
                  }
                  _loc12_ = li32(_loc4_ + 12);
                  _loc7_ = _loc12_ & 1;
                  if(_loc7_ == 0)
                  {
                     _loc7_ = li32(_loc4_ + 8);
                     _loc7_ = li8(_loc7_ + 12);
                     _loc7_ = _loc7_ & 1;
                     if(_loc7_ == 0)
                     {
                        _loc7_ = _loc12_ | 1;
                        si32(_loc7_,_loc4_ + 12);
                        _loc12_ = li32(_loc13_ + 12);
                        _loc4_ = _loc12_ & -2;
                        _loc9_ = li32(_loc4_ + 8);
                        _loc10_ = li32(_loc9_ + 12);
                        _loc7_ = _loc10_ & 1;
                        if(_loc7_ != 0)
                        {
                           _loc7_ = _loc10_ & -2;
                           si32(_loc7_,_loc4_ + 8);
                           _loc7_ = li32(_loc9_ + 12);
                           _loc7_ = _loc7_ & 1;
                           _loc7_ = _loc7_ | _loc4_;
                           si32(_loc7_,_loc9_ + 12);
                           _loc7_ = li32(_loc13_ + 12);
                           _loc7_ = _loc7_ & 1;
                           _loc7_ = _loc7_ | _loc9_;
                           si32(_loc7_,_loc13_ + 12);
                           _loc7_ = _loc7_ & 1 | li32((_loc4_ = _loc9_ & -2) + 8);
                           si32(_loc7_,_loc13_ + 12);
                           si32(_loc13_,_loc4_ + 8);
                           _loc7_ = li32(_loc13_ + 12);
                           _loc12_ = _loc7_ & -2;
                           _loc9_ = li32(_loc12_ + 12);
                           _loc7_ = _loc9_ & 1;
                           if(_loc7_ != 0)
                           {
                              _loc7_ = _loc9_ & -2;
                              si32(_loc7_,_loc12_ + 12);
                              _loc7_ = li32(_loc13_ + 12);
                              _loc15_ = _loc7_ | 1;
                              si32(_loc15_,_loc13_ + 12);
                              _loc7_ &= -2;
                              _loc15_ = li32(_loc7_ + 8);
                              _loc15_ = _loc15_ | 1;
                              si32(_loc15_,_loc13_ + 12);
                              si32(_loc13_,_loc7_ + 8);
                              si32(_loc7_,_loc4_ + 8);
                           }
                           else
                           {
                              si32(_loc12_,_loc13_ + 12);
                           }
                        }
                        else
                        {
                           _loc7_ = _loc12_ | 1;
                           si32(_loc7_,_loc13_ + 12);
                           _loc7_ = li32(_loc4_ + 8);
                           _loc7_ = _loc7_ | 1;
                           si32(_loc7_,_loc13_ + 12);
                           si32(_loc13_,_loc4_ + 8);
                        }
                        _loc7_ = li32(_loc3_ + 8);
                        if(_loc7_ == _loc13_)
                        {
                           si32(_loc4_,_loc3_ + 8);
                           _loc13_ = _loc4_;
                        }
                        else
                        {
                           _loc7_ = li32(_loc3_ + 12);
                           _loc7_ = _loc7_ & 1;
                           _loc7_ = _loc7_ | _loc4_;
                           si32(_loc7_,_loc3_ + 12);
                           _loc13_ = _loc4_;
                        }
                        continue;
                     }
                  }
                  continue loop1;
               }
               _loc7_ = li32(_loc14_ + 8);
               if(_loc7_ == _loc11_)
               {
                  si32(_loc13_,_loc14_ + 8);
               }
               else
               {
                  _loc7_ = li32(_loc14_ + 12);
                  _loc7_ = _loc7_ & 1;
                  _loc7_ = _loc7_ | _loc13_;
                  si32(_loc7_,_loc14_ + 12);
               }
               _loc7_ = li32(_loc11_ + 8);
               si32(_loc7_,_loc13_ + 8);
               _loc7_ = li32(_loc11_ + 12);
               _loc7_ = _loc7_ & -2;
               _loc15_ = li32(_loc13_ + 12);
               _loc15_ = _loc15_ & 1;
               _loc15_ = _loc15_ | _loc7_;
               si32(_loc15_,_loc13_ + 12);
               _loc15_ = li32(_loc11_ + 12);
               _loc15_ = _loc15_ & 1;
               _loc7_ = _loc15_ | _loc7_;
               si32(_loc7_,_loc13_ + 12);
               _loc7_ = li32(_loc3_ + 8);
               if(_loc7_ == _loc13_)
               {
                  si32(_loc5_,_loc3_ + 8);
                  break loop3;
               }
               _loc7_ = li32(_loc3_ + 12);
               _loc7_ = _loc7_ & 1;
               _loc7_ = _loc7_ | _loc5_;
               si32(_loc7_,_loc3_ + 12);
               break loop3;
            }
            _loc12_ = li32(_loc13_ + 12);
            _loc4_ = _loc12_ & -2;
            if(_loc9_ == _loc10_)
            {
               _loc14_ = _loc3_;
               if(_loc4_ == _loc5_)
               {
                  _loc11_ = li32(_loc13_ + 8);
                  if(_loc11_ != _loc5_)
                  {
                     _loc7_ = li32(_loc11_ + 12);
                     _loc7_ = _loc7_ & -2;
                     si32(_loc7_,_loc13_ + 8);
                     _loc7_ = li32(_loc11_ + 12);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc13_;
                     si32(_loc7_,_loc11_ + 12);
                     var _temp_204:* = _loc13_ & -2;
                     _loc7_ = (_loc15_ = (_loc15_ = li32(_loc13_ + 12)) & 1) | _temp_204;
                     si32(_loc7_,_loc11_ + 12);
                     _loc7_ = li32(_loc13_ + 12);
                     _loc7_ = _loc7_ | 1;
                     si32(_loc7_,_loc13_ + 12);
                     _loc7_ = li32(_loc11_ + 12);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc5_;
                     si32(_loc7_,_loc11_ + 12);
                     _loc5_ = _loc11_;
                  }
                  _loc7_ = li32(_loc3_ + 8);
                  if(_loc7_ == _loc13_)
                  {
                     si32(_loc5_,_loc3_ + 8);
                     break loop3;
                  }
                  _loc7_ = li32(_loc3_ + 12);
                  _loc7_ = _loc7_ & 1;
                  _loc7_ = _loc7_ | _loc5_;
                  si32(_loc7_,_loc3_ + 12);
                  break loop3;
               }
            }
            _loc7_ = li32(_loc4_ + 8);
            _loc7_ = li8(_loc7_ + 12);
            _loc7_ = _loc7_ & 1;
            if(_loc7_ == 0)
            {
               _loc9_ = li32(_loc13_ + 8);
               _loc4_ = li32(_loc9_ + 12);
               _loc7_ = _loc4_ & 1;
               if(_loc7_ != 0)
               {
                  _loc10_ = _loc4_ & -2;
                  _loc4_ = li32(_loc10_ + 8);
                  _loc7_ = li8(_loc4_ + 12);
                  _loc7_ = _loc7_ & 1;
                  if(_loc7_ != 0)
                  {
                     var _temp_227:* = _loc12_ & 1;
                     _loc7_ = (_loc15_ = (_loc15_ = li32(_loc10_ + 12)) & -2) | _temp_227;
                     si32(_loc7_,_loc10_ + 12);
                     _loc7_ = li32(_loc4_ + 12);
                     _loc7_ = _loc7_ & -2;
                     si32(_loc7_,_loc4_ + 12);
                     _loc15_ = li32(_loc9_ + 12);
                     var _temp_234:* = _loc15_ & 1;
                     _loc7_ = (_loc15_ = li32((_loc4_ = _loc15_ & -2) + 8)) | _temp_234;
                     si32(_loc7_,_loc9_ + 12);
                     si32(_loc9_,_loc4_ + 8);
                     si32(_loc4_,_loc13_ + 8);
                     _loc7_ = li32(_loc4_ + 12);
                     _loc7_ = _loc7_ & -2;
                     si32(_loc7_,_loc13_ + 8);
                     _loc7_ = li32(_loc4_ + 12);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc13_;
                     si32(_loc7_,_loc4_ + 12);
                     _loc7_ = li32(_loc13_ + 12);
                     var _temp_244:* = _loc7_ & 1;
                     _loc15_ = (_loc8_ = li32((_loc7_ &= -2) + 8)) | _temp_244;
                     si32(_loc15_,_loc13_ + 12);
                     si32(_loc13_,_loc7_ + 8);
                     _loc15_ = li32(_loc4_ + 12);
                     _loc15_ = _loc15_ & 1;
                     _loc7_ = _loc15_ | _loc7_;
                     si32(_loc7_,_loc4_ + 12);
                  }
                  else
                  {
                     var _temp_249:* = _loc12_ & 1;
                     _loc7_ = _loc10_ | _temp_249;
                     si32(_loc7_,_loc9_ + 12);
                     _loc7_ = li32(_loc10_ + 12);
                     _loc7_ = _loc7_ | 1;
                     si32(_loc7_,_loc10_ + 12);
                     _loc4_ = li32(_loc13_ + 8);
                     _loc7_ = li32(_loc4_ + 12);
                     _loc7_ = _loc7_ & -2;
                     si32(_loc7_,_loc13_ + 8);
                     _loc7_ = li32(_loc4_ + 12);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc13_;
                     si32(_loc7_,_loc4_ + 12);
                     _loc7_ = li32(_loc13_ + 12);
                     var _temp_262:* = _loc7_ & 1;
                     _loc15_ = (_loc8_ = li32((_loc7_ &= -2) + 8)) | _temp_262;
                     si32(_loc15_,_loc13_ + 12);
                     si32(_loc13_,_loc7_ + 8);
                     _loc15_ = li32(_loc4_ + 12);
                     _loc15_ = _loc15_ & 1;
                     _loc7_ = _loc15_ | _loc7_;
                     si32(_loc7_,_loc4_ + 12);
                  }
                  _loc7_ = li32(_loc13_ + 12);
                  _loc7_ = _loc7_ | 1;
                  si32(_loc7_,_loc13_ + 12);
               }
               else
               {
                  _loc7_ = _loc4_ | 1;
                  si32(_loc7_,_loc9_ + 12);
                  _loc4_ = li32(_loc9_ + 8);
                  _loc12_ = li32(_loc4_ + 12);
                  _loc7_ = _loc12_ & 1;
                  if(_loc7_ != 0)
                  {
                     _loc7_ = _loc12_ & -2;
                     si32(_loc7_,_loc4_ + 12);
                     _loc4_ = li32(_loc13_ + 8);
                     _loc7_ = li32(_loc4_ + 12);
                     _loc7_ = _loc7_ & -2;
                     si32(_loc7_,_loc13_ + 8);
                     _loc7_ = li32(_loc4_ + 12);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc13_;
                     si32(_loc7_,_loc4_ + 12);
                     _loc7_ = li32(_loc13_ + 12);
                     var _temp_283:* = _loc7_ & 1;
                     _loc15_ = (_loc8_ = li32((_loc7_ &= -2) + 8)) | _temp_283;
                     si32(_loc15_,_loc13_ + 12);
                     si32(_loc13_,_loc7_ + 8);
                     _loc15_ = li32(_loc4_ + 12);
                     _loc15_ = _loc15_ & 1;
                     _loc7_ = _loc15_ | _loc7_;
                     si32(_loc7_,_loc4_ + 12);
                  }
                  else
                  {
                     _loc15_ = li32(_loc13_ + 12);
                     var _temp_291:* = _loc15_ & 1;
                     _loc7_ = (_loc15_ = li32((_loc4_ = _loc15_ & -2) + 8)) | _temp_291;
                     si32(_loc7_,_loc13_ + 12);
                     si32(_loc13_,_loc4_ + 8);
                  }
               }
               _loc7_ = li32(_loc3_ + 8);
               if(_loc7_ == _loc13_)
               {
                  si32(_loc4_,_loc3_ + 8);
                  _loc13_ = _loc3_;
               }
               else
               {
                  _loc7_ = li32(_loc3_ + 12);
                  _loc7_ = _loc7_ & 1;
                  _loc7_ = _loc7_ | _loc4_;
                  si32(_loc7_,_loc3_ + 12);
                  _loc13_ = _loc3_;
               }
            }
         }
         break;
      }
      _loc7_ = li32(_loc16_ - 16);
      si32(_loc7_,_loc2_);
      _loc1_ = _loc16_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

