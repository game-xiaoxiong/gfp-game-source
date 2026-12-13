package cmodule.find
{
   function AS3_UnregAbused_jmp_buf(param1:int) : void
   {
      cmodule.find.log(4,"unregAbused: " + param1);
      cmodule.find.log(1,"Can\'t UnregAbused -- abuse support disabled");
   }
}

