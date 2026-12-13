package cmodule.find
{
   public function vgl_keych() : int
   {
      if(cmodule.find.vglKeys.length)
      {
         return cmodule.find.vglKeys.shift();
      }
      return 0;
   }
}

