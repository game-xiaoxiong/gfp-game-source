package cmodule.find
{
   public function unregFunc(param1:int) : void
   {
      if(param1 + 1 == cmodule.find.gstate.funcs.length)
      {
         cmodule.find.gstate.funcs.pop();
      }
   }
}

