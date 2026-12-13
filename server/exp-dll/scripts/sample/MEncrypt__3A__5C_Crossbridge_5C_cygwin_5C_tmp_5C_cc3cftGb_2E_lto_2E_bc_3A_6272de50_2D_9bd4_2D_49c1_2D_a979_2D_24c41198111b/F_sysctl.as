package sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b
{
   import avm2.intrinsics.memory.*;
   import sample.MEncrypt.ESP;
   import sample.MEncrypt.Fmemcpy;
   import sample.MEncrypt.eax;
   
   public function F_sysctl() : void
   {
      var _temp_1:* = this;
      var _loc1_:int = 0;
      var _loc3_:int = 0;
      var _loc4_:int = 0;
      var _loc7_:int = 0;
      var _loc6_:int = 0;
      var _loc5_:int = 0;
      var _loc2_:int = sample.MEncrypt.ESP;
      _loc1_ = _loc2_;
      _loc3_ = li32(_loc1_);
      _loc4_ = li32(_loc3_);
      _loc5_ = li32(_loc1_ + 12);
      _loc6_ = li32(_loc1_ + 8);
      if(_loc4_ != 8)
      {
         if(_loc4_ != 6)
         {
            _loc7_ = -1;
            if(_loc4_ == 1)
            {
               _loc4_ = li32(_loc3_ + 4);
               _loc7_ = -1;
               if(_loc4_ <= 9)
               {
                  if(_loc4_ != 1)
                  {
                     if(_loc4_ != 2)
                     {
                        if(_loc4_ == 4)
                        {
                           si32(20,_loc5_);
                           var _loc8_:int = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___avm2_version);
                           si8(_loc8_,_loc6_);
                           _loc7_ = 0;
                           if(_loc8_ != 0)
                           {
                              _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___avm2_version + 1;
                              _loc6_ += 1;
                              do
                              {
                                 _loc8_ = li8(_loc5_);
                                 si8(_loc8_,_loc6_);
                                 _loc6_ += 1;
                                 _loc5_ += 1;
                                 _loc7_ = 0;
                              }
                              while(_loc8_ != 0);
                           }
                        }
                     }
                     else
                     {
                        si32(12,_loc5_);
                        _loc8_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___avm2_osrelease);
                        si8(_loc8_,_loc6_);
                        _loc7_ = 0;
                        if(_loc8_ != 0)
                        {
                           _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___avm2_osrelease + 1;
                           _loc6_ += 1;
                           do
                           {
                              _loc8_ = li8(_loc5_);
                              si8(_loc8_,_loc6_);
                              _loc6_ += 1;
                              _loc5_ += 1;
                              _loc7_ = 0;
                           }
                           while(_loc8_ != 0);
                        }
                     }
                  }
                  else
                  {
                     si32(8,_loc5_);
                     _loc8_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___avm2_ostype);
                     si8(_loc8_,_loc6_);
                     _loc7_ = 0;
                     if(_loc8_ != 0)
                     {
                        _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___avm2_ostype + 1;
                        _loc6_ += 1;
                        do
                        {
                           _loc8_ = li8(_loc5_);
                           si8(_loc8_,_loc6_);
                           _loc6_ += 1;
                           _loc5_ += 1;
                           _loc7_ = 0;
                        }
                        while(_loc8_ != 0);
                     }
                  }
               }
               else if(_loc4_ != 10)
               {
                  if(_loc4_ != 24)
                  {
                     if(_loc4_ == 33)
                     {
                        si32(4,_loc5_);
                        _loc8_ = int(ESP_init);
                        si32(_loc8_,_loc6_);
                        _loc7_ = 0;
                     }
                  }
                  else
                  {
                     si32(4,_loc5_);
                     si32(800028,_loc6_);
                     _loc7_ = 0;
                  }
               }
               else
               {
                  si32(19,_loc5_);
                  _loc8_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___avm2_hostname);
                  si8(_loc8_,_loc6_);
                  _loc7_ = 0;
                  if(_loc8_ != 0)
                  {
                     _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___avm2_hostname + 1;
                     _loc6_ += 1;
                     do
                     {
                        _loc8_ = li8(_loc5_);
                        si8(_loc8_,_loc6_);
                        _loc6_ += 1;
                        _loc5_ += 1;
                        _loc7_ = 0;
                     }
                     while(_loc8_ != 0);
                  }
               }
            }
         }
         else
         {
            _loc4_ = li32(_loc3_ + 4);
            if(_loc4_ != 7)
            {
               if(_loc4_ != 3)
               {
                  _loc7_ = -1;
                  if(_loc4_ == 1)
                  {
                     si32(5,_loc5_);
                     _loc8_ = li8(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___avm2_machine);
                     si8(_loc8_,_loc6_);
                     _loc7_ = 0;
                     if(_loc8_ != 0)
                     {
                        _loc5_ = sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.___avm2_machine + 1;
                        _loc6_ += 1;
                        do
                        {
                           _loc8_ = li8(_loc5_);
                           si8(_loc8_,_loc6_);
                           _loc6_ += 1;
                           _loc5_ += 1;
                           _loc7_ = 0;
                        }
                        while(_loc8_ != 0);
                     }
                  }
               }
               else
               {
                  si32(4,_loc5_);
                  si32(8,_loc6_);
                  _loc7_ = 0;
               }
            }
            else
            {
               si32(4,_loc5_);
               _loc8_ = int(pageSize);
               si32(_loc8_,_loc6_);
               _loc7_ = 0;
            }
         }
      }
      else
      {
         _loc8_ = li32(_loc1_ + 16);
         if(_loc8_ != 0)
         {
            si32(1,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
            _loc7_ = -1;
         }
         else
         {
            _loc8_ = li32(_loc1_ + 4);
            if(_loc8_ != 2)
            {
               si32(22,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
               _loc7_ = -1;
            }
            else
            {
               _loc8_ = li32(_loc3_ + 4);
               if(_loc8_ == 1)
               {
                  if(_loc6_ == 0)
                  {
                     si32(31,_loc5_);
                     _loc7_ = 0;
                  }
                  else
                  {
                     _loc8_ = li32(_loc5_);
                     if((uint(_loc8_)) <= 30)
                     {
                        si32(12,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                        _loc7_ = -1;
                     }
                     else
                     {
                        si32(31,_loc5_);
                        _loc2_ -= 16;
                        si32(31,_loc2_ + 8);
                        si32(sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b.L__2E_str78,_loc2_ + 4);
                        si32(_loc6_,_loc2_);
                        sample.MEncrypt.ESP = _loc2_;
                        sample.MEncrypt.Fmemcpy();
                        _loc2_ += 16;
                        _loc7_ = 0;
                     }
                  }
               }
               else if(_loc6_ == 0)
               {
                  si32(4,_loc5_);
                  _loc7_ = 0;
               }
               else
               {
                  _loc8_ = li32(_loc5_);
                  if((uint(_loc8_)) <= 3)
                  {
                     si32(12,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                     _loc7_ = -1;
                  }
                  else
                  {
                     si32(4,_loc5_);
                     _loc7_ = li32(_loc3_ + 4);
                     if(_loc7_ <= 10)
                     {
                        if(_loc7_ <= 5)
                        {
                           if(_loc7_ <= 3)
                           {
                              if(_loc7_ != 2)
                              {
                                 if(_loc7_ != 3)
                                 {
                                    addr05f6:
                                    si32(22,sample.MEncrypt__3A__5C_Crossbridge_5C_cygwin_5C_tmp_5C_cc3cftGb_2E_lto_2E_bc_3A_6272de50_2D_9bd4_2D_49c1_2D_a979_2D_24c41198111b._errno);
                                    _loc7_ = -1;
                                 }
                                 else
                                 {
                                    si32(2048,_loc6_);
                                    _loc7_ = 0;
                                 }
                              }
                              else
                              {
                                 si32(99,_loc6_);
                                 _loc7_ = 0;
                              }
                           }
                           else if(_loc7_ != 4)
                           {
                              if(_loc7_ != 5)
                              {
                                 §§goto(addr05f6);
                              }
                              else
                              {
                                 si32(1000,_loc6_);
                                 _loc7_ = 0;
                              }
                           }
                           else
                           {
                              si32(99,_loc6_);
                              _loc7_ = 0;
                           }
                        }
                        else if(_loc7_ <= 7)
                        {
                           if(_loc7_ != 6)
                           {
                              if(_loc7_ != 7)
                              {
                                 §§goto(addr05f6);
                              }
                              else
                              {
                                 si32(32,_loc6_);
                                 _loc7_ = 0;
                              }
                           }
                           else
                           {
                              _loc7_ = 0;
                              si32(_loc7_,_loc6_);
                           }
                        }
                        else if(_loc7_ != 8)
                        {
                           if(_loc7_ != 9)
                           {
                              if(_loc7_ != 10)
                              {
                                 §§goto(addr05f6);
                              }
                              else
                              {
                                 si32(199212,_loc6_);
                                 _loc7_ = 0;
                              }
                           }
                           else
                           {
                              si32(255,_loc6_);
                              _loc7_ = 0;
                           }
                        }
                        else
                        {
                           si32(2048,_loc6_);
                           _loc7_ = 0;
                        }
                     }
                     else if(_loc7_ <= 15)
                     {
                        if(_loc7_ <= 12)
                        {
                           if(_loc7_ != 11)
                           {
                              if(_loc7_ != 12)
                              {
                                 §§goto(addr05f6);
                              }
                              else
                              {
                                 _loc7_ = 0;
                                 si32(_loc7_,_loc6_);
                              }
                           }
                           else
                           {
                              _loc7_ = 0;
                              si32(_loc7_,_loc6_);
                           }
                        }
                        else if(_loc7_ != 13)
                        {
                           if(_loc7_ != 14)
                           {
                              if(_loc7_ != 15)
                              {
                                 §§goto(addr05f6);
                              }
                              else
                              {
                                 _loc7_ = 0;
                                 si32(_loc7_,_loc6_);
                              }
                           }
                           else
                           {
                              _loc7_ = 0;
                              si32(_loc7_,_loc6_);
                           }
                        }
                        else
                        {
                           _loc7_ = 0;
                           si32(_loc7_,_loc6_);
                        }
                     }
                     else if(_loc7_ <= 17)
                     {
                        if(_loc7_ != 16)
                        {
                           if(_loc7_ != 17)
                           {
                              §§goto(addr05f6);
                           }
                           else
                           {
                              _loc7_ = 0;
                              si32(_loc7_,_loc6_);
                           }
                        }
                        else
                        {
                           _loc7_ = 0;
                           si32(_loc7_,_loc6_);
                        }
                     }
                     else if(_loc7_ != 18)
                     {
                        if(_loc7_ != 19)
                        {
                           if(_loc7_ != 20)
                           {
                              §§goto(addr05f6);
                           }
                           else
                           {
                              si32(255,_loc6_);
                              _loc7_ = 0;
                           }
                        }
                        else
                        {
                           si32(20,_loc6_);
                           _loc7_ = 0;
                        }
                     }
                     else
                     {
                        _loc7_ = 0;
                        si32(_loc7_,_loc6_);
                     }
                  }
               }
            }
         }
      }
      sample.MEncrypt.eax = _loc7_;
      _loc2_ = _loc1_;
      sample.MEncrypt.ESP = _loc2_;
   }
}

