package com.gfp.core.encrypt
{
   import com.gfp.core.utils.TickManager;
   
   public class AutoHideInt extends HideInt
   {
      
      public function AutoHideInt(param1:int, param2:int = 600000)
      {
         super(param1);
         TickManager.instance.addRender(this.onTick,param2);
      }
      
      private function onTick() : void
      {
         setValue(_originalValue);
      }
      
      public function destroy() : void
      {
         TickManager.instance.removeRender(this.onTick);
      }
   }
}

