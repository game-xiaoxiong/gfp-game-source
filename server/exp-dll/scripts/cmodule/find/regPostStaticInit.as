package cmodule.find
{
   public function regPostStaticInit(param1:Function) : void
   {
      if(!cmodule.find.gpostStaticInits)
      {
         cmodule.find.gpostStaticInits = [];
      }
      cmodule.find.gpostStaticInits.push(param1);
   }
}

