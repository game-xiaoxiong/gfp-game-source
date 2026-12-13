package
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol428")]
   public dynamic class UI_BagPanel_VipMask extends MovieClip
   {
      
      public var goBtn:SimpleButton;
      
      public function UI_BagPanel_VipMask()
      {
         super();
         addFrameScript(0,this.frame1,1,this.frame2);
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         stop();
      }
   }
}

