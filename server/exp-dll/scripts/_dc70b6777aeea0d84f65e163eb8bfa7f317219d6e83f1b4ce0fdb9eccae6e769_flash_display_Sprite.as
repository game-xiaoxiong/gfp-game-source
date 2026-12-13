package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _dc70b6777aeea0d84f65e163eb8bfa7f317219d6e83f1b4ce0fdb9eccae6e769_flash_display_Sprite extends Sprite
   {
      
      public function _dc70b6777aeea0d84f65e163eb8bfa7f317219d6e83f1b4ce0fdb9eccae6e769_flash_display_Sprite()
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

