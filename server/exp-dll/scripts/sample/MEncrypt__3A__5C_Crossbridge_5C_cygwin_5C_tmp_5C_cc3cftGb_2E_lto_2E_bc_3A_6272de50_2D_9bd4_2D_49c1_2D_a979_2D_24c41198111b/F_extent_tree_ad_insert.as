package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   
   public function F_extent_tree_ad_insert() : void
   {
      var _temp_1:* = this;
      var _loc13_:int = 0;
      var _loc2_:int = 0;
      var _loc9_:int = 0;
      var _loc4_:int = 0;
      var _loc5_:int = 0;
      var _loc11_:int = 0;
      var _loc7_:int = 0;
      var _loc3_:int = 0;
      var _loc8_:int = 0;
      var _loc10_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc13_ = _loc1_;
      _loc1_ -= 24;
      _loc2_ = li32(_loc13_);
      _loc3_ = li32(_loc2_);
      si32(_loc3_,_loc13_ - 16);
      _loc4_ = _loc2_ + 4;
      var _loc6_:int = _loc4_ & -2;
      si32(_loc6_,_loc13_ - 12);
      _loc7_ = 0;
      _loc8_ = _loc13_ - 24;
      _loc9_ = li32(_loc13_ + 4);
      _loc10_ = _loc4_;
      loop0:
      while(true)
      {
         _loc11_ = _loc3_;
         _loc5_ = _loc8_;
         while(true)
         {
            if(_loc4_ == _loc11_)
            {
               break loop0;
            }
            _loc7_ = li32(_loc11_ + 8);
            _loc8_ = li32(_loc7_ + 12);
            _loc6_ = _loc8_ & 1;
            if(_loc6_ == 0)
            {
               break;
            }
            _loc6_ = li32(_loc7_ + 8);
            _loc6_ = li8(_loc6_ + 12);
            _loc6_ = _loc6_ & 1;
            if(_loc6_ == 0)
            {
               break;
            }
            _loc6_ = _loc8_ & -2;
            si32(_loc6_,_loc11_ + 8);
            _loc6_ = li32(_loc7_ + 12);
            _loc6_ = _loc6_ & 1;
            _loc6_ = _loc6_ | _loc11_;
            si32(_loc6_,_loc7_ + 12);
            _loc6_ = li32(_loc7_ + 8);
            var _loc12_:int = li32(_loc6_ + 12);
            _loc12_ = _loc12_ & -2;
            si32(_loc12_,_loc6_ + 12);
            _loc6_ = li32(_loc5_ + 8);
            if(_loc6_ == _loc11_)
            {
               si32(_loc7_,_loc5_ + 8);
               _loc11_ = _loc7_;
               break;
            }
            _loc6_ = li32(_loc5_ + 12);
            _loc6_ = _loc6_ & 1;
            _loc6_ = _loc6_ | _loc7_;
            si32(_loc6_,_loc5_ + 12);
            _loc6_ = _loc6_ & 1 | li32((_loc8_ = _loc7_ & -2) + 8);
            si32(_loc6_,_loc5_ + 12);
            si32(_loc5_,_loc8_ + 8);
            _loc6_ = li32(_loc5_ + 12);
            var _temp_26:* = _loc6_ & 1;
            _loc6_ = (_loc12_ = (_loc12_ = li32(_loc8_ + 12)) & -2) | _temp_26;
            si32(_loc6_,_loc8_ + 12);
            _loc6_ = li32(_loc5_ + 12);
            _loc6_ = _loc6_ | 1;
            si32(_loc6_,_loc5_ + 12);
            _loc6_ = li32(_loc10_ + 8);
            if(_loc6_ == _loc5_)
            {
               si32(_loc8_,_loc10_ + 8);
            }
            else
            {
               _loc6_ = li32(_loc10_ + 12);
               _loc6_ = _loc6_ & 1;
               _loc6_ = _loc6_ | _loc8_;
               si32(_loc6_,_loc10_ + 12);
            }
            _loc5_ = li32(_loc8_ + 16);
            _loc11_ = li32(_loc9_ + 16);
            _loc3_ = 1;
            _loc7_ = _loc3_;
            if(uint(_loc11_) >= uint(_loc5_))
            {
               _loc7_ = 0;
            }
            if(uint(_loc11_) <= uint(_loc5_))
            {
               _loc3_ = 0;
            }
            _loc12_ = _loc7_ & 1;
            _loc6_ = _loc3_ & 1;
            _loc7_ = _loc6_ - _loc12_;
            if(_loc7_ <= -1)
            {
               _loc11_ = li32(_loc8_ + 8);
               _loc5_ = _loc8_;
            }
            else
            {
               _loc6_ = li32(_loc8_ + 12);
               _loc11_ = _loc6_ & -2;
               _loc5_ = _loc8_;
            }
         }
         _loc7_ = li32(_loc11_ + 16);
         _loc3_ = li32(_loc9_ + 16);
         _loc8_ = _loc10_ = 1;
         if(uint(_loc3_) >= uint(_loc7_))
         {
            _loc8_ = 0;
         }
         if(uint(_loc3_) <= uint(_loc7_))
         {
            _loc10_ = 0;
         }
         _loc12_ = _loc8_ & 1;
         _loc6_ = _loc10_ & 1;
         _loc7_ = _loc6_ - _loc12_;
         if(_loc7_ <= -1)
         {
            _loc3_ = li32(_loc11_ + 8);
            _loc8_ = _loc11_;
            _loc10_ = _loc5_;
         }
         else
         {
            _loc6_ = li32(_loc11_ + 12);
            _loc3_ = _loc6_ & -2;
            _loc8_ = _loc11_;
            _loc10_ = _loc5_;
         }
      }
      si32(_loc4_,_loc9_ + 8);
      _loc6_ = _loc4_ | 1;
      si32(_loc6_,_loc9_ + 12);
      if(_loc7_ >= 1)
      {
         _loc6_ = li32(_loc5_ + 12);
         _loc6_ = _loc6_ & 1;
         _loc6_ = _loc6_ | _loc9_;
         si32(_loc6_,_loc5_ + 12);
         _loc6_ = _loc6_ & 1 | li32((_loc9_ &= -2) + 8);
         si32(_loc6_,_loc5_ + 12);
         si32(_loc5_,_loc9_ + 8);
         _loc6_ = li32(_loc5_ + 12);
         var _temp_49:* = _loc6_ & 1;
         _loc6_ = (_loc12_ = (_loc12_ = li32(_loc9_ + 12)) & -2) | _temp_49;
         si32(_loc6_,_loc9_ + 12);
         _loc6_ = li32(_loc5_ + 12);
         _loc6_ = _loc6_ | 1;
         si32(_loc6_,_loc5_ + 12);
         _loc6_ = li32(_loc10_ + 8);
         if(_loc6_ == _loc5_)
         {
            si32(_loc9_,_loc10_ + 8);
         }
         else
         {
            _loc4_ = li32(_loc10_ + 12);
            _loc6_ = _loc4_ & -2;
            if(_loc6_ == _loc5_)
            {
               _loc6_ = _loc4_ & 1;
               _loc6_ = _loc6_ | _loc9_;
               si32(_loc6_,_loc10_ + 12);
            }
         }
      }
      else
      {
         si32(_loc9_,_loc5_ + 8);
      }
      _loc6_ = li32(_loc13_ - 16);
      si32(_loc6_,_loc2_);
      _loc12_ = li32(_loc6_ + 12);
      _loc12_ = _loc12_ & -2;
      si32(_loc12_,_loc6_ + 12);
      _loc1_ = _loc13_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

