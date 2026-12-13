package cmodule.find
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM___ucmpdi2 extends Machine
   {
      
      public function FSM___ucmpdi2()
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
         cmodule.find.mstate.esp -= 0;
         _loc1_ = li32(cmodule.find.mstate.ebp + 12);
         _loc2_ = li32(cmodule.find.mstate.ebp + 20);
         _loc3_ = li32(cmodule.find.mstate.ebp + 8);
         _loc4_ = li32(cmodule.find.mstate.ebp + 16);
         _loc5_ = _loc2_;
         _loc5_ = _loc1_;
         while(true)
         {
            if(uint(_loc1_) >= uint(_loc2_))
            {
               if(uint(_loc1_) > uint(_loc2_))
               {
                  _loc1_ = 2;
                  break;
               }
               _loc1_ = _loc4_;
               _loc2_ = _loc3_;
               if(uint(_loc3_) >= uint(_loc4_))
               {
                  _loc1_ = uint(_loc2_) > uint(_loc1_) ? 2 : 1;
                  break;
               }
            }
            _loc1_ = 0;
            break;
         }
         cmodule.find.mstate.eax = _loc1_;
         cmodule.find.mstate.esp = cmodule.find.mstate.ebp;
         cmodule.find.mstate.ebp = li32(cmodule.find.mstate.esp);
         cmodule.find.mstate.esp += 4;
         cmodule.find.mstate.esp += 4;
      }
   }
}

