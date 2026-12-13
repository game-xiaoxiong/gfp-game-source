package cmodule.find
{
   public function vgl_unlock() : void
   {
      if(Boolean(cmodule.find.gvglbmd) && Boolean(cmodule.find.gvglpixels))
      {
         cmodule.find.gstate.ds.position = cmodule.find.gvglpixels;
         cmodule.find.gvglbmd.setPixels(cmodule.find.gvglbmd.rect,cmodule.find.gstate.ds);
      }
   }
}

