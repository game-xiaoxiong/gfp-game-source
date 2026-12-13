package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _25d8f19520f29e8aa6aae5d177d2ee4002ecae9f9bc336ed75252ac1d7098732_flash_display_Sprite extends Sprite
   {
      
      public function _25d8f19520f29e8aa6aae5d177d2ee4002ecae9f9bc336ed75252ac1d7098732_flash_display_Sprite()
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

