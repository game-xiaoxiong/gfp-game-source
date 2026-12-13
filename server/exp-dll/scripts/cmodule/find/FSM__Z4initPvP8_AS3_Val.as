package cmodule.find
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.si8;
   import flash.display.*;
   import flash.events.*;
   import flash.net.*;
   import flash.system.*;
   import flash.text.*;
   import flash.utils.*;
   
   public final class FSM__Z4initPvP8_AS3_Val extends Machine
   {
      
      public static const intRegCount:int = 13;
      
      public static const NumberRegCount:int = 0;
      
      public var i10:int;
      
      public var i11:int;
      
      public var i12:int;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public var i4:int;
      
      public var i5:int;
      
      public var i6:int;
      
      public var i7:int;
      
      public var i8:int;
      
      public var i9:int;
      
      public function FSM__Z4initPvP8_AS3_Val()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__Z4initPvP8_AS3_Val = null;
         _loc1_ = new FSM__Z4initPvP8_AS3_Val();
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
               mstate.esp -= 16;
               this.i0 = cmodule.find.__2E_str6218;
               mstate.esp -= 24;
               this.i1 = li32(mstate.ebp + 12);
               this.i2 = mstate.ebp + -4;
               this.i3 = mstate.ebp + -16;
               this.i4 = mstate.ebp + -12;
               this.i5 = mstate.ebp + -8;
               si32(this.i1,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i5,mstate.esp + 8);
               si32(this.i4,mstate.esp + 12);
               si32(this.i3,mstate.esp + 16);
               si32(this.i2,mstate.esp + 20);
               state = 1;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_ArrayValue]();
               return;
            case 1:
               mstate.esp += 24;
               mstate.esp -= 4;
               this.i0 = 84;
               si32(this.i0,mstate.esp);
               state = 2;
               mstate.esp -= 4;
               FSM__Znwj.start();
               return;
            case 2:
               this.i0 = mstate.eax;
               mstate.esp += 4;
               this.i1 = li32(mstate.ebp + -8);
               this.i2 = li32(mstate.ebp + -4);
               this.i3 = li32(mstate.ebp + -16);
               this.i4 = li32(mstate.ebp + -12);
               this.i5 = this.i0 + 16;
               si32(this.i5,this.i0 + 16);
               si32(this.i5,this.i0 + 20);
               this.i5 = 0;
               si32(this.i5,this.i0 + 44);
               si32(this.i5,this.i0 + 48);
               si32(this.i5,this.i0 + 52);
               si32(this.i5,this.i0 + 72);
               si32(this.i5,this.i0 + 76);
               this.i6 = 1;
               si8(this.i6,this.i0 + 80);
               si32(this.i5,this.i0 + 64);
               si32(this.i5,this.i0 + 68);
               si32(this.i5,this.i0 + 32);
               this.i6 = this.i0 + 56;
               si32(this.i6,this.i0 + 56);
               si32(this.i5,this.i0 + 60);
               si32(this.i3,this.i0 + 28);
               si32(this.i1,this.i0 + 4);
               si32(this.i4,this.i0);
               si32(this.i3,this.i0 + 8);
               si32(this.i3,this.i0 + 12);
               this.i3 = 1000;
               si32(this.i3,this.i0 + 24);
               mstate.esp -= 4;
               this.i1 <<= 2;
               si32(this.i1,mstate.esp);
               state = 3;
               mstate.esp -= 4;
               FSM__Znwj.start();
               return;
            case 3:
               this.i1 = mstate.eax;
               mstate.esp += 4;
               this.i3 = this.i0 + 4;
               this.i4 = this.i0 + 32;
               this.i5 = this.i0;
               this.i6 = li32(this.i5);
               this.i7 = li32(this.i3);
               mstate.esp -= 4;
               this.i6 = this.i7 * this.i6;
               si32(this.i6,mstate.esp);
               state = 4;
               mstate.esp -= 4;
               FSM__Znwj.start();
               return;
            case 4:
               this.i6 = mstate.eax;
               mstate.esp += 4;
               this.i7 = this.i1;
               this.i8 = 0;
               si32(this.i6,this.i7);
               mstate.esp -= 4;
               si32(this.i8,mstate.esp);
               state = 5;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Int]();
               return;
            case 5:
               this.i6 = mstate.eax;
               mstate.esp += 4;
               this.i8 = cmodule.find.__2E_str7219;
               mstate.esp -= 12;
               si32(this.i2,mstate.esp);
               si32(this.i8,mstate.esp + 4);
               si32(this.i6,mstate.esp + 8);
               state = 6;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_SetS]();
               return;
            case 6:
               this.i6 = mstate.eax;
               mstate.esp += 12;
               this.i6 = li32(this.i3);
               this.i8 = li32(this.i5);
               this.i9 = li32(this.i7);
               mstate.esp -= 12;
               this.i6 = this.i8 * this.i6;
               si32(this.i9,mstate.esp);
               si32(this.i2,mstate.esp + 4);
               si32(this.i6,mstate.esp + 8);
               state = 7;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_ByteArray_readBytes]();
               return;
            case 7:
               this.i2 = mstate.eax;
               mstate.esp += 12;
               this.i2 = li32(this.i5);
               mstate.esp -= 4;
               this.i2 <<= 2;
               si32(this.i2,mstate.esp);
               state = 8;
               mstate.esp -= 4;
               FSM__Znwj.start();
               return;
            case 8:
               this.i2 = mstate.eax;
               mstate.esp += 4;
               si32(this.i2,this.i4);
               this.i6 = li32(this.i5);
               this.i8 = li32(this.i3);
               this.i9 = this.i8 * this.i6;
               mstate.esp -= 4;
               this.i10 = this.i9 * 28;
               si32(this.i10,mstate.esp);
               state = 9;
               mstate.esp -= 4;
               FSM__Znwj.start();
               return;
            case 9:
               this.i10 = mstate.eax;
               mstate.esp += 4;
               this.i11 = this.i10;
               if(this.i9 != 0)
               {
                  this.i9 = 0;
                  this.i6 *= this.i8;
                  this.i8 = this.i11;
                  do
                  {
                     this.i11 = 0;
                     si32(this.i11,this.i8 + 16);
                     si32(this.i11,this.i8 + 20);
                     this.i12 = 1;
                     si8(this.i12,this.i8 + 24);
                     si32(this.i11,this.i8);
                     si32(this.i11,this.i8 + 4);
                     si32(this.i11,this.i8 + 8);
                     si32(this.i11,this.i8 + 12);
                     this.i8 += 28;
                     this.i9 += 1;
                  }
                  while(this.i9 != this.i6);
               }
               si32(this.i10,this.i2);
               this.i2 = li32(this.i5);
               if(this.i2 != 0)
               {
                  this.i2 = 0;
                  this.i6 = this.i2;
                  do
                  {
                     this.i8 = li32(this.i3);
                     this.i8 *= this.i2;
                     this.i9 = li32(this.i4);
                     this.i10 = li32(this.i9);
                     this.i8 *= 28;
                     this.i9 += this.i6;
                     this.i8 = this.i10 + this.i8;
                     si32(this.i8,this.i9);
                     this.i8 = li32(this.i5);
                     this.i6 += 4;
                     this.i2 += 1;
                  }
                  while(this.i8 != this.i2);
                  this.i2 = this.i8;
               }
               if(this.i2 != 0)
               {
                  this.i2 = 0;
                  do
                  {
                     this.i6 = li32(this.i3);
                     if(this.i6 != 0)
                     {
                        this.i6 = 0;
                        this.i8 = this.i6;
                        do
                        {
                           this.i9 = li32(this.i5);
                           this.i9 *= this.i6;
                           this.i10 = li32(this.i7);
                           this.i9 += this.i2;
                           this.i11 = li32(this.i4);
                           this.i12 = this.i2 << 2;
                           this.i11 += this.i12;
                           this.i9 = this.i10 + this.i9;
                           this.i10 = li32(this.i11);
                           this.i9 = li8(this.i9);
                           this.i10 += this.i8;
                           si8(this.i9,this.i10 + 24);
                           this.i9 = li32(this.i4);
                           this.i9 += this.i12;
                           this.i9 = li32(this.i9);
                           this.i9 += this.i8;
                           si32(this.i2,this.i9 + 16);
                           this.i9 = li32(this.i4);
                           this.i9 += this.i12;
                           this.i9 = li32(this.i9);
                           this.i9 += this.i8;
                           si32(this.i6,this.i9 + 20);
                           this.i9 = li32(this.i3);
                           this.i8 += 28;
                           this.i6 += 1;
                        }
                        while(this.i9 != this.i6);
                     }
                     this.i6 = li32(this.i5);
                     this.i2 += 1;
                  }
                  while(this.i6 != this.i2);
               }
               if(this.i1 != 0)
               {
                  this.i2 = li32(this.i7);
                  if(this.i2 != 0)
                  {
                     this.i3 = 0;
                     mstate.esp -= 8;
                     si32(this.i2,mstate.esp);
                     si32(this.i3,mstate.esp + 4);
                     state = 10;
                     mstate.esp -= 4;
                     FSM_pubrealloc.start();
                     return;
                  }
                  addr09e9:
                  if(this.i1 != 0)
                  {
                     this.i2 = 0;
                     mstate.esp -= 8;
                     si32(this.i1,mstate.esp);
                     si32(this.i2,mstate.esp + 4);
                     state = 11;
                     mstate.esp -= 4;
                     FSM_pubrealloc.start();
                     return;
                  }
               }
               this.i1 = 0;
               si32(this.i0,cmodule.find._as_map);
               this.i0 = li32(mstate.ebp + -4);
               mstate.esp -= 4;
               si32(this.i0,mstate.esp);
               state = 13;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Release]();
               return;
            case 10:
               this.i2 = mstate.eax;
               mstate.esp += 8;
               §§goto(addr09e9);
            case 11:
               this.i1 = mstate.eax;
               mstate.esp += 8;
               si32(this.i0,cmodule.find._as_map);
               this.i0 = li32(mstate.ebp + -4);
               mstate.esp -= 4;
               si32(this.i0,mstate.esp);
               state = 12;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Release]();
               return;
            case 12:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i2,mstate.esp);
               break;
            case 13:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i1,mstate.esp);
               break;
            case 14:
               this.i0 = mstate.eax;
               mstate.esp += 4;
               mstate.eax = this.i0;
               mstate.esp = mstate.ebp;
               mstate.ebp = li32(mstate.esp);
               mstate.esp += 4;
               mstate.esp += 4;
               mstate.gworker = caller;
               return;
            default:
               throw "Invalid state in __Z4initPvP8_AS3_Val";
         }
         state = 14;
         mstate.esp -= 4;
         mstate.funcs[cmodule.find._AS3_Int]();
      }
   }
}

