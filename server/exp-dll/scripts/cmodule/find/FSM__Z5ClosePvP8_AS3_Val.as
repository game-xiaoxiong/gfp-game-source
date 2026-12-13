package cmodule.find
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   import flash.display.*;
   import flash.events.*;
   import flash.net.*;
   import flash.system.*;
   import flash.text.*;
   import flash.utils.*;
   
   public final class FSM__Z5ClosePvP8_AS3_Val extends Machine
   {
      
      public static const intRegCount:int = 5;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public var i4:int;
      
      public function FSM__Z5ClosePvP8_AS3_Val()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__Z5ClosePvP8_AS3_Val = null;
         _loc1_ = new FSM__Z5ClosePvP8_AS3_Val();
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
               this.i0 = li32(cmodule.find._as_map);
               if(this.i0 == 0)
               {
                  break;
               }
               this.i1 = li32(this.i0 + 32);
               this.i2 = this.i0 + 32;
               if(this.i1 != 0)
               {
                  this.i1 = li32(this.i1);
                  if(this.i1 != 0)
                  {
                     this.i3 = 0;
                     mstate.esp -= 8;
                     si32(this.i1,mstate.esp);
                     si32(this.i3,mstate.esp + 4);
                     state = 1;
                     mstate.esp -= 4;
                     FSM_pubrealloc.start();
                     return;
                  }
                  addr0108:
                  this.i1 = li32(this.i2);
                  if(this.i1 != 0)
                  {
                     this.i2 = 0;
                     mstate.esp -= 8;
                     si32(this.i1,mstate.esp);
                     si32(this.i2,mstate.esp + 4);
                     state = 2;
                     mstate.esp -= 4;
                     FSM_pubrealloc.start();
                     return;
                  }
               }
               addr0183:
               this.i1 = li32(this.i0 + 44);
               if(this.i1 != 0)
               {
                  this.i2 = 0;
                  mstate.esp -= 8;
                  si32(this.i1,mstate.esp);
                  si32(this.i2,mstate.esp + 4);
                  state = 3;
                  mstate.esp -= 4;
                  FSM_pubrealloc.start();
                  return;
               }
               addr0201:
               this.i1 = li32(this.i0 + 16);
               this.i2 = this.i0 + 16;
               if(this.i2 != this.i1)
               {
                  this.i3 = li32(this.i1);
                  if(this.i1 == 0)
                  {
                     while(this.i2 != this.i3)
                     {
                        this.i1 = this.i3;
                        §§goto(addr022a);
                        addr022a:
                     }
                     addr02be:
                     if(this.i0 != 0)
                     {
                        this.i1 = 0;
                        mstate.esp -= 8;
                        si32(this.i0,mstate.esp);
                        si32(this.i1,mstate.esp + 4);
                        state = 5;
                        mstate.esp -= 4;
                        FSM_pubrealloc.start();
                        return;
                     }
                     break;
                     addr02a5:
                  }
                  this.i4 = 0;
                  mstate.esp -= 8;
                  si32(this.i1,mstate.esp);
                  si32(this.i4,mstate.esp + 4);
                  state = 4;
                  mstate.esp -= 4;
                  FSM_pubrealloc.start();
                  return;
               }
               §§goto(addr02be);
               break;
            case 1:
               this.i1 = mstate.eax;
               mstate.esp += 8;
               §§goto(addr0108);
            case 2:
               this.i1 = mstate.eax;
               mstate.esp += 8;
               §§goto(addr0183);
            case 3:
               this.i1 = mstate.eax;
               mstate.esp += 8;
               §§goto(addr0201);
            case 4:
               this.i1 = mstate.eax;
               mstate.esp += 8;
               §§goto(addr02a5);
            case 5:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               break;
            case 6:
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
               throw "Invalid state in __Z5ClosePvP8_AS3_Val";
         }
         this.i0 = 0;
         mstate.esp -= 4;
         si32(this.i0,mstate.esp);
         state = 6;
         mstate.esp -= 4;
         mstate.funcs[cmodule.find._AS3_Int]();
      }
   }
}

