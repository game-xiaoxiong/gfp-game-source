package cmodule.find
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM___umoddi3 extends Machine
   {
      
      public function FSM___umoddi3()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         cmodule.find.mstate.esp -= 4;
         si32(cmodule.find.mstate.ebp,cmodule.find.mstate.esp);
         cmodule.find.mstate.ebp = cmodule.find.mstate.esp;
         cmodule.find.mstate.esp -= 8;
         _loc1_ = cmodule.find.mstate.ebp + -8;
         cmodule.find.mstate.esp -= 20;
         _loc2_ = li32(cmodule.find.mstate.ebp + 8);
         _loc3_ = li32(cmodule.find.mstate.ebp + 12);
         _loc4_ = li32(cmodule.find.mstate.ebp + 16);
         _loc5_ = li32(cmodule.find.mstate.ebp + 20);
         si32(_loc2_,cmodule.find.mstate.esp);
         si32(_loc3_,cmodule.find.mstate.esp + 4);
         si32(_loc4_,cmodule.find.mstate.esp + 8);
         si32(_loc5_,cmodule.find.mstate.esp + 12);
         si32(_loc1_,cmodule.find.mstate.esp + 16);
         cmodule.find.mstate.esp -= 4;
         FSM___qdivrem.start();
         _loc1_ = int(cmodule.find.mstate.eax);
         _loc1_ = int(cmodule.find.mstate.edx);
         cmodule.find.mstate.esp += 20;
         _loc1_ = li32(cmodule.find.mstate.ebp + -8);
         _loc2_ = li32(cmodule.find.mstate.ebp + -4);
         cmodule.find.mstate.edx = _loc2_;
         cmodule.find.mstate.eax = _loc1_;
         cmodule.find.mstate.esp = cmodule.find.mstate.ebp;
         cmodule.find.mstate.ebp = li32(cmodule.find.mstate.esp);
         cmodule.find.mstate.esp += 4;
         cmodule.find.mstate.esp += 4;
      }
   }
}

