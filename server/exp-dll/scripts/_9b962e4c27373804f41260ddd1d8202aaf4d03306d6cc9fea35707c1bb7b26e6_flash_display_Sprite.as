package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _9b962e4c27373804f41260ddd1d8202aaf4d03306d6cc9fea35707c1bb7b26e6_flash_display_Sprite extends Sprite
   {
      
      public function _9b962e4c27373804f41260ddd1d8202aaf4d03306d6cc9fea35707c1bb7b26e6_flash_display_Sprite()
      {
         super();
      }
      
      public function allowDomainInRSL(... rest) : void
      {
         Security.allowDomain(rest);
      }
      
      public function allowInsecureDomainInRSL(... rest) : void
      {
         Security.allowInsecureDomain(rest);
      }
   }
}

