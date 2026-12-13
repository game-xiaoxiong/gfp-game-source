package cmodule.find
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM__ZN5AStarI11DefGridDataE8optimizeERSt4listINS1_5PointESaIS3_EE extends Machine
   {
      
      public static const intRegCount:int = 25;
      
      public static const NumberRegCount:int = 4;
      
      public var i21:int;
      
      public var f0:Number;
      
      public var f1:Number;
      
      public var f2:Number;
      
      public var f3:Number;
      
      public var i10:int;
      
      public var i11:int;
      
      public var i12:int;
      
      public var i13:int;
      
      public var i14:int;
      
      public var i15:int;
      
      public var i17:int;
      
      public var i19:int;
      
      public var i16:int;
      
      public var i18:int;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i22:int;
      
      public var i3:int;
      
      public var i4:int;
      
      public var i5:int;
      
      public var i6:int;
      
      public var i7:int;
      
      public var i8:int;
      
      public var i2:int;
      
      public var i23:int;
      
      public var i24:int;
      
      public var i20:int;
      
      public var i9:int;
      
      public function FSM__ZN5AStarI11DefGridDataE8optimizeERSt4listINS1_5PointESaIS3_EE()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZN5AStarI11DefGridDataE8optimizeERSt4listINS1_5PointESaIS3_EE = null;
         _loc1_ = new FSM__ZN5AStarI11DefGridDataE8optimizeERSt4listINS1_5PointESaIS3_EE();
         cmodule.find.gstate.gworker = _loc1_;
      }
      
      final override public function work() : void
      {
         loop6:
         switch(state)
         {
            case 0:
               mstate.esp -= 4;
               si32(mstate.ebp,mstate.esp);
               mstate.ebp = mstate.esp;
               mstate.esp -= 16;
               this.i0 = li32(mstate.ebp + 12);
               this.i1 = li32(this.i0);
               this.i2 = li32(mstate.ebp + 8);
               if(this.i1 != this.i0)
               {
                  this.i3 = 0;
                  this.i4 = this.i1;
                  do
                  {
                     this.i4 = li32(this.i4);
                     this.i3 += 1;
                  }
                  while(this.i4 != this.i0);
                  if(uint(this.i3) >= uint(2))
                  {
                     this.i3 = mstate.ebp + -16;
                     si32(this.i3,mstate.ebp + -16);
                     si32(this.i3,mstate.ebp + -12);
                     this.i4 = this.i3 + 4;
                     this.i5 = this.i3;
                     if(this.i1 != this.i0)
                     {
                        this.i6 = this.i2 + 32;
                        this.i7 = this.i2 + 4;
                        this.i8 = this.i2 + 12;
                        this.i9 = this.i2 + 8;
                        addr05ee:
                        this.i19 = this.i1;
                        if(this.i0 != this.i19)
                        {
                           this.i16 = this.i19 + 12;
                           this.i17 = this.i19 + 8;
                           this.i14 = this.i19;
                           this.i1 = this.i0;
                           loop3:
                           while(true)
                           {
                              this.i12 = this.i1;
                              this.i1 = li32(this.i12 + 8);
                              this.i11 = li32(this.i17);
                              this.i13 = li32(this.i12 + 12);
                              this.i10 = li32(this.i16);
                              this.i13 -= this.i10;
                              this.i20 = this.i1 - this.i11;
                              this.i1 = uint(this.i13) / uint(this.i20);
                              this.f0 = Number(uint(this.i1));
                              this.f0 = Math.atan(this.f0);
                              this.f2 = this.f0;
                              this.i1 = li32(this.i9);
                              this.i21 = this.i1 * this.i1;
                              this.i13 *= this.i13;
                              this.i20 *= this.i20;
                              this.i21 <<= 1;
                              this.i13 += this.i20;
                              this.f0 = Number(uint(this.i21));
                              this.f1 = Number(uint(this.i13));
                              this.f0 = Math.sqrt(this.f0);
                              this.f1 = Math.sqrt(this.f1);
                              this.i23 = int(this.f1);
                              this.i22 = int(this.f0);
                              loop7:
                              while(true)
                              {
                                 if(this.i23 >= 2)
                                 {
                                    this.i13 = 1;
                                    this.f0 = this.f2;
                                    this.f0 = Math.cos(this.f0);
                                    this.f1 = this.f0;
                                    this.f0 = this.f2;
                                    this.f0 = Math.sin(this.f0);
                                    this.i20 = li32(this.i8);
                                    this.i21 = li32(this.i2);
                                    while(true)
                                    {
                                       this.i18 = this.i13;
                                       this.f2 = Number(this.i18);
                                       this.f3 = this.f2 * this.f0;
                                       this.f2 *= this.f1;
                                       this.i13 = int(this.f3);
                                       this.i15 = int(this.f2);
                                       this.i13 += this.i10;
                                       this.i15 += this.i11;
                                       this.i13 = uint(this.i13) / uint(this.i20);
                                       this.i15 = uint(this.i15) / uint(this.i1);
                                       if(uint(this.i13) >= uint(this.i21))
                                       {
                                          addr0169:
                                          this.i13 = 0;
                                       }
                                       else
                                       {
                                          this.i24 = li32(this.i7);
                                          if(uint(this.i15) >= uint(this.i24))
                                          {
                                             §§goto(addr0169);
                                          }
                                          else
                                          {
                                             this.i24 = li32(this.i6);
                                             this.i13 <<= 2;
                                             this.i13 = this.i24 + this.i13;
                                             this.i13 = li32(this.i13);
                                             this.i15 *= 28;
                                             this.i13 += this.i15;
                                          }
                                       }
                                       this.i13 = li8(this.i13 + 24);
                                       if(this.i13 != 1)
                                       {
                                          break loop7;
                                       }
                                       this.i13 = this.i22 + this.i18;
                                       if(this.i23 > this.i13)
                                       {
                                          continue;
                                       }
                                    }
                                    break;
                                 }
                                 if(this.i19 != this.i12)
                                 {
                                    this.i1 = li32(this.i12 + 4);
                                    this.i10 = this.i12 + 4;
                                    if(this.i19 != this.i1)
                                    {
                                       this.i11 = li32(this.i14);
                                       if(this.i11 == this.i1)
                                       {
                                          this.i1 = li32(this.i11);
                                          this.i12 = li32(this.i11 + 4);
                                          si32(this.i1,this.i12);
                                          si32(this.i12,this.i1 + 4);
                                          if(this.i11 != 0)
                                          {
                                             break loop3;
                                          }
                                          addr037d:
                                          while(true)
                                          {
                                             this.i1 = li32(this.i10);
                                             if(this.i1 == this.i19)
                                             {
                                                while(true)
                                                {
                                                   this.i1 = li32(this.i19);
                                                   if(this.i1 == this.i0)
                                                   {
                                                      break;
                                                   }
                                                   §§goto(addr05ee);
                                                }
                                                addr062d:
                                                this.i0 = li32(this.i3);
                                                if(this.i5 != this.i0)
                                                {
                                                   this.i1 = li32(this.i0);
                                                   if(this.i0 != 0)
                                                   {
                                                      this.i2 = 0;
                                                      mstate.esp -= 8;
                                                      si32(this.i0,mstate.esp);
                                                      si32(this.i2,mstate.esp + 4);
                                                      state = 2;
                                                      mstate.esp -= 4;
                                                      FSM_pubrealloc.start();
                                                      return;
                                                   }
                                                   break loop6;
                                                }
                                                addr06dc:
                                                mstate.esp = mstate.ebp;
                                                mstate.ebp = li32(mstate.esp);
                                                mstate.esp += 4;
                                                mstate.esp += 4;
                                                mstate.gworker = caller;
                                                return;
                                                addr05d8:
                                             }
                                             continue loop7;
                                          }
                                          break loop3;
                                       }
                                       if(this.i5 != this.i1)
                                       {
                                          this.i10 = li32(this.i1 + 4);
                                          si32(this.i5,this.i10);
                                          this.i10 = li32(this.i11 + 4);
                                          si32(this.i1,this.i10);
                                          this.i10 = li32(this.i4);
                                          si32(this.i11,this.i10);
                                          this.i10 = li32(this.i4);
                                          this.i13 = li32(this.i1 + 4);
                                          si32(this.i13,this.i4);
                                          this.i13 = li32(this.i11 + 4);
                                          si32(this.i13,this.i1 + 4);
                                          si32(this.i10,this.i11 + 4);
                                       }
                                    }
                                 }
                                 break;
                              }
                              this.i1 = li32(this.i12 + 4);
                              if(this.i1 != this.i19)
                              {
                                 continue;
                              }
                              §§goto(addr05d8);
                           }
                           this.i1 = 0;
                           mstate.esp -= 8;
                           si32(this.i11,mstate.esp);
                           si32(this.i1,mstate.esp + 4);
                           state = 1;
                           mstate.esp -= 4;
                           FSM_pubrealloc.start();
                           return;
                        }
                        §§goto(addr05d8);
                     }
                     §§goto(addr062d);
                  }
               }
               §§goto(addr06dc);
            case 1:
               this.i1 = mstate.eax;
               mstate.esp += 8;
               §§goto(addr037d);
            case 2:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               break;
            default:
               throw "Invalid state in __ZN5AStarI11DefGridDataE8optimizeERSt4listINS1_5PointESaIS3_EE";
         }
         while(this.i5 != this.i1)
         {
            this.i0 = this.i1;
            §§goto(addr0648);
            addr0648:
         }
         §§goto(addr06dc);
      }
   }
}

