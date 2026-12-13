package cmodule.find
{
   public function memcpy(param1:int, param2:int, param3:int) : int
   {
      if(param3)
      {
         cmodule.find.gstate.ds.position = param1;
         cmodule.find.gstate.ds.writeBytes(cmodule.find.gstate.ds,param2,param3);
      }
      return param1;
   }
}

