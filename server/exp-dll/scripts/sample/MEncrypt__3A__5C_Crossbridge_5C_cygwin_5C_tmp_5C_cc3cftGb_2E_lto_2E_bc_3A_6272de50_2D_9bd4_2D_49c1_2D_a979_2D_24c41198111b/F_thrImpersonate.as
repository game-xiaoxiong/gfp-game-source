package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.CModule;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   import sample.MEncrypt.tcbp;
   
   public function F_thrImpersonate() : void
   {
      var _temp_2:* = this;
      var _loc1_:int = 0;
      var _loc5_:int = 0;
      var _loc6_:int = 0;
      var _loc7_:int = 0;
      var _loc8_:int = 0;
      var _loc10_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc5_ = li32(_loc1_);
      _loc6_ = li32(_loc1_ + 4);
      _loc7_ = li32(_loc1_ + 8);
      _loc8_ = li32(_loc1_ + 12);
      _loc10_ = li32(_loc1_ + 16);
      var _loc11_:int = int(threadId);
      var _loc3_:int = tcbp;
      var _loc4_:int = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_self_unlock;
      var _loc9_:int = _loc10_;
      try
      {
         threadId = _loc5_;
         tcbp = _loc6_;
         if(_loc9_)
         {
            CModule.write32(_loc9_,1);
         }
         CModule.callI(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._avm2_self_lock,new Vector.<int>(0));
         _loc5_ = CModule.callI(_loc7_,new <int>[_loc8_]);
         if(_loc9_)
         {
            CModule.write32(_loc9_,0);
         }
      }
      catch(e:*)
      {
         var _temp_13:* = this;
         var _temp_14:* = e;
         if(!_loc9_)
         {
            throw e;
         }
      }
      finally
      {
         try
         {
            CModule.callI(_loc4_,new Vector.<int>(0));
         }
         catch(e:*)
         {
            var _temp_8:* = this;
            var _temp_9:* = e;
         }
         threadId = _loc11_;
         tcbp = _loc3_;
      }
      sample.MEncrypt.eax = _loc5_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

