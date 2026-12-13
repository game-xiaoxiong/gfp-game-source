package cmodule.find
{
   public function establishEnv() : void
   {
      var ns:Namespace = null;
      try
      {
         ns = new Namespace("avmplus");
         cmodule.find.gdomainClass = ns::["Domain"];
         cmodule.find.gshell = true;
      }
      catch(e:*)
      {
      }
      if(!cmodule.find.gdomainClass)
      {
         ns = new Namespace("flash.system");
         cmodule.find.gdomainClass = ns::["ApplicationDomain"];
      }
   }
}

