package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   
   public function F_arena_chunk_tree_dirty_remove() : void
   {
      var _temp_1:* = this;
      var _loc15_:int = 0;
      var _loc2_:int = 0;
      var _loc11_:int = 0;
      var _loc3_:int = 0;
      var _loc5_:int = 0;
      var _loc4_:int = 0;
      var _loc7_:int = 0;
      var _loc12_:int = 0;
      var _loc10_:int = 0;
      var _loc6_:int = 0;
      var _loc8_:int = 0;
      var _loc14_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc15_ = _loc1_;
      _loc1_ -= 32;
      _loc2_ = li32(_loc15_);
      _loc3_ = li32(_loc2_);
      _loc5_ = _loc15_ - 32;
      _loc7_ = _loc5_ | 4;
      si32(_loc3_,_loc7_);
      _loc8_ = _loc2_ + 4;
      _loc7_ = _loc8_ & -2;
      si32(_loc7_,_loc15_ - 24);
      _loc10_ = 1;
      _loc11_ = li32(_loc15_ + 4);
      _loc12_ = _loc10_;
      if(uint(_loc3_) <= uint(_loc11_))
      {
         _loc12_ = 0;
      }
      if(uint(_loc3_) >= uint(_loc11_))
      {
         _loc10_ = 0;
      }
      _loc7_ = _loc12_ & 1;
      loop3:
      while(true)
      {
         var _loc13_:int = _loc10_ & 1;
         _loc14_ = _loc13_ - _loc7_;
         if(_loc14_ <= -1)
         {
            _loc12_ = li32(_loc3_ + 4);
            _loc6_ = li32(_loc12_ + 8);
            var _temp_9:* = _loc6_ & 1;
            _loc10_ = _loc8_;
            _loc5_ = _loc3_;
            if(_temp_9 == 0)
            {
               _loc7_ = li32(_loc12_ + 4);
               _loc7_ = li8(_loc7_ + 8);
               var _temp_12:* = _loc7_ & 1;
               _loc5_ = _loc3_;
               if(_temp_12 == 0)
               {
                  _loc7_ = _loc6_ | 1;
                  si32(_loc7_,_loc12_ + 8);
                  _loc10_ = li32(_loc3_ + 8);
                  _loc12_ = _loc10_ & -2;
                  _loc5_ = li32(_loc12_ + 4);
                  _loc6_ = li32(_loc5_ + 8);
                  _loc7_ = _loc6_ & 1;
                  if(_loc7_ != 0)
                  {
                     _loc7_ = _loc6_ & -2;
                     si32(_loc7_,_loc12_ + 4);
                     _loc7_ = li32(_loc5_ + 8);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc12_;
                     si32(_loc7_,_loc5_ + 8);
                     _loc7_ = li32(_loc3_ + 8);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc5_;
                     si32(_loc7_,_loc3_ + 8);
                     _loc7_ = _loc7_ & 1 | li32((_loc12_ = _loc5_ & -2) + 4);
                     si32(_loc7_,_loc3_ + 8);
                     si32(_loc3_,_loc12_ + 4);
                     _loc7_ = li32(_loc3_ + 8);
                     _loc5_ = _loc7_ & -2;
                     _loc10_ = li32(_loc5_ + 8);
                     _loc7_ = _loc10_ & 1;
                     if(_loc7_ != 0)
                     {
                        _loc7_ = _loc10_ & -2;
                        si32(_loc7_,_loc5_ + 8);
                        _loc7_ = li32(_loc3_ + 8);
                        _loc13_ = _loc7_ | 1;
                        si32(_loc13_,_loc3_ + 8);
                        _loc7_ &= -2;
                        _loc13_ = li32(_loc7_ + 4);
                        _loc13_ = _loc13_ | 1;
                        si32(_loc13_,_loc3_ + 8);
                        si32(_loc3_,_loc7_ + 4);
                        si32(_loc7_,_loc12_ + 4);
                     }
                     else
                     {
                        si32(_loc5_,_loc3_ + 8);
                     }
                  }
                  else
                  {
                     _loc7_ = _loc10_ | 1;
                     si32(_loc7_,_loc3_ + 8);
                     _loc7_ = li32(_loc12_ + 4);
                     _loc7_ = _loc7_ | 1;
                     si32(_loc7_,_loc3_ + 8);
                     si32(_loc3_,_loc12_ + 4);
                  }
                  _loc7_ = li32(_loc12_ + 8);
                  _loc7_ = _loc7_ & -2;
                  si32(_loc7_,_loc12_ + 8);
                  _loc5_ = _loc15_ - 32;
                  _loc7_ = _loc5_ | 4;
                  si32(_loc12_,_loc7_);
               }
               addr065a:
               _loc10_ = _loc8_;
               if(_loc3_ == _loc11_)
               {
                  break;
               }
            }
         }
         else
         {
            while(true)
            {
               if(_loc14_ != 0)
               {
                  _loc12_ = _loc3_;
                  if(_loc14_ == 1)
                  {
                     _loc6_ = _loc3_ + 8;
                     _loc10_ = _loc8_;
                  }
                  else
                  {
                     §§goto(addr065a);
                  }
               }
               else
               {
                  _loc6_ = _loc3_ + 8;
                  _loc7_ = li32(_loc3_ + 8);
                  var _temp_45:* = _loc7_ & -2;
                  _loc10_ = _loc15_ - 32;
                  if(_temp_45 == _loc8_)
                  {
                     _loc5_ = li32(_loc3_ + 4);
                     _loc10_ = _loc8_;
                     if(_loc5_ != _loc8_)
                     {
                        _loc7_ = li32(_loc5_ + 8);
                        _loc7_ = _loc7_ & -2;
                        si32(_loc7_,_loc3_ + 4);
                        _loc7_ = li32(_loc5_ + 8);
                        _loc7_ = _loc7_ & 1;
                        _loc7_ = _loc7_ | _loc3_;
                        si32(_loc7_,_loc5_ + 8);
                        var _temp_53:* = _loc3_ & -2;
                        _loc7_ = (_loc13_ = (_loc13_ = li32(_loc3_ + 8)) & 1) | _temp_53;
                        si32(_loc7_,_loc5_ + 8);
                        _loc7_ = li32(_loc3_ + 8);
                        _loc7_ = _loc7_ | 1;
                        si32(_loc7_,_loc3_ + 8);
                        _loc7_ = li32(_loc5_ + 8);
                        _loc7_ = _loc7_ & 1;
                        _loc7_ = _loc7_ | _loc8_;
                        si32(_loc7_,_loc5_ + 8);
                        _loc10_ = _loc5_;
                     }
                     _loc5_ = _loc15_ - 32;
                     _loc7_ = _loc5_ | 4;
                     si32(_loc10_,_loc7_);
                     _loc10_ = _loc8_;
                     _loc12_ = _loc3_;
                     if(_loc14_ != 1)
                     {
                        §§goto(addr065a);
                     }
                  }
               }
               _loc14_ = li32(_loc6_);
               _loc12_ = _loc14_ & -2;
               _loc7_ = li32(_loc12_ + 4);
               _loc7_ = li8(_loc7_ + 8);
               _loc7_ = _loc7_ & 1;
               _loc5_ = _loc3_;
               if(_loc7_ == 0)
               {
                  _loc5_ = li32(_loc3_ + 4);
                  _loc12_ = li32(_loc5_ + 8);
                  _loc7_ = _loc12_ & 1;
                  if(_loc7_ != 0)
                  {
                     _loc12_ &= -2;
                     _loc4_ = li32(_loc12_ + 4);
                     _loc7_ = li8(_loc4_ + 8);
                     _loc7_ = _loc7_ & 1;
                     if(_loc7_ != 0)
                     {
                        var _temp_74:* = _loc14_ & 1;
                        _loc7_ = (_loc13_ = (_loc13_ = li32(_loc12_ + 8)) & -2) | _temp_74;
                        si32(_loc7_,_loc12_ + 8);
                        _loc7_ = li32(_loc4_ + 8);
                        _loc7_ = _loc7_ & -2;
                        si32(_loc7_,_loc4_ + 8);
                        _loc13_ = li32(_loc5_ + 8);
                        var _temp_81:* = _loc13_ & 1;
                        _loc7_ = (_loc13_ = li32((_loc12_ = _loc13_ & -2) + 4)) | _temp_81;
                        si32(_loc7_,_loc5_ + 8);
                        si32(_loc5_,_loc12_ + 4);
                        si32(_loc12_,_loc3_ + 4);
                        _loc7_ = li32(_loc12_ + 8);
                        _loc7_ = _loc7_ & -2;
                        si32(_loc7_,_loc3_ + 4);
                        _loc7_ = li32(_loc12_ + 8);
                        _loc7_ = _loc7_ & 1;
                        _loc7_ = _loc7_ | _loc3_;
                        si32(_loc7_,_loc12_ + 8);
                        _loc7_ = li32(_loc6_);
                        var _temp_91:* = _loc7_ & 1;
                        var _loc9_:int;
                        _loc13_ = (_loc9_ = li32((_loc7_ &= -2) + 4)) | _temp_91;
                        si32(_loc13_,_loc6_);
                        si32(_loc3_,_loc7_ + 4);
                        _loc13_ = li32(_loc12_ + 8);
                        _loc13_ = _loc13_ & 1;
                        _loc7_ = _loc13_ | _loc7_;
                        si32(_loc7_,_loc12_ + 8);
                     }
                     else
                     {
                        var _temp_96:* = _loc14_ & 1;
                        _loc7_ = _loc12_ | _temp_96;
                        si32(_loc7_,_loc5_ + 8);
                        _loc7_ = li32(_loc12_ + 8);
                        _loc7_ = _loc7_ | 1;
                        si32(_loc7_,_loc12_ + 8);
                        _loc12_ = li32(_loc3_ + 4);
                        _loc7_ = li32(_loc12_ + 8);
                        _loc7_ = _loc7_ & -2;
                        si32(_loc7_,_loc3_ + 4);
                        _loc7_ = li32(_loc12_ + 8);
                        _loc7_ = _loc7_ & 1;
                        _loc7_ = _loc7_ | _loc3_;
                        si32(_loc7_,_loc12_ + 8);
                        _loc7_ = li32(_loc6_);
                        var _temp_109:* = _loc7_ & 1;
                        _loc13_ = (_loc9_ = li32((_loc7_ &= -2) + 4)) | _temp_109;
                        si32(_loc13_,_loc6_);
                        si32(_loc3_,_loc7_ + 4);
                        _loc13_ = li32(_loc12_ + 8);
                        _loc13_ = _loc13_ & 1;
                        _loc7_ = _loc13_ | _loc7_;
                        si32(_loc7_,_loc12_ + 8);
                     }
                     _loc7_ = li32(_loc6_);
                     _loc7_ = _loc7_ | 1;
                     si32(_loc7_,_loc6_);
                  }
                  else
                  {
                     _loc7_ = _loc14_ | 1;
                     si32(_loc7_,_loc6_);
                     _loc14_ = li32(_loc5_ + 4);
                     _loc12_ = li32(_loc14_ + 8);
                     _loc7_ = _loc12_ & 1;
                     if(_loc7_ != 0)
                     {
                        _loc7_ = _loc12_ & -2;
                        si32(_loc7_,_loc14_ + 8);
                        _loc12_ = li32(_loc3_ + 4);
                        _loc7_ = li32(_loc12_ + 8);
                        _loc7_ = _loc7_ & -2;
                        si32(_loc7_,_loc3_ + 4);
                        _loc7_ = li32(_loc12_ + 8);
                        _loc7_ = _loc7_ & 1;
                        _loc7_ = _loc7_ | _loc3_;
                        si32(_loc7_,_loc12_ + 8);
                        _loc7_ = li32(_loc6_);
                        var _temp_130:* = _loc7_ & 1;
                        _loc13_ = (_loc9_ = li32((_loc7_ &= -2) + 4)) | _temp_130;
                        si32(_loc13_,_loc6_);
                        si32(_loc3_,_loc7_ + 4);
                        _loc13_ = li32(_loc12_ + 8);
                        _loc13_ = _loc13_ & 1;
                        _loc7_ = _loc13_ | _loc7_;
                        si32(_loc7_,_loc12_ + 8);
                     }
                     else
                     {
                        _loc7_ = li32(_loc5_ + 8);
                        _loc7_ = _loc7_ | 1;
                        si32(_loc7_,_loc5_ + 8);
                        _loc13_ = li32(_loc6_);
                        var _temp_140:* = _loc13_ & 1;
                        _loc7_ = (_loc13_ = li32((_loc12_ = _loc13_ & -2) + 4)) | _temp_140;
                        si32(_loc7_,_loc6_);
                        si32(_loc3_,_loc12_ + 4);
                     }
                  }
                  _loc5_ = _loc15_ - 32;
                  _loc7_ = _loc5_ | 4;
                  si32(_loc12_,_loc7_);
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
               _loc5_ = _loc12_;
               while(true)
               {
                  _loc6_ = _loc12_ = 1;
                  if(uint(_loc5_) <= uint(_loc11_))
                  {
                     _loc6_ = 0;
                  }
                  if(uint(_loc5_) >= uint(_loc11_))
                  {
                     _loc12_ = 0;
                  }
                  _loc7_ = _loc6_ & 1;
                  _loc13_ = _loc12_ & 1;
                  _loc7_ = _loc13_ - _loc7_;
                  if(_loc7_ > -1)
                  {
                     break loop1;
                  }
                  _loc12_ = li32(_loc5_ + 4);
                  if(_loc8_ == _loc12_)
                  {
                     break;
                  }
                  _loc6_ = li32(_loc12_ + 8);
                  _loc7_ = _loc6_ & 1;
                  if(_loc7_ == 0)
                  {
                     _loc7_ = li32(_loc12_ + 4);
                     _loc7_ = li8(_loc7_ + 8);
                     _loc7_ = _loc7_ & 1;
                     if(_loc7_ == 0)
                     {
                        _loc7_ = _loc6_ | 1;
                        si32(_loc7_,_loc12_ + 8);
                        _loc6_ = li32(_loc5_ + 8);
                        _loc12_ = _loc6_ & -2;
                        _loc14_ = li32(_loc12_ + 4);
                        _loc4_ = li32(_loc14_ + 8);
                        _loc7_ = _loc4_ & 1;
                        if(_loc7_ != 0)
                        {
                           _loc7_ = _loc4_ & -2;
                           si32(_loc7_,_loc12_ + 4);
                           _loc7_ = li32(_loc14_ + 8);
                           _loc7_ = _loc7_ & 1;
                           _loc7_ = _loc7_ | _loc12_;
                           si32(_loc7_,_loc14_ + 8);
                           _loc7_ = li32(_loc5_ + 8);
                           _loc7_ = _loc7_ & 1;
                           _loc7_ = _loc7_ | _loc14_;
                           si32(_loc7_,_loc5_ + 8);
                           _loc7_ = _loc7_ & 1 | li32((_loc12_ = _loc14_ & -2) + 4);
                           si32(_loc7_,_loc5_ + 8);
                           si32(_loc5_,_loc12_ + 4);
                           _loc7_ = li32(_loc5_ + 8);
                           _loc6_ = _loc7_ & -2;
                           _loc14_ = li32(_loc6_ + 8);
                           _loc7_ = _loc14_ & 1;
                           if(_loc7_ != 0)
                           {
                              _loc7_ = _loc14_ & -2;
                              si32(_loc7_,_loc6_ + 8);
                              _loc13_ = li32(_loc5_ + 8);
                              _loc7_ = _loc13_ | 1;
                              si32(_loc7_,_loc5_ + 8);
                              _loc7_ = _loc13_ & -2;
                              _loc13_ = li32(_loc7_ + 4);
                              _loc13_ = _loc13_ | 1;
                              si32(_loc13_,_loc5_ + 8);
                              si32(_loc5_,_loc7_ + 4);
                              si32(_loc7_,_loc12_ + 4);
                           }
                           else
                           {
                              si32(_loc6_,_loc5_ + 8);
                           }
                        }
                        else
                        {
                           _loc7_ = _loc6_ | 1;
                           si32(_loc7_,_loc5_ + 8);
                           _loc7_ = li32(_loc12_ + 4);
                           _loc7_ = _loc7_ | 1;
                           si32(_loc7_,_loc5_ + 8);
                           si32(_loc5_,_loc12_ + 4);
                        }
                        _loc7_ = li32(_loc3_ + 4);
                        if(_loc7_ == _loc5_)
                        {
                           si32(_loc12_,_loc3_ + 4);
                           _loc5_ = _loc12_;
                        }
                        else
                        {
                           _loc7_ = li32(_loc3_ + 8);
                           _loc7_ = _loc7_ & 1;
                           _loc7_ = _loc7_ | _loc12_;
                           si32(_loc7_,_loc3_ + 8);
                           _loc5_ = _loc12_;
                        }
                        continue;
                     }
                  }
                  continue loop1;
               }
               _loc7_ = li32(_loc10_ + 4);
               if(_loc7_ == _loc11_)
               {
                  si32(_loc5_,_loc10_ + 4);
               }
               else
               {
                  _loc7_ = li32(_loc10_ + 8);
                  _loc7_ = _loc7_ & 1;
                  _loc7_ = _loc7_ | _loc5_;
                  si32(_loc7_,_loc10_ + 8);
               }
               _loc7_ = li32(_loc11_ + 4);
               si32(_loc7_,_loc5_ + 4);
               _loc7_ = li32(_loc11_ + 8);
               _loc7_ = _loc7_ & -2;
               _loc13_ = li32(_loc5_ + 8);
               _loc13_ = _loc13_ & 1;
               _loc13_ = _loc13_ | _loc7_;
               si32(_loc13_,_loc5_ + 8);
               _loc13_ = li32(_loc11_ + 8);
               _loc13_ = _loc13_ & 1;
               _loc7_ = _loc13_ | _loc7_;
               si32(_loc7_,_loc5_ + 8);
               _loc7_ = li32(_loc3_ + 4);
               if(_loc7_ == _loc5_)
               {
                  si32(_loc8_,_loc3_ + 4);
                  break loop3;
               }
               _loc7_ = li32(_loc3_ + 8);
               _loc7_ = _loc7_ & 1;
               _loc7_ = _loc7_ | _loc8_;
               si32(_loc7_,_loc3_ + 8);
               break loop3;
            }
            _loc14_ = li32(_loc5_ + 8);
            _loc12_ = _loc14_ & -2;
            if(_loc5_ == _loc11_)
            {
               _loc10_ = _loc3_;
               if(_loc12_ == _loc8_)
               {
                  _loc11_ = li32(_loc5_ + 4);
                  if(_loc11_ != _loc8_)
                  {
                     _loc7_ = li32(_loc11_ + 8);
                     _loc7_ = _loc7_ & -2;
                     si32(_loc7_,_loc5_ + 4);
                     _loc7_ = li32(_loc11_ + 8);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc5_;
                     si32(_loc7_,_loc11_ + 8);
                     var _temp_207:* = _loc5_ & -2;
                     _loc7_ = (_loc13_ = (_loc13_ = li32(_loc5_ + 8)) & 1) | _temp_207;
                     si32(_loc7_,_loc11_ + 8);
                     _loc7_ = li32(_loc5_ + 8);
                     _loc7_ = _loc7_ | 1;
                     si32(_loc7_,_loc5_ + 8);
                     _loc7_ = li32(_loc11_ + 8);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc8_;
                     si32(_loc7_,_loc11_ + 8);
                     _loc8_ = _loc11_;
                  }
                  _loc7_ = li32(_loc3_ + 4);
                  if(_loc7_ == _loc5_)
                  {
                     si32(_loc8_,_loc3_ + 4);
                     break loop3;
                  }
                  _loc7_ = li32(_loc3_ + 8);
                  _loc7_ = _loc7_ & 1;
                  _loc7_ = _loc7_ | _loc8_;
                  si32(_loc7_,_loc3_ + 8);
                  break loop3;
               }
            }
            _loc7_ = li32(_loc12_ + 4);
            _loc7_ = li8(_loc7_ + 8);
            _loc7_ = _loc7_ & 1;
            if(_loc7_ == 0)
            {
               _loc6_ = li32(_loc5_ + 4);
               _loc12_ = li32(_loc6_ + 8);
               _loc7_ = _loc12_ & 1;
               if(_loc7_ != 0)
               {
                  _loc4_ = _loc12_ & -2;
                  _loc12_ = li32(_loc4_ + 4);
                  _loc7_ = li8(_loc12_ + 8);
                  _loc7_ = _loc7_ & 1;
                  if(_loc7_ != 0)
                  {
                     var _temp_230:* = _loc14_ & 1;
                     _loc7_ = (_loc13_ = (_loc13_ = li32(_loc4_ + 8)) & -2) | _temp_230;
                     si32(_loc7_,_loc4_ + 8);
                     _loc7_ = li32(_loc12_ + 8);
                     _loc7_ = _loc7_ & -2;
                     si32(_loc7_,_loc12_ + 8);
                     _loc13_ = li32(_loc6_ + 8);
                     var _temp_237:* = _loc13_ & 1;
                     _loc7_ = (_loc13_ = li32((_loc12_ = _loc13_ & -2) + 4)) | _temp_237;
                     si32(_loc7_,_loc6_ + 8);
                     si32(_loc6_,_loc12_ + 4);
                     si32(_loc12_,_loc5_ + 4);
                     _loc7_ = li32(_loc12_ + 8);
                     _loc7_ = _loc7_ & -2;
                     si32(_loc7_,_loc5_ + 4);
                     _loc7_ = li32(_loc12_ + 8);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc5_;
                     si32(_loc7_,_loc12_ + 8);
                     _loc7_ = li32(_loc5_ + 8);
                     var _temp_247:* = _loc7_ & 1;
                     _loc13_ = (_loc9_ = li32((_loc7_ &= -2) + 4)) | _temp_247;
                     si32(_loc13_,_loc5_ + 8);
                     si32(_loc5_,_loc7_ + 4);
                     _loc13_ = li32(_loc12_ + 8);
                     _loc13_ = _loc13_ & 1;
                     _loc7_ = _loc13_ | _loc7_;
                     si32(_loc7_,_loc12_ + 8);
                  }
                  else
                  {
                     var _temp_252:* = _loc14_ & 1;
                     _loc7_ = _loc4_ | _temp_252;
                     si32(_loc7_,_loc6_ + 8);
                     _loc7_ = li32(_loc4_ + 8);
                     _loc7_ = _loc7_ | 1;
                     si32(_loc7_,_loc4_ + 8);
                     _loc12_ = li32(_loc5_ + 4);
                     _loc7_ = li32(_loc12_ + 8);
                     _loc7_ = _loc7_ & -2;
                     si32(_loc7_,_loc5_ + 4);
                     _loc7_ = li32(_loc12_ + 8);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc5_;
                     si32(_loc7_,_loc12_ + 8);
                     _loc7_ = li32(_loc5_ + 8);
                     var _temp_265:* = _loc7_ & 1;
                     _loc13_ = (_loc9_ = li32((_loc7_ &= -2) + 4)) | _temp_265;
                     si32(_loc13_,_loc5_ + 8);
                     si32(_loc5_,_loc7_ + 4);
                     _loc13_ = li32(_loc12_ + 8);
                     _loc13_ = _loc13_ & 1;
                     _loc7_ = _loc13_ | _loc7_;
                     si32(_loc7_,_loc12_ + 8);
                  }
                  _loc7_ = li32(_loc5_ + 8);
                  _loc7_ = _loc7_ | 1;
                  si32(_loc7_,_loc5_ + 8);
               }
               else
               {
                  _loc7_ = _loc12_ | 1;
                  si32(_loc7_,_loc6_ + 8);
                  _loc12_ = li32(_loc6_ + 4);
                  _loc6_ = li32(_loc12_ + 8);
                  _loc7_ = _loc6_ & 1;
                  if(_loc7_ != 0)
                  {
                     _loc7_ = _loc6_ & -2;
                     si32(_loc7_,_loc12_ + 8);
                     _loc12_ = li32(_loc5_ + 4);
                     _loc7_ = li32(_loc12_ + 8);
                     _loc7_ = _loc7_ & -2;
                     si32(_loc7_,_loc5_ + 4);
                     _loc7_ = li32(_loc12_ + 8);
                     _loc7_ = _loc7_ & 1;
                     _loc7_ = _loc7_ | _loc5_;
                     si32(_loc7_,_loc12_ + 8);
                     _loc7_ = li32(_loc5_ + 8);
                     var _temp_286:* = _loc7_ & 1;
                     _loc13_ = (_loc9_ = li32((_loc7_ &= -2) + 4)) | _temp_286;
                     si32(_loc13_,_loc5_ + 8);
                     si32(_loc5_,_loc7_ + 4);
                     _loc13_ = li32(_loc12_ + 8);
                     _loc13_ = _loc13_ & 1;
                     _loc7_ = _loc13_ | _loc7_;
                     si32(_loc7_,_loc12_ + 8);
                  }
                  else
                  {
                     _loc13_ = li32(_loc5_ + 8);
                     var _temp_294:* = _loc13_ & 1;
                     _loc7_ = (_loc13_ = li32((_loc12_ = _loc13_ & -2) + 4)) | _temp_294;
                     si32(_loc7_,_loc5_ + 8);
                     si32(_loc5_,_loc12_ + 4);
                  }
               }
               _loc7_ = li32(_loc3_ + 4);
               if(_loc7_ == _loc5_)
               {
                  si32(_loc12_,_loc3_ + 4);
                  _loc5_ = _loc3_;
               }
               else
               {
                  _loc7_ = li32(_loc3_ + 8);
                  _loc7_ = _loc7_ & 1;
                  _loc7_ = _loc7_ | _loc12_;
                  si32(_loc7_,_loc3_ + 8);
                  _loc5_ = _loc3_;
               }
            }
         }
         break;
      }
      _loc7_ = _loc15_ - 32;
      _loc7_ = _loc7_ | 4;
      _loc7_ = li32(_loc7_);
      si32(_loc7_,_loc2_);
      _loc1_ = _loc15_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

