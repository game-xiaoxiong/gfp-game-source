package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   
   public function F_catgets() : void
   {
      var _temp_1:* = this;
      var _loc15_:int = 0;
      var _loc2_:int = 0;
      var _loc7_:int = 0;
      var _loc13_:int = 0;
      var _loc6_:int = 0;
      var _loc12_:int = 0;
      var _loc11_:int = 0;
      var _loc14_:int = 0;
      var _loc3_:int = 0;
      var _loc9_:int = 0;
      var _loc5_:int = 0;
      var _loc1_:int = sample.MEncrypt.ESP;
      _loc15_ = _loc1_;
      _loc2_ = li32(_loc15_);
      _loc3_ = _loc2_ + -1;
      _loc5_ = li32(_loc15_ + 8);
      if(uint(_loc3_) >= 4294967294)
      {
         si32(9,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
      }
      else
      {
         _loc7_ = li32(_loc15_ + 4);
         _loc2_ = li32(_loc2_);
         var _temp_3:* = li32(_loc2_ + 4);
         var _loc8_:int = _temp_3 >>> 24;
         var _loc10_:int;
         _loc8_ = (_loc10_ = (_loc10_ = _temp_3 >>> 8) & 0xFF00) | _loc8_;
         _loc10_ = _temp_3 << 24;
         var _temp_6:* = _temp_3 << 8 & 0xFF0000;
         _loc11_ = (_loc10_ | _temp_6 | _loc8_) + -1;
         _loc12_ = 0;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc12_ > _loc11_)
               {
                  break loop0;
               }
               _loc8_ = _loc11_ + _loc12_;
               var _temp_8:* = _loc8_ >>> 31;
               _loc13_ = int(_loc8_ + _temp_8) >> 1;
               var _temp_10:* = int(_loc13_ * 12);
               _loc14_ = _loc2_ + _temp_10;
               _loc6_ = li32(_loc14_ + 20);
               if(_loc6_ == 16777216)
               {
                  break;
               }
               var _temp_15:* = _loc6_ >>> 24;
               var _temp_18:* = (_loc8_ = (_loc8_ = _loc6_ >>> 8) & 0xFF00) | _temp_15;
               var _temp_19:* = (_loc8_ = _loc6_ << 24 | (_loc10_ = _loc6_ << 8) & 0xFF0000) | _temp_18;
               if(int(1 - _temp_19) <= -1)
               {
                  continue;
               }
               continue loop0;
               _loc11_ = _loc13_ + -1;
            }
            _loc8_ = li32(_loc14_ + 24);
            var _temp_23:* = _loc8_ >>> 24;
            var _temp_26:* = (_loc10_ = (_loc10_ = _loc8_ >>> 8) & 0xFF00) | _temp_23;
            var _temp_35:* = (_loc8_ = _loc8_ << 24 | (_loc8_ <<= 8) & 0xFF0000) | _temp_26;
            var _temp_30:* = (_loc10_ = li32(_loc14_ + 28)) >>> 24;
            var _loc4_:int;
            var _temp_33:* = (_loc4_ = (_loc4_ = _loc10_ >>> 8) & 0xFF00) | _temp_30;
            _loc11_ = (_loc10_ = _loc10_ << 24 | (_loc10_ <<= 8) & 0xFF0000) | _temp_33;
            _loc14_ = int(_loc11_ + _temp_35) + -1;
            _loc8_ = li32(_loc2_ + 12);
            var _temp_39:* = _loc8_ >>> 24;
            var _temp_42:* = (_loc10_ = (_loc10_ = _loc8_ >>> 8) & 0xFF00) | _temp_39;
            _loc13_ = int(((_loc8_ = _loc8_ << 24 | (_loc8_ <<= 8) & 0xFF0000) | _temp_42) + _loc2_) + 20;
            loop2:
            while(true)
            {
               while(_loc11_ <= _loc14_)
               {
                  _loc8_ = _loc14_ + _loc11_;
                  var _temp_44:* = _loc8_ >>> 31;
                  _loc6_ = int(_loc8_ + _temp_44) >> 1;
                  var _temp_46:* = int(_loc6_ * 12);
                  _loc9_ = _loc13_ + _temp_46;
                  var _temp_48:* = li32(_loc9_);
                  _loc8_ = _temp_48 >>> 24;
                  _loc8_ = (_loc10_ = (_loc10_ = _temp_48 >>> 8) & 0xFF00) | _loc8_;
                  _loc10_ = _temp_48 << 24;
                  var _temp_51:* = _temp_48 << 8 & 0xFF0000;
                  _loc12_ = _loc10_ | _temp_51 | _loc8_;
                  if(_loc12_ == _loc7_)
                  {
                     var _temp_53:* = li32(_loc9_ + 8);
                     _loc8_ = _temp_53 >>> 24;
                     _loc8_ = (_loc10_ = (_loc10_ = _temp_53 >>> 8) & 0xFF00) | _loc8_;
                     _loc10_ = _temp_53 << 24;
                     var _temp_56:* = _temp_53 << 8 & 0xFF0000;
                     var _temp_65:* = _loc10_ | _temp_56 | _loc8_;
                     var _temp_60:* = (_loc10_ = li32(_loc2_ + 16)) >>> 24;
                     var _temp_63:* = (_loc4_ = (_loc4_ = _loc10_ >>> 8) & 0xFF00) | _temp_60;
                     _loc8_ = (_loc10_ = _loc10_ << 24 | (_loc10_ <<= 8) & 0xFF0000) | _temp_63;
                     _loc5_ = int(int(_loc8_ + _temp_65) + _loc2_) + 20;
                     break loop2;
                  }
                  if(int(_loc7_ - _loc12_) <= -1)
                  {
                     _loc14_ = _loc6_ + -1;
                     continue;
                  }
                  continue loop2;
               }
               break loop0;
               _loc11_ = _loc6_ + 1;
            }
            _loc12_ = _loc13_ + 1;
         }
         si32(83,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
      }
      sample.MEncrypt.eax = _loc5_;
      _loc1_ = _loc15_;
      sample.MEncrypt.ESP = _loc1_;
   }
}

