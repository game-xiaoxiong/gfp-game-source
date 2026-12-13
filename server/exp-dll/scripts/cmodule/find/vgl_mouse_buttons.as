package cmodule.find
{
   import flash.display.Stage;
   import flash.events.MouseEvent;
   
   function vgl_mouse_buttons() : int
   {
      var stage:Stage = null;
      if(cmodule.find.vglMouseFirst)
      {
         stage = cmodule.find.gsprite.stage;
         stage.addEventListener(MouseEvent.MOUSE_DOWN,function(param1:MouseEvent):*
         {
            cmodule.find.vglMouseButtons = 1;
         });
         stage.addEventListener(MouseEvent.MOUSE_UP,function(param1:MouseEvent):*
         {
            cmodule.find.vglMouseButtons = 0;
         });
         cmodule.find.vglMouseFirst = false;
      }
      return cmodule.find.vglMouseButtons;
   }
}

