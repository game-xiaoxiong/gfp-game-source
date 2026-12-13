package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _e57b4add3b5c2584fcf3149c0097ad6bf48132d3ed6ac460c4ade8876d4d1807_flash_display_Sprite extends Sprite
   {
      
      public function _e57b4add3b5c2584fcf3149c0097ad6bf48132d3ed6ac460c4ade8876d4d1807_flash_display_Sprite()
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

