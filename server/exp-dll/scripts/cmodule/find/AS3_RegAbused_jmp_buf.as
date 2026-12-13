package cmodule.find
{
   function AS3_RegAbused_jmp_buf(param1:int) : void
   {
      cmodule.find.log(4,"regAbused: " + param1);
      cmodule.find.log(1,"Can\'t RegAbused -- abuse support disabled");
   }
}

