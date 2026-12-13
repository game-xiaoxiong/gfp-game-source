package
{
   import flash.display.Sprite;
   import flash.system.Security;
   
   public class _3b7b4da402f9611fbb0937e91ce860537d39428361c3dab20b9424870cf72de2_flash_display_Sprite extends Sprite
   {
      
      public function _3b7b4da402f9611fbb0937e91ce860537d39428361c3dab20b9424870cf72de2_flash_display_Sprite()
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

