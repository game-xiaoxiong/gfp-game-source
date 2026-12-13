package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _c13a36cc249b96ec1b2c923f603069804073b0e34babe27ccf87aa0ec8ebbfea_flash_display_Sprite extends Sprite
   {
      
      public function _c13a36cc249b96ec1b2c923f603069804073b0e34babe27ccf87aa0ec8ebbfea_flash_display_Sprite()
      {
         super();
      }
      
      public function allowDomainInRSL(... rest) : void
      {
         Security.allowDomain.apply(null,rest);
      }
      
      public function allowInsecureDomainInRSL(... rest) : void
      {
         Security.allowInsecureDomain.apply(null,rest);
      }
   }
}

