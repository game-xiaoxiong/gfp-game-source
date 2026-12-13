package cmodule.find
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM__exit extends Machine
   {
      
      public function FSM__exit()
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
         _loc1_ = li32(cmodule.find.mstate.ebp + 8);
         throw new AlchemyExit(_loc1_);
      }
   }
}

