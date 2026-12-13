package com.gfp.core.ui
{
   import com.gfp.core.info.UserInfo;
   import flash.display.MovieClip;
   
   public class Vip2016Icon extends VipIcon
   {
      
      private var _effect:MovieClip;
      
      public function Vip2016Icon(param1:UserInfo, param2:Boolean = true)
      {
         super(param1,param2);
         this._effect = _bg["effect"];
         this._effect.stop();
      }
      
      override protected function get vipBgLink() : String
      {
         return "UI_Vip_2016Year";
      }
      
      override protected function get yearVipBgLink() : String
      {
         return "UI_Vip_2016Year";
      }
      
      override public function setVisible(param1:Boolean) : void
      {
         super.setVisible(param1);
         if(param1)
         {
            this._effect.play();
         }
         else
         {
            this._effect.stop();
         }
      }
      
      override public function destroy() : void
      {
         this._effect.stop();
         super.destroy();
         this._effect = null;
      }
   }
}

