package cmodule.find
{
   public function regPreStaticInit(param1:Function) : void
   {
      if(!cmodule.find.gpreStaticInits)
      {
         cmodule.find.gpreStaticInits = [];
      }
      cmodule.find.gpreStaticInits.push(param1);
   }
}

