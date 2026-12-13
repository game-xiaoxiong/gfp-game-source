package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _85a3c820699dd2bb939ab15b6050840c617dc17d6649378f3803e638fb8909e5_flash_display_Sprite extends Sprite
   {
      
      public function _85a3c820699dd2bb939ab15b6050840c617dc17d6649378f3803e638fb8909e5_flash_display_Sprite()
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

