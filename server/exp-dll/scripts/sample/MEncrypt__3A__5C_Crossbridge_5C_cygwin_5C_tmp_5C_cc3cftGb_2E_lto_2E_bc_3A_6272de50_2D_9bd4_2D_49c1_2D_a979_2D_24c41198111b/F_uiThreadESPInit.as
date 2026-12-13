package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import flash.display.Sprite;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.eax;
   
   public function F_uiThreadESPInit() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc5_:int = 0;
      var _loc3_:int = 0;
      var _loc4_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = 0;
      try
      {
         if(Sprite)
         {
            _loc3_ = int(workerClass.current.getSharedProperty("flascc.uiThread.esp_init"));
            _loc4_ = int(workerClass.current.getSharedProperty("flascc.uiThread.stackSize"));
         }
      }
      catch(e:*)
      {
         var _temp_2:* = this;
         var _temp_3:* = e;
      }
      _loc5_ = li32(_loc1_);
      if(_loc5_ != 0)
      {
         si32(_loc4_,_loc5_);
      }
      sample.MEncrypt.eax = _loc3_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

