package cmodule.find
{
   public function memset(param1:int, param2:int, param3:int) : int
   {
      var _loc4_:int = param2 | param2 << 8 | param2 << 16 | param2 << 24;
      cmodule.find.gstate.ds.position = param1;
      while(param3 >= 4)
      {
         cmodule.find.gstate.ds.writeUnsignedInt(_loc4_);
         param3 -= 4;
      }
      while(param3--)
      {
         cmodule.find.gstate.ds.writeByte(param2);
      }
      return param1;
   }
}

