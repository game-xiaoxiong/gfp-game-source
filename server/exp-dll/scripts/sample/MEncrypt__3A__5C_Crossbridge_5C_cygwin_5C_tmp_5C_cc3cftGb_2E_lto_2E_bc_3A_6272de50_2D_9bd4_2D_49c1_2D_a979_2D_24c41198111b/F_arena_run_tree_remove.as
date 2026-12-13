package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   
   public function F_arena_run_tree_remove() : void
   {
      var _temp_1:* = this;
      var _loc15_:int = 0;
      var _loc2_:int = 0;
      var _loc12_:int = 0;
      var _loc3_:int = 0;
      var _loc4_:int = 0;
      var _loc7_:int = 0;
      var _loc13_:int = 0;
      var _loc11_:int = 0;
      var _loc5_:int = 0;
      var _loc6_:int = 0;
      var _loc8_:int = 0;
      var _loc14_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc15_ = _loc1_;
      _loc1_ -= 16;
      _loc2_ = li32(_loc15_);
      _loc3_ = li32(_loc2_);
      si32(_loc3_,_loc15_ - 16);
      _loc5_ = _loc15_ - 16;
      _loc7_ = _loc5_ | 4;
      _loc8_ = _loc2_ + 4;
      var _loc10_:int = _loc8_ & -2;
      si32(_loc10_,_loc7_);
      _loc11_ = 1;
      _loc12_ = li32(_loc15_ + 4);
      _loc13_ = _loc11_;
      if(uint(_loc3_) <= uint(_loc12_))
      {
         _loc13_ = 0;
      }
      if(uint(_loc3_) >= uint(_loc12_))
      {
         _loc11_ = 0;
      }
      _loc7_ = _loc13_ & 1;
      loop3:
      while(true)
      {
         _loc10_ = _loc11_ & 1;
         _loc14_ = _loc10_ - _loc7_;
         if(_loc14_ <= -1)
         {
            _loc11_ = li32(_loc3_);
            _loc6_ = li32(_loc11_ + 4);
            var _temp_9:* = _loc6_ & 1;
            _loc13_ = _loc8_;
            _loc5_ = _loc3_;
            if(_temp_9 == 0)
            {
               _loc10_ = li32(_loc11_);
               _loc10_ = li8(_loc10_ + 4);
               var _temp_12:* = _loc10_ & 1;
               _loc5_ = _loc3_;
               if(_temp_12 == 0)
               {
                  _loc10_ = _loc6_ | 1;
                  si32(_loc10_,_loc11_ + 4);
                  _loc13_ = li32(_loc3_ + 4);
                  _loc11_ = _loc13_ & -2;
                  _loc6_ = li32(_loc11_);
                  _loc5_ = li32(_loc6_ + 4);
                  _loc10_ = _loc5_ & 1;
                  if(_loc10_ != 0)
                  {
                     _loc10_ = _loc5_ & -2;
                     si32(_loc10_,_loc11_);
                     _loc10_ = li32(_loc6_ + 4);
                     _loc10_ = _loc10_ & 1;
                     _loc10_ = _loc10_ | _loc11_;
                     si32(_loc10_,_loc6_ + 4);
                     _loc10_ = li32(_loc3_ + 4);
                     _loc10_ = _loc10_ & 1;
                     _loc10_ = _loc10_ | _loc6_;
                     si32(_loc10_,_loc3_ + 4);
                     _loc10_ = _loc10_ & 1 | li32(_loc11_ = _loc6_ & -2);
                     si32(_loc10_,_loc3_ + 4);
                     si32(_loc3_,_loc11_);
                     _loc10_ = li32(_loc3_ + 4);
                     _loc5_ = _loc10_ & -2;
                     _loc13_ = li32(_loc5_ + 4);
                     _loc10_ = _loc13_ & 1;
                     if(_loc10_ != 0)
                     {
                        _loc10_ = _loc13_ & -2;
                        si32(_loc10_,_loc5_ + 4);
                        _loc10_ = li32(_loc3_ + 4);
                        _loc7_ = _loc10_ | 1;
                        si32(_loc7_,_loc3_ + 4);
                        _loc10_ &= -2;
                        _loc7_ = li32(_loc10_);
                        _loc7_ = _loc7_ | 1;
                        si32(_loc7_,_loc3_ + 4);
                        si32(_loc3_,_loc10_);
                        si32(_loc10_,_loc11_);
                     }
                     else
                     {
                        si32(_loc5_,_loc3_ + 4);
                     }
                  }
                  else
                  {
                     _loc10_ = _loc13_ | 1;
                     si32(_loc10_,_loc3_ + 4);
                     _loc10_ = li32(_loc11_);
                     _loc10_ = _loc10_ | 1;
                     si32(_loc10_,_loc3_ + 4);
                     si32(_loc3_,_loc11_);
                  }
                  _loc10_ = li32(_loc11_ + 4);
                  _loc10_ = _loc10_ & -2;
                  si32(_loc10_,_loc11_ + 4);
                  si32(_loc11_,_loc15_ - 16);
                  _loc5_ = _loc15_ - 16;
               }
               addr05ee:
               _loc13_ = _loc8_;
               if(_loc3_ == _loc12_)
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
                  _loc11_ = _loc3_;
                  if(_loc14_ == 1)
                  {
                     _loc6_ = _loc3_ + 4;
                     _loc13_ = _loc8_;
                  }
                  else
                  {
                     §§goto(addr05ee);
                  }
               }
               else
               {
                  _loc6_ = _loc3_ + 4;
                  _loc10_ = li32(_loc3_ + 4);
                  var _temp_44:* = _loc10_ & -2;
                  _loc13_ = _loc15_ - 16;
                  if(_temp_44 == _loc8_)
                  {
                     _loc13_ = li32(_loc3_);
                     _loc5_ = _loc8_;
                     if(_loc13_ != _loc8_)
                     {
                        _loc10_ = li32(_loc13_ + 4);
                        _loc10_ = _loc10_ & -2;
                        si32(_loc10_,_loc3_);
                        _loc10_ = li32(_loc13_ + 4);
                        _loc10_ = _loc10_ & 1;
                        _loc10_ = _loc10_ | _loc3_;
                        si32(_loc10_,_loc13_ + 4);
                        var _temp_52:* = _loc3_ & -2;
                        _loc10_ = (_loc7_ = (_loc7_ = li32(_loc3_ + 4)) & 1) | _temp_52;
                        si32(_loc10_,_loc13_ + 4);
                        _loc10_ = li32(_loc3_ + 4);
                        _loc10_ = _loc10_ | 1;
                        si32(_loc10_,_loc3_ + 4);
                        _loc10_ = li32(_loc13_ + 4);
                        _loc10_ = _loc10_ & 1;
                        _loc10_ = _loc10_ | _loc8_;
                        si32(_loc10_,_loc13_ + 4);
                        _loc5_ = _loc13_;
                     }
                     si32(_loc5_,_loc15_ - 16);
                     _loc5_ = _loc15_ - 16;
                     _loc13_ = _loc8_;
                     _loc11_ = _loc3_;
                     if(_loc14_ != 1)
                     {
                        §§goto(addr05ee);
                     }
                  }
               }
               _loc14_ = li32(_loc6_);
               _loc11_ = _loc14_ & -2;
               _loc10_ = li32(_loc11_);
               _loc10_ = li8(_loc10_ + 4);
               _loc10_ = _loc10_ & 1;
               _loc5_ = _loc3_;
               if(_loc10_ == 0)
               {
                  _loc5_ = li32(_loc3_);
                  _loc11_ = li32(_loc5_ + 4);
                  _loc10_ = _loc11_ & 1;
                  if(_loc10_ != 0)
                  {
                     _loc4_ = _loc11_ & -2;
                     _loc11_ = li32(_loc4_);
                     _loc10_ = li8(_loc11_ + 4);
                     _loc10_ = _loc10_ & 1;
                     if(_loc10_ != 0)
                     {
                        var _temp_72:* = _loc14_ & 1;
                        _loc10_ = (_loc7_ = (_loc7_ = li32(_loc4_ + 4)) & -2) | _temp_72;
                        si32(_loc10_,_loc4_ + 4);
                        _loc10_ = li32(_loc11_ + 4);
                        _loc10_ = _loc10_ & -2;
                        si32(_loc10_,_loc11_ + 4);
                        _loc7_ = li32(_loc5_ + 4);
                        var _temp_79:* = _loc7_ & 1;
                        _loc10_ = (_loc7_ = li32(_loc11_ = _loc7_ & -2)) | _temp_79;
                        si32(_loc10_,_loc5_ + 4);
                        si32(_loc5_,_loc11_);
                        si32(_loc11_,_loc3_);
                        _loc10_ = li32(_loc11_ + 4);
                        _loc10_ = _loc10_ & -2;
                        si32(_loc10_,_loc3_);
                        _loc10_ = li32(_loc11_ + 4);
                        _loc10_ = _loc10_ & 1;
                        _loc10_ = _loc10_ | _loc3_;
                        si32(_loc10_,_loc11_ + 4);
                        _loc10_ = li32(_loc6_);
                        var _temp_89:* = _loc10_ & 1;
                        var _loc9_:int;
                        _loc7_ = (_loc9_ = li32(_loc10_ &= -2)) | _temp_89;
                        si32(_loc7_,_loc6_);
                        si32(_loc3_,_loc10_);
                        _loc7_ = li32(_loc11_ + 4);
                        _loc7_ = _loc7_ & 1;
                        _loc10_ = _loc7_ | _loc10_;
                        si32(_loc10_,_loc11_ + 4);
                     }
                     else
                     {
                        var _temp_94:* = _loc14_ & 1;
                        _loc10_ = _loc4_ | _temp_94;
                        si32(_loc10_,_loc5_ + 4);
                        _loc10_ = li32(_loc4_ + 4);
                        _loc10_ = _loc10_ | 1;
                        si32(_loc10_,_loc4_ + 4);
                        _loc11_ = li32(_loc3_);
                        _loc10_ = li32(_loc11_ + 4);
                        _loc10_ = _loc10_ & -2;
                        si32(_loc10_,_loc3_);
                        _loc10_ = li32(_loc11_ + 4);
                        _loc10_ = _loc10_ & 1;
                        _loc10_ = _loc10_ | _loc3_;
                        si32(_loc10_,_loc11_ + 4);
                        _loc10_ = li32(_loc6_);
                        var _temp_107:* = _loc10_ & 1;
                        _loc7_ = (_loc9_ = li32(_loc10_ &= -2)) | _temp_107;
                        si32(_loc7_,_loc6_);
                        si32(_loc3_,_loc10_);
                        _loc7_ = li32(_loc11_ + 4);
                        _loc7_ = _loc7_ & 1;
                        _loc10_ = _loc7_ | _loc10_;
                        si32(_loc10_,_loc11_ + 4);
                     }
                     _loc10_ = li32(_loc6_);
                     _loc10_ = _loc10_ | 1;
                     si32(_loc10_,_loc6_);
                  }
                  else
                  {
                     _loc10_ = _loc14_ | 1;
                     si32(_loc10_,_loc6_);
                     _loc14_ = li32(_loc5_);
                     _loc11_ = li32(_loc14_ + 4);
                     _loc10_ = _loc11_ & 1;
                     if(_loc10_ != 0)
                     {
                        _loc10_ = _loc11_ & -2;
                        si32(_loc10_,_loc14_ + 4);
                        _loc11_ = li32(_loc3_);
                        _loc10_ = li32(_loc11_ + 4);
                        _loc10_ = _loc10_ & -2;
                        si32(_loc10_,_loc3_);
                        _loc10_ = li32(_loc11_ + 4);
                        _loc10_ = _loc10_ & 1;
                        _loc10_ = _loc10_ | _loc3_;
                        si32(_loc10_,_loc11_ + 4);
                        _loc10_ = li32(_loc6_);
                        var _temp_128:* = _loc10_ & 1;
                        _loc7_ = (_loc9_ = li32(_loc10_ &= -2)) | _temp_128;
                        si32(_loc7_,_loc6_);
                        si32(_loc3_,_loc10_);
                        _loc7_ = li32(_loc11_ + 4);
                        _loc7_ = _loc7_ & 1;
                        _loc10_ = _loc7_ | _loc10_;
                        si32(_loc10_,_loc11_ + 4);
                     }
                     else
                     {
                        _loc10_ = li32(_loc5_ + 4);
                        _loc10_ = _loc10_ | 1;
                        si32(_loc10_,_loc5_ + 4);
                        _loc7_ = li32(_loc6_);
                        var _temp_138:* = _loc7_ & 1;
                        _loc10_ = (_loc7_ = li32(_loc11_ = _loc7_ & -2)) | _temp_138;
                        si32(_loc10_,_loc6_);
                        si32(_loc3_,_loc11_);
                     }
                  }
                  si32(_loc11_,_loc15_ - 16);
                  _loc5_ = _loc15_ - 16;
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
               _loc5_ = _loc11_;
               while(true)
               {
                  _loc6_ = _loc11_ = 1;
                  if(uint(_loc5_) <= uint(_loc12_))
                  {
                     _loc6_ = 0;
                  }
                  if(uint(_loc5_) >= uint(_loc12_))
                  {
                     _loc11_ = 0;
                  }
                  _loc7_ = _loc6_ & 1;
                  _loc10_ = _loc11_ & 1;
                  _loc10_ = _loc10_ - _loc7_;
                  if(_loc10_ > -1)
                  {
                     break loop1;
                  }
                  _loc11_ = li32(_loc5_);
                  if(_loc8_ == _loc11_)
                  {
                     break;
                  }
                  _loc6_ = li32(_loc11_ + 4);
                  _loc10_ = _loc6_ & 1;
                  if(_loc10_ == 0)
                  {
                     _loc10_ = li32(_loc11_);
                     _loc10_ = li8(_loc10_ + 4);
                     _loc10_ = _loc10_ & 1;
                     if(_loc10_ == 0)
                     {
                        _loc10_ = _loc6_ | 1;
                        si32(_loc10_,_loc11_ + 4);
                        _loc4_ = li32(_loc5_ + 4);
                        _loc11_ = _loc4_ & -2;
                        _loc14_ = li32(_loc11_);
                        _loc6_ = li32(_loc14_ + 4);
                        _loc10_ = _loc6_ & 1;
                        if(_loc10_ != 0)
                        {
                           _loc10_ = _loc6_ & -2;
                           si32(_loc10_,_loc11_);
                           _loc10_ = li32(_loc14_ + 4);
                           _loc10_ = _loc10_ & 1;
                           _loc10_ = _loc10_ | _loc11_;
                           si32(_loc10_,_loc14_ + 4);
                           _loc10_ = li32(_loc5_ + 4);
                           _loc10_ = _loc10_ & 1;
                           _loc10_ = _loc10_ | _loc14_;
                           si32(_loc10_,_loc5_ + 4);
                           _loc10_ = _loc10_ & 1 | li32(_loc11_ = _loc14_ & -2);
                           si32(_loc10_,_loc5_ + 4);
                           si32(_loc5_,_loc11_);
                           _loc10_ = li32(_loc5_ + 4);
                           _loc6_ = _loc10_ & -2;
                           _loc14_ = li32(_loc6_ + 4);
                           _loc10_ = _loc14_ & 1;
                           if(_loc10_ != 0)
                           {
                              _loc10_ = _loc14_ & -2;
                              si32(_loc10_,_loc6_ + 4);
                              _loc10_ = li32(_loc5_ + 4);
                              _loc7_ = _loc10_ | 1;
                              si32(_loc7_,_loc5_ + 4);
                              _loc10_ &= -2;
                              _loc7_ = li32(_loc10_);
                              _loc7_ = _loc7_ | 1;
                              si32(_loc7_,_loc5_ + 4);
                              si32(_loc5_,_loc10_);
                              si32(_loc10_,_loc11_);
                           }
                           else
                           {
                              si32(_loc6_,_loc5_ + 4);
                           }
                        }
                        else
                        {
                           _loc10_ = _loc4_ | 1;
                           si32(_loc10_,_loc5_ + 4);
                           _loc10_ = li32(_loc11_);
                           _loc10_ = _loc10_ | 1;
                           si32(_loc10_,_loc5_ + 4);
                           si32(_loc5_,_loc11_);
                        }
                        _loc10_ = li32(_loc3_);
                        if(_loc10_ == _loc5_)
                        {
                           si32(_loc11_,_loc3_);
                           _loc5_ = _loc11_;
                        }
                        else
                        {
                           _loc10_ = li32(_loc3_ + 4);
                           _loc10_ = _loc10_ & 1;
                           _loc10_ = _loc10_ | _loc11_;
                           si32(_loc10_,_loc3_ + 4);
                           _loc5_ = _loc11_;
                        }
                        continue;
                     }
                  }
                  continue loop1;
               }
               _loc10_ = li32(_loc13_);
               if(_loc10_ == _loc12_)
               {
                  si32(_loc5_,_loc13_);
               }
               else
               {
                  _loc10_ = li32(_loc13_ + 4);
                  _loc10_ = _loc10_ & 1;
                  _loc10_ = _loc10_ | _loc5_;
                  si32(_loc10_,_loc13_ + 4);
               }
               _loc10_ = li32(_loc12_);
               si32(_loc10_,_loc5_);
               _loc10_ = li32(_loc12_ + 4);
               _loc10_ = _loc10_ & -2;
               _loc7_ = li32(_loc5_ + 4);
               _loc7_ = _loc7_ & 1;
               _loc7_ = _loc7_ | _loc10_;
               si32(_loc7_,_loc5_ + 4);
               _loc7_ = li32(_loc12_ + 4);
               _loc7_ = _loc7_ & 1;
               _loc10_ = _loc7_ | _loc10_;
               si32(_loc10_,_loc5_ + 4);
               _loc10_ = li32(_loc3_);
               if(_loc10_ == _loc5_)
               {
                  si32(_loc8_,_loc3_);
                  break loop3;
               }
               _loc10_ = li32(_loc3_ + 4);
               _loc10_ = _loc10_ & 1;
               _loc10_ = _loc10_ | _loc8_;
               si32(_loc10_,_loc3_ + 4);
               break loop3;
            }
            _loc14_ = li32(_loc5_ + 4);
            _loc11_ = _loc14_ & -2;
            if(_loc5_ == _loc12_)
            {
               _loc13_ = _loc3_;
               if(_loc11_ == _loc8_)
               {
                  _loc12_ = li32(_loc5_);
                  if(_loc12_ != _loc8_)
                  {
                     _loc10_ = li32(_loc12_ + 4);
                     _loc10_ = _loc10_ & -2;
                     si32(_loc10_,_loc5_);
                     _loc10_ = li32(_loc12_ + 4);
                     _loc10_ = _loc10_ & 1;
                     _loc10_ = _loc10_ | _loc5_;
                     si32(_loc10_,_loc12_ + 4);
                     var _temp_204:* = _loc5_ & -2;
                     _loc10_ = (_loc7_ = (_loc7_ = li32(_loc5_ + 4)) & 1) | _temp_204;
                     si32(_loc10_,_loc12_ + 4);
                     _loc10_ = li32(_loc5_ + 4);
                     _loc10_ = _loc10_ | 1;
                     si32(_loc10_,_loc5_ + 4);
                     _loc10_ = li32(_loc12_ + 4);
                     _loc10_ = _loc10_ & 1;
                     _loc10_ = _loc10_ | _loc8_;
                     si32(_loc10_,_loc12_ + 4);
                     _loc8_ = _loc12_;
                  }
                  _loc10_ = li32(_loc3_);
                  if(_loc10_ == _loc5_)
                  {
                     si32(_loc8_,_loc3_);
                     break loop3;
                  }
                  _loc10_ = li32(_loc3_ + 4);
                  _loc10_ = _loc10_ & 1;
                  _loc10_ = _loc10_ | _loc8_;
                  si32(_loc10_,_loc3_ + 4);
                  break loop3;
               }
            }
            _loc10_ = li32(_loc11_);
            _loc10_ = li8(_loc10_ + 4);
            _loc10_ = _loc10_ & 1;
            if(_loc10_ == 0)
            {
               _loc6_ = li32(_loc5_);
               _loc11_ = li32(_loc6_ + 4);
               _loc10_ = _loc11_ & 1;
               if(_loc10_ != 0)
               {
                  _loc11_ &= -2;
                  _loc4_ = li32(_loc11_);
                  _loc10_ = li8(_loc4_ + 4);
                  _loc10_ = _loc10_ & 1;
                  if(_loc10_ != 0)
                  {
                     var _temp_227:* = _loc14_ & 1;
                     _loc10_ = (_loc7_ = (_loc7_ = li32(_loc11_ + 4)) & -2) | _temp_227;
                     si32(_loc10_,_loc11_ + 4);
                     _loc10_ = li32(_loc4_ + 4);
                     _loc10_ = _loc10_ & -2;
                     si32(_loc10_,_loc4_ + 4);
                     _loc7_ = li32(_loc6_ + 4);
                     var _temp_234:* = _loc7_ & 1;
                     _loc10_ = (_loc7_ = li32(_loc11_ = _loc7_ & -2)) | _temp_234;
                     si32(_loc10_,_loc6_ + 4);
                     si32(_loc6_,_loc11_);
                     si32(_loc11_,_loc5_);
                     _loc10_ = li32(_loc11_ + 4);
                     _loc10_ = _loc10_ & -2;
                     si32(_loc10_,_loc5_);
                     _loc10_ = li32(_loc11_ + 4);
                     _loc10_ = _loc10_ & 1;
                     _loc10_ = _loc10_ | _loc5_;
                     si32(_loc10_,_loc11_ + 4);
                     _loc10_ = li32(_loc5_ + 4);
                     var _temp_244:* = _loc10_ & 1;
                     _loc7_ = (_loc9_ = li32(_loc10_ &= -2)) | _temp_244;
                     si32(_loc7_,_loc5_ + 4);
                     si32(_loc5_,_loc10_);
                     _loc7_ = li32(_loc11_ + 4);
                     _loc7_ = _loc7_ & 1;
                     _loc10_ = _loc7_ | _loc10_;
                     si32(_loc10_,_loc11_ + 4);
                  }
                  else
                  {
                     var _temp_249:* = _loc14_ & 1;
                     _loc10_ = _loc11_ | _temp_249;
                     si32(_loc10_,_loc6_ + 4);
                     _loc10_ = li32(_loc11_ + 4);
                     _loc10_ = _loc10_ | 1;
                     si32(_loc10_,_loc11_ + 4);
                     _loc11_ = li32(_loc5_);
                     _loc10_ = li32(_loc11_ + 4);
                     _loc10_ = _loc10_ & -2;
                     si32(_loc10_,_loc5_);
                     _loc10_ = li32(_loc11_ + 4);
                     _loc10_ = _loc10_ & 1;
                     _loc10_ = _loc10_ | _loc5_;
                     si32(_loc10_,_loc11_ + 4);
                     _loc10_ = li32(_loc5_ + 4);
                     var _temp_262:* = _loc10_ & 1;
                     _loc7_ = (_loc9_ = li32(_loc10_ &= -2)) | _temp_262;
                     si32(_loc7_,_loc5_ + 4);
                     si32(_loc5_,_loc10_);
                     _loc7_ = li32(_loc11_ + 4);
                     _loc7_ = _loc7_ & 1;
                     _loc10_ = _loc7_ | _loc10_;
                     si32(_loc10_,_loc11_ + 4);
                  }
                  _loc10_ = li32(_loc5_ + 4);
                  _loc10_ = _loc10_ | 1;
                  si32(_loc10_,_loc5_ + 4);
               }
               else
               {
                  _loc10_ = _loc11_ | 1;
                  si32(_loc10_,_loc6_ + 4);
                  _loc11_ = li32(_loc6_);
                  _loc6_ = li32(_loc11_ + 4);
                  _loc10_ = _loc6_ & 1;
                  if(_loc10_ != 0)
                  {
                     _loc10_ = _loc6_ & -2;
                     si32(_loc10_,_loc11_ + 4);
                     _loc11_ = li32(_loc5_);
                     _loc10_ = li32(_loc11_ + 4);
                     _loc10_ = _loc10_ & -2;
                     si32(_loc10_,_loc5_);
                     _loc10_ = li32(_loc11_ + 4);
                     _loc10_ = _loc10_ & 1;
                     _loc10_ = _loc10_ | _loc5_;
                     si32(_loc10_,_loc11_ + 4);
                     _loc10_ = li32(_loc5_ + 4);
                     var _temp_283:* = _loc10_ & 1;
                     _loc7_ = (_loc9_ = li32(_loc10_ &= -2)) | _temp_283;
                     si32(_loc7_,_loc5_ + 4);
                     si32(_loc5_,_loc10_);
                     _loc7_ = li32(_loc11_ + 4);
                     _loc7_ = _loc7_ & 1;
                     _loc10_ = _loc7_ | _loc10_;
                     si32(_loc10_,_loc11_ + 4);
                  }
                  else
                  {
                     _loc7_ = li32(_loc5_ + 4);
                     var _temp_291:* = _loc7_ & 1;
                     _loc10_ = (_loc7_ = li32(_loc11_ = _loc7_ & -2)) | _temp_291;
                     si32(_loc10_,_loc5_ + 4);
                     si32(_loc5_,_loc11_);
                  }
               }
               _loc10_ = li32(_loc3_);
               if(_loc10_ == _loc5_)
               {
                  si32(_loc11_,_loc3_);
                  _loc5_ = _loc3_;
               }
               else
               {
                  _loc10_ = li32(_loc3_ + 4);
                  _loc10_ = _loc10_ & 1;
                  _loc10_ = _loc10_ | _loc11_;
                  si32(_loc10_,_loc3_ + 4);
                  _loc5_ = _loc3_;
               }
            }
         }
         break;
      }
      _loc10_ = li32(_loc15_ - 16);
      si32(_loc10_,_loc2_);
      _loc1_ = _loc15_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

