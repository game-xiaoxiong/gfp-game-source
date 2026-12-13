package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _93c25fb76182d50b3281e2cf910ab38779110b4232e0de74066805b5ff81bdcf_flash_display_Sprite extends Sprite
   {
      
      public function _93c25fb76182d50b3281e2cf910ab38779110b4232e0de74066805b5ff81bdcf_flash_display_Sprite()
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

