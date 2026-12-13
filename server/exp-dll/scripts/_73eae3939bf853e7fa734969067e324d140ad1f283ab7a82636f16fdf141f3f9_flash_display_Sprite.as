package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _73eae3939bf853e7fa734969067e324d140ad1f283ab7a82636f16fdf141f3f9_flash_display_Sprite extends Sprite
   {
      
      public function _73eae3939bf853e7fa734969067e324d140ad1f283ab7a82636f16fdf141f3f9_flash_display_Sprite()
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

