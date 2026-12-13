package cmodule.find
{
   import flash.display.Sprite;
   
   public class ConSprite extends Sprite
   {
      
      private var runner:CRunner = new CRunner();
      
      public function ConSprite()
      {
         super();
         if(cmodule.find.gsprite)
         {
            cmodule.find.log(1,"More than one sprite!");
         }
         cmodule.find.gsprite = this;
         this.runner.startSystem();
      }
   }
}

