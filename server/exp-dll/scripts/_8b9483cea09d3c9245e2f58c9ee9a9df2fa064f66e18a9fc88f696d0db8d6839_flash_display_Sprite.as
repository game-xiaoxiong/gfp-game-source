package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _8b9483cea09d3c9245e2f58c9ee9a9df2fa064f66e18a9fc88f696d0db8d6839_flash_display_Sprite extends Sprite
   {
      
      public function _8b9483cea09d3c9245e2f58c9ee9a9df2fa064f66e18a9fc88f696d0db8d6839_flash_display_Sprite()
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

