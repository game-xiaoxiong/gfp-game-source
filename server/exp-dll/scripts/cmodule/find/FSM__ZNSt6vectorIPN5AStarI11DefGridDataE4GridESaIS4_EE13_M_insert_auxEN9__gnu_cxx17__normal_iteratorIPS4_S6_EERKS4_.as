package cmodule.find
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM__ZNSt6vectorIPN5AStarI11DefGridDataE4GridESaIS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_ extends Machine
   {
      
      public static const intRegCount:int = 10;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public var i4:int;
      
      public var i5:int;
      
      public var i6:int;
      
      public var i8:int;
      
      public var i7:int;
      
      public var i9:int;
      
      public function FSM__ZNSt6vectorIPN5AStarI11DefGridDataE4GridESaIS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZNSt6vectorIPN5AStarI11DefGridDataE4GridESaIS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_ = null;
         _loc1_ = new FSM__ZNSt6vectorIPN5AStarI11DefGridDataE4GridESaIS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_();
         cmodule.find.gstate.gworker = _loc1_;
      }
      
      final override public function work() : void
      {
         switch(state)
         {
            case 0:
               mstate.esp -= 4;
               si32(mstate.ebp,mstate.esp);
               mstate.ebp = mstate.esp;
               mstate.esp -= 0;
               this.i0 = li32(mstate.ebp + 8);
               this.i1 = li32(this.i0 + 4);
               this.i2 = li32(this.i0 + 8);
               this.i3 = this.i0 + 8;
               this.i4 = this.i0 + 4;
               this.i5 = li32(mstate.ebp + 12);
               this.i6 = li32(mstate.ebp + 16);
               if(this.i1 != this.i2)
               {
                  if(this.i1 != 0)
                  {
                     this.i0 = li32(this.i1 + -4);
                     si32(this.i0,this.i1);
                  }
                  this.i0 = li32(this.i4);
                  this.i1 = this.i0 + -4;
                  this.i1 -= this.i5;
                  this.i3 = this.i1 >> 2;
                  this.i3 = 0 - this.i3;
                  this.i2 = this.i0 + 4;
                  this.i3 <<= 2;
                  si32(this.i2,this.i4);
                  this.i4 = li32(this.i6);
                  this.i0 += this.i3;
                  this.i3 = this.i5;
                  this.i1 &= -4;
                  cmodule.find.memmove(this.i0,this.i3,this.i1);
                  si32(this.i4,this.i5);
                  break;
               }
               this.i2 = li32(this.i0);
               this.i1 -= this.i2;
               if(uint(this.i1) <= uint(3))
               {
                  this.i1 = 1;
               }
               else
               {
                  this.i1 >>= 1;
                  this.i1 &= -2;
               }
               mstate.esp -= 4;
               this.i2 = this.i1 << 2;
               si32(this.i2,mstate.esp);
               state = 1;
               mstate.esp -= 4;
               FSM__Znwj.start();
               return;
               break;
            case 1:
               this.i2 = mstate.eax;
               mstate.esp += 4;
               this.i7 = li32(this.i0);
               this.i8 = this.i5 - this.i7;
               this.i9 = this.i8 & -4;
               cmodule.find.memmove(this.i2,this.i7,this.i8);
               this.i7 = this.i2 + this.i9;
               this.i8 >>= 2;
               this.i9 = this.i5;
               if(this.i7 != 0)
               {
                  this.i6 = li32(this.i6);
                  si32(this.i6,this.i7);
               }
               this.i6 = this.i8 + 1;
               this.i7 = this.i6 << 2;
               this.i8 = li32(this.i4);
               this.i7 = this.i2 + this.i7;
               this.i8 -= this.i9;
               this.i9 = this.i8 >> 2;
               this.i6 = this.i9 + this.i6;
               this.i6 <<= 2;
               cmodule.find.memmove(this.i7,this.i5,this.i8);
               this.i5 = li32(this.i0);
               this.i6 = this.i2 + this.i6;
               if(this.i5 != 0)
               {
                  this.i7 = 0;
                  mstate.esp -= 8;
                  si32(this.i5,mstate.esp);
                  si32(this.i7,mstate.esp + 4);
                  state = 2;
                  mstate.esp -= 4;
                  FSM_pubrealloc.start();
                  return;
               }
               addr0386:
               this.i1 <<= 2;
               si32(this.i2,this.i0);
               si32(this.i6,this.i4);
               this.i0 = this.i2 + this.i1;
               si32(this.i0,this.i3);
               break;
            case 2:
               this.i5 = mstate.eax;
               mstate.esp += 8;
               §§goto(addr0386);
            default:
               throw "Invalid state in __ZNSt6vectorIPN5AStarI11DefGridDataE4GridESaIS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_";
         }
         mstate.esp = mstate.ebp;
         mstate.ebp = li32(mstate.esp);
         mstate.esp += 4;
         mstate.esp += 4;
         mstate.gworker = caller;
      }
   }
}

