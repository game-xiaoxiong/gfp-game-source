package com.mmc.styles.mee.dot
{
   import com.mmc.styles.mee.BaseButtonStyle;
   
   public class TrackStyle extends BaseButtonStyle
   {
      
      public function TrackStyle()
      {
         super();
         setStyle("disabledSkin",ScrollBar_track_skin);
         setStyle("downSkin",ScrollBar_track_skin);
         setStyle("overSkin",ScrollBar_track_skin);
         setStyle("upSkin",ScrollBar_track_skin);
      }
   }
}

