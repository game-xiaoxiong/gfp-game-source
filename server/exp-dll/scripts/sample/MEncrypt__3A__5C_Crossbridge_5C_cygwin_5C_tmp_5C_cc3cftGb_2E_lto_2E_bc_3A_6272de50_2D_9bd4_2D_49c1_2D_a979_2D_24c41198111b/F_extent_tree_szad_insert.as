package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   
   public function F_extent_tree_szad_insert() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc9_:int = 0;
      var _loc4_:int = 0;
      var _loc5_:int = 0;
      var _loc11_:int = 0;
      var _loc6_:int = 0;
      var _loc8_:int = 0;
      var _loc3_:int = 0;
      var _loc10_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc2_ -= 24;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad);
      si32(_loc3_,_loc1_ - 24);
      _loc4_ = _loc1_ - 24;
      _loc5_ = _loc4_ | 4;
      _loc6_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4;
      var _loc7_:int = _loc6_ & -2;
      si32(_loc7_,_loc5_);
      _loc8_ = 0;
      _loc9_ = li32(_loc1_);
      loop0:
      while(true)
      {
         _loc10_ = _loc3_;
         _loc11_ = _loc4_;
         while(true)
         {
            _loc4_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad + 4;
            if(_loc10_ == _loc4_)
            {
               break loop0;
            }
            _loc4_ = li32(_loc10_);
            _loc8_ = li32(_loc4_ + 4);
            _loc5_ = _loc8_ & 1;
            if(_loc5_ == 0)
            {
               break;
            }
            _loc5_ = li32(_loc4_);
            _loc5_ = li8(_loc5_ + 4);
            _loc5_ = _loc5_ & 1;
            if(_loc5_ == 0)
            {
               break;
            }
            _loc5_ = _loc8_ & -2;
            si32(_loc5_,_loc10_);
            _loc5_ = li32(_loc4_ + 4);
            _loc5_ = _loc5_ & 1;
            _loc5_ = _loc5_ | _loc10_;
            si32(_loc5_,_loc4_ + 4);
            _loc5_ = li32(_loc4_);
            _loc7_ = li32(_loc5_ + 4);
            _loc7_ = _loc7_ & -2;
            si32(_loc7_,_loc5_ + 4);
            _loc5_ = li32(_loc11_);
            if(_loc5_ == _loc10_)
            {
               si32(_loc4_,_loc11_);
               _loc10_ = _loc4_;
               break;
            }
            _loc5_ = li32(_loc11_ + 4);
            _loc5_ = _loc5_ & 1;
            _loc5_ = _loc5_ | _loc4_;
            si32(_loc5_,_loc11_ + 4);
            _loc5_ = _loc5_ & 1 | li32(_loc4_ &= -2);
            si32(_loc5_,_loc11_ + 4);
            si32(_loc11_,_loc4_);
            _loc5_ = li32(_loc11_ + 4);
            var _temp_27:* = _loc5_ & 1;
            _loc5_ = (_loc7_ = (_loc7_ = li32(_loc4_ + 4)) & -2) | _temp_27;
            si32(_loc5_,_loc4_ + 4);
            _loc5_ = li32(_loc11_ + 4);
            _loc5_ = _loc5_ | 1;
            si32(_loc5_,_loc11_ + 4);
            _loc5_ = li32(_loc6_);
            if(_loc5_ == _loc11_)
            {
               si32(_loc4_,_loc6_);
            }
            else
            {
               _loc5_ = li32(_loc6_ + 4);
               _loc5_ = _loc5_ & 1;
               _loc5_ = _loc5_ | _loc4_;
               si32(_loc5_,_loc6_ + 4);
            }
            _loc11_ = li32(_loc4_ + 20);
            _loc10_ = li32(_loc9_ + 20);
            _loc3_ = 1;
            _loc8_ = _loc3_;
            if(uint(_loc10_) >= uint(_loc11_))
            {
               _loc8_ = 0;
            }
            if(uint(_loc10_) <= uint(_loc11_))
            {
               _loc3_ = 0;
            }
            _loc5_ = _loc8_ & 1;
            _loc7_ = _loc3_ & 1;
            _loc8_ = _loc7_ - _loc5_;
            if(_loc10_ == _loc11_)
            {
               _loc11_ = li32(_loc4_ + 16);
               _loc10_ = li32(_loc9_ + 16);
               _loc3_ = 1;
               _loc8_ = _loc3_;
               if(uint(_loc10_) >= uint(_loc11_))
               {
                  _loc8_ = 0;
               }
               if(uint(_loc10_) <= uint(_loc11_))
               {
                  _loc3_ = 0;
               }
               _loc7_ = _loc8_ & 1;
               _loc5_ = _loc3_ & 1;
               _loc8_ = _loc5_ - _loc7_;
            }
            if(_loc8_ <= -1)
            {
               _loc10_ = li32(_loc4_);
               _loc11_ = _loc4_;
            }
            else
            {
               _loc5_ = li32(_loc4_ + 4);
               _loc10_ = _loc5_ & -2;
               _loc11_ = _loc4_;
            }
         }
         _loc4_ = li32(_loc10_ + 20);
         _loc6_ = li32(_loc9_ + 20);
         _loc3_ = _loc8_ = 1;
         if(uint(_loc6_) >= uint(_loc4_))
         {
            _loc3_ = 0;
         }
         if(uint(_loc6_) <= uint(_loc4_))
         {
            _loc8_ = 0;
         }
         _loc5_ = _loc3_ & 1;
         _loc7_ = _loc8_ & 1;
         _loc8_ = _loc7_ - _loc5_;
         if(_loc6_ == _loc4_)
         {
            _loc6_ = li32(_loc10_ + 16);
            _loc4_ = li32(_loc9_ + 16);
            _loc3_ = 1;
            _loc8_ = _loc3_;
            if(uint(_loc4_) >= uint(_loc6_))
            {
               _loc8_ = 0;
            }
            if(uint(_loc4_) <= uint(_loc6_))
            {
               _loc3_ = 0;
            }
            _loc5_ = _loc8_ & 1;
            _loc7_ = _loc3_ & 1;
            _loc8_ = _loc7_ - _loc5_;
         }
         if(_loc8_ <= -1)
         {
            _loc3_ = li32(_loc10_);
            _loc4_ = _loc10_;
            _loc6_ = _loc11_;
         }
         else
         {
            _loc5_ = li32(_loc10_ + 4);
            _loc3_ = _loc5_ & -2;
            _loc4_ = _loc10_;
            _loc6_ = _loc11_;
         }
      }
      si32(_loc4_,_loc9_);
      _loc5_ = _loc4_ | 1;
      si32(_loc5_,_loc9_ + 4);
      if(_loc8_ >= 1)
      {
         _loc5_ = li32(_loc11_ + 4);
         _loc5_ = _loc5_ & 1;
         _loc5_ = _loc5_ | _loc9_;
         si32(_loc5_,_loc11_ + 4);
         _loc5_ = _loc5_ & 1 | li32(_loc9_ &= -2);
         si32(_loc5_,_loc11_ + 4);
         si32(_loc11_,_loc9_);
         _loc5_ = li32(_loc11_ + 4);
         var _temp_50:* = _loc5_ & 1;
         _loc5_ = (_loc7_ = (_loc7_ = li32(_loc9_ + 4)) & -2) | _temp_50;
         si32(_loc5_,_loc9_ + 4);
         _loc5_ = li32(_loc11_ + 4);
         _loc5_ = _loc5_ | 1;
         si32(_loc5_,_loc11_ + 4);
         _loc5_ = li32(_loc6_);
         if(_loc5_ == _loc11_)
         {
            si32(_loc9_,_loc6_);
         }
         else
         {
            _loc10_ = li32(_loc6_ + 4);
            _loc5_ = _loc10_ & -2;
            if(_loc5_ == _loc11_)
            {
               _loc5_ = _loc10_ & 1;
               _loc5_ = _loc5_ | _loc9_;
               si32(_loc5_,_loc6_ + 4);
            }
         }
      }
      else
      {
         si32(_loc9_,_loc11_);
      }
      _loc5_ = li32(_loc1_ - 24);
      si32(_loc5_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._dss_chunks_szad);
      _loc7_ = li32(_loc5_ + 4);
      _loc7_ = _loc7_ & -2;
      si32(_loc7_,_loc5_ + 4);
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

