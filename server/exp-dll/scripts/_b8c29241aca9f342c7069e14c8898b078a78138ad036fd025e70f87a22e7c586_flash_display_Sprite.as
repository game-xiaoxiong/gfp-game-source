package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _b8c29241aca9f342c7069e14c8898b078a78138ad036fd025e70f87a22e7c586_flash_display_Sprite extends Sprite
   {
      
      public function _b8c29241aca9f342c7069e14c8898b078a78138ad036fd025e70f87a22e7c586_flash_display_Sprite()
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

