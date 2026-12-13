package cmodule.find
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM__ZNKSt9type_info11__do_upcastEPKN10__cxxabiv117__class_type_infoEPPv extends Machine
   {
      
      public function FSM__ZNKSt9type_info11__do_upcastEPKN10__cxxabiv117__class_type_infoEPPv()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:int = 0;
         cmodule.find.mstate.esp -= 4;
         si32(cmodule.find.mstate.ebp,cmodule.find.mstate.esp);
         cmodule.find.mstate.ebp = cmodule.find.mstate.esp;
         cmodule.find.mstate.esp -= 0;
         _loc1_ = 0;
         cmodule.find.mstate.eax = _loc1_;
         cmodule.find.mstate.esp = cmodule.find.mstate.ebp;
         cmodule.find.mstate.ebp = li32(cmodule.find.mstate.esp);
         cmodule.find.mstate.esp += 4;
         cmodule.find.mstate.esp += 4;
      }
   }
}

