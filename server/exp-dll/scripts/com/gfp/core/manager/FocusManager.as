package com.gfp.core.manager
{
   import com.gfp.core.controller.KeyController;
   import flash.display.InteractiveObject;
   import flash.system.IME;
   import flash.text.TextField;
   
   public class FocusManager
   {
      
      public function FocusManager()
      {
         super();
      }
      
      public static function setDefaultFocus() : void
      {
         setFocus(LayerManager.stage);
         IME.enabled = false;
      }
      
      public static function getFocus() : InteractiveObject
      {
         return LayerManager.stage.focus;
      }
      
      public static function setFocus(param1:InteractiveObject) : void
      {
         LayerManager.stage.focus = param1;
         if(param1 is TextField)
         {
            KeyController.instance.setIsTextFocus(true);
         }
         else
         {
            KeyController.instance.setIsTextFocus(false);
         }
      }
   }
}

