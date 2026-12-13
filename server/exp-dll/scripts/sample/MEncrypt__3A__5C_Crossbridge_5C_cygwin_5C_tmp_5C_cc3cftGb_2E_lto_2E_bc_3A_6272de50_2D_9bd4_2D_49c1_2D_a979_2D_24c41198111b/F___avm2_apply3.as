package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.sf64;
   import avm2.intrinsics.memory.si32;
   import sample.MEncrypt.CModule;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.edx;
   import sample.MEncrypt.st0;
   
   public function F___avm2_apply3() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc3_:int = 0;
      var _loc4_:int = 0;
      var _loc6_:Number = NaN;
      var _loc5_:int = 0;
      var _loc7_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li32(_loc1_ + 4);
      _loc4_ = li32(_loc1_ + 8);
      _loc5_ = li32(_loc1_ + 12);
      sample.MEncrypt.ESP = _loc2_;
      _loc3_ = CModule.callI(_loc3_,CModule.readIntVector(_loc4_,_loc5_));
      _loc4_ = sample.MEncrypt.edx;
      _loc6_ = sample.MEncrypt.st0;
      _loc7_ = li32(_loc1_);
      si32(_loc3_,_loc7_);
      si32(_loc4_,_loc7_ + 4);
      sf64(_loc6_,_loc7_ + 8);
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

