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
   
   public final class FSM__start extends Machine
   {
      
      public static const intRegCount:int = 9;
      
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
      
      public function FSM__start()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__start = null;
         _loc1_ = new FSM__start();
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
               this.i1 = li32(this.i0);
               this.i2 = this.i1 << 2;
               this.i2 += this.i0;
               this.i2 += 8;
               si32(this.i2,cmodule.find._environ);
               if(this.i1 >= 1)
               {
                  this.i0 = li32(this.i0 + 4);
                  this.i1 = this.i0;
                  if(this.i0 != 0)
                  {
                     si32(this.i1,cmodule.find.___progname);
                     this.i2 = li8(this.i1);
                     if(this.i2 != 0)
                     {
                        do
                        {
                           this.i2 = li8(this.i0);
                           if(this.i2 == 47)
                           {
                              this.i1 = this.i0 + 1;
                           }
                           this.i2 = li8(this.i0 + 1);
                           this.i0 += 1;
                        }
                        while(this.i2 != 0);
                        si32(this.i1,cmodule.find.___progname);
                     }
                  }
               }
               this.i2 = 0;
               mstate.esp -= 4;
               si32(this.i2,mstate.esp);
               state = 1;
               mstate.esp -= 4;
               FSM_atexit.start();
               return;
            case 1:
               mstate.esp += 4;
               mstate.esp -= 4;
               this.i0 = cmodule.find.__fini;
               si32(this.i0,mstate.esp);
               state = 2;
               mstate.esp -= 4;
               FSM_atexit.start();
               return;
            case 2:
               mstate.esp += 4;
               this.i0 = cmodule.find.__2E_str1;
               this.i1 = 4;
               this.i3 = 1;
               cmodule.find.log(this.i1,mstate.gworker.stringFromPtr(this.i0));
               si8(this.i3,cmodule.find.___mb_cur_max_2E_b);
               mstate.esp -= 8;
               this.i0 = cmodule.find.__Z4initPvP8_AS3_Val;
               si32(this.i2,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               state = 3;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Function]();
               return;
            case 3:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               mstate.esp -= 8;
               this.i1 = cmodule.find.__Z4findPvP8_AS3_Val;
               si32(this.i2,mstate.esp);
               si32(this.i1,mstate.esp + 4);
               state = 4;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Function]();
               return;
            case 4:
               this.i1 = mstate.eax;
               mstate.esp += 8;
               mstate.esp -= 8;
               this.i4 = cmodule.find.__Z5ClosePvP8_AS3_Val;
               si32(this.i2,mstate.esp);
               si32(this.i4,mstate.esp + 4);
               state = 5;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Function]();
               return;
            case 5:
               this.i4 = mstate.eax;
               mstate.esp += 8;
               mstate.esp -= 8;
               this.i5 = cmodule.find.__Z9getMaxTryPvP8_AS3_Val;
               si32(this.i2,mstate.esp);
               si32(this.i5,mstate.esp + 4);
               state = 6;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Function]();
               return;
            case 6:
               this.i5 = mstate.eax;
               mstate.esp += 8;
               mstate.esp -= 8;
               this.i6 = cmodule.find.__Z9setMaxTryPvP8_AS3_Val;
               si32(this.i2,mstate.esp);
               si32(this.i6,mstate.esp + 4);
               state = 7;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Function]();
               return;
            case 7:
               this.i6 = mstate.eax;
               mstate.esp += 8;
               mstate.esp -= 8;
               this.i7 = cmodule.find.__2E_str1213;
               si32(this.i7,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               state = 8;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Object]();
               return;
            case 8:
               this.i7 = mstate.eax;
               mstate.esp += 8;
               mstate.esp -= 12;
               this.i8 = cmodule.find.__2E_str2214;
               si32(this.i7,mstate.esp);
               si32(this.i8,mstate.esp + 4);
               si32(this.i1,mstate.esp + 8);
               state = 9;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_SetS]();
               return;
            case 9:
               this.i8 = mstate.eax;
               mstate.esp += 12;
               mstate.esp -= 12;
               this.i8 = cmodule.find.__2E_str3215;
               si32(this.i7,mstate.esp);
               si32(this.i8,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               state = 10;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_SetS]();
               return;
            case 10:
               this.i8 = mstate.eax;
               mstate.esp += 12;
               mstate.esp -= 12;
               this.i8 = cmodule.find.__2E_str4216;
               si32(this.i7,mstate.esp);
               si32(this.i8,mstate.esp + 4);
               si32(this.i6,mstate.esp + 8);
               state = 11;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_SetS]();
               return;
            case 11:
               this.i8 = mstate.eax;
               mstate.esp += 12;
               mstate.esp -= 12;
               this.i8 = cmodule.find.__2E_str5217;
               si32(this.i7,mstate.esp);
               si32(this.i8,mstate.esp + 4);
               si32(this.i5,mstate.esp + 8);
               state = 12;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_SetS]();
               return;
            case 12:
               this.i8 = mstate.eax;
               mstate.esp += 12;
               mstate.esp -= 4;
               si32(this.i0,mstate.esp);
               state = 13;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Release]();
               return;
            case 13:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i1,mstate.esp);
               state = 14;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Release]();
               return;
            case 14:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i4,mstate.esp);
               state = 15;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Release]();
               return;
            case 15:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i6,mstate.esp);
               state = 16;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Release]();
               return;
            case 16:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i5,mstate.esp);
               state = 17;
               mstate.esp -= 4;
               mstate.funcs[cmodule.find._AS3_Release]();
               return;
            case 17:
               mstate.esp += 4;
               this.i0 = this.i3;
               this.i1 = this.i7;
               state = 18;
               break;
            case 18:
               break;
            case 19:
               mstate.esp += 4;
            default:
               throw "Invalid state in __start";
         }
         if(this.i0)
         {
            this.i0 = 0;
            throw new AlchemyLibInit(this.i1);
         }
         mstate.esp -= 4;
         si32(this.i2,mstate.esp);
         state = 19;
         mstate.esp -= 4;
         FSM_exit.start();
      }
   }
}

