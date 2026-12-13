package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.F_malloc;
   import sample.MEncrypt.eax;
   
   public function F_atexit() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc4_:int = 0;
      var _loc6_:int = 0;
      var _loc3_:int = 0;
      var _loc5_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___atexit);
      _loc4_ = li32(_loc1_);
      if(_loc3_ == 0)
      {
         _loc3_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___atexit0_2E_2738;
         si32(_loc3_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___atexit);
         _loc5_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___atexit0_2E_2738 + 4);
      }
      else
      {
         while(true)
         {
            _loc5_ = li32(_loc3_ + 4);
            if(_loc5_ > 31)
            {
               _loc2_ -= 16;
               si32(520,_loc2_);
               sample.MEncrypt.ESP = _loc2_;
               sample.MEncrypt.F_malloc();
               _loc2_ += 16;
               _loc5_ = sample.MEncrypt.eax;
               if(_loc5_ == 0)
               {
                  break;
               }
               _loc6_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___atexit);
               if(_loc3_ != _loc6_)
               {
                  _loc2_ -= 16;
                  si32(_loc5_,_loc2_);
                  sample.MEncrypt.ESP = _loc2_;
                  sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.F_idalloc();
                  _loc2_ += 16;
                  _loc3_ = li32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___atexit);
               }
               else
               {
                  si32(0,_loc5_ + 4);
                  si32(_loc6_,_loc5_);
                  si32(_loc5_,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___atexit);
                  _loc3_ = _loc5_;
               }
               continue;
            }
         }
         §§goto(addr0114);
      }
      var _loc7_:int = _loc5_ << 4;
      _loc7_ = _loc3_ + _loc7_;
      si32(1,_loc7_ + 8);
      si32(_loc4_,_loc7_ + 12);
      si32(0,_loc7_ + 16);
      si32(0,_loc7_ + 20);
      _loc7_ = _loc5_ + 1;
      si32(_loc7_,_loc3_ + 4);
      addr0114:
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

