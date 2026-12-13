package cmodule.find
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM___cxa_end_catch extends Machine
   {
      
      public static const intRegCount:int = 6;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public var i4:int;
      
      public var i5:int;
      
      public function FSM___cxa_end_catch()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM___cxa_end_catch = null;
         _loc1_ = new FSM___cxa_end_catch();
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
               mstate.esp -= 4;
               FSM___cxa_get_globals_fast.start();
               break;
            case 1:
               break;
            default:
               throw "Invalid state in ___cxa_end_catch";
         }
         this.i0 = mstate.eax;
         this.i1 = li32(this.i0);
         this.i2 = this.i0;
         if(this.i1 != 0)
         {
            this.i3 = li32(this.i1 + 48);
            this.i4 = li32(this.i1 + 52);
            this.i4 ^= 1196315971;
            this.i3 ^= 1126902528;
            this.i3 |= this.i4;
            if(this.i3 != 0)
            {
               this.i0 = 0;
               si32(this.i0,this.i2);
               this.i0 = cmodule.find.__2E_str96;
               this.i1 = 4;
               addr00f2:
               cmodule.find.log(this.i1,mstate.gworker.stringFromPtr(this.i0));
            }
            else
            {
               this.i3 = li32(this.i1 + 20);
               this.i4 = this.i1 + 20;
               while(true)
               {
                  if(this.i3 <= -1)
                  {
                     this.i3 += 1;
                     if(this.i3 == 0)
                     {
                        this.i5 = li32(this.i0 + 4);
                        this.i5 += 1;
                        si32(this.i5,this.i0 + 4);
                        this.i1 = li32(this.i1 + 16);
                        si32(this.i1,this.i2);
                        si32(this.i3,this.i4);
                        break;
                     }
                  }
                  else
                  {
                     this.i0 = this.i3 + -1;
                     if(this.i3 == 1)
                     {
                        this.i0 = cmodule.find.__2E_str96;
                        this.i3 = li32(this.i1 + 16);
                        si32(this.i3,this.i2);
                        this.i3 = 4;
                        this.i1 = this.i3;
                        §§goto(addr00f2);
                     }
                     else
                     {
                        if(this.i0 < 0)
                        {
                           state = 2;
                           mstate.esp -= 4;
                           FSM__ZSt9terminatev.start();
                           return;
                        }
                        this.i3 = this.i0;
                     }
                  }
                  this.i0 = this.i3;
                  si32(this.i0,this.i4);
                  break;
               }
            }
         }
         mstate.esp = mstate.ebp;
         mstate.ebp = li32(mstate.esp);
         mstate.esp += 4;
         mstate.esp += 4;
         mstate.gworker = caller;
      }
   }
}

