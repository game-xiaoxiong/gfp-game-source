package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _b966b60296686f818b2fc6d7a585fcd3b6ff380b7e04b31ac792e731a8336259_flash_display_Sprite extends Sprite
   {
      
      public function _b966b60296686f818b2fc6d7a585fcd3b6ff380b7e04b31ac792e731a8336259_flash_display_Sprite()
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

