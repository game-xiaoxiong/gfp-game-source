package com.mmc.styles.mee
{
   public class TreeItemRendererStyle extends ItemRendererStyle
   {
      
      public function TreeItemRendererStyle()
      {
         super();
         setStyle("closedBranchIcon",TreeItemRenderer_closedBranchIcon);
         setStyle("openBranchIcon",TreeItemRenderer_openBranchIcon);
         setStyle("leafIcon",Tree_defaultLeafIcon);
         setStyle("nodeIndent",5);
         setStyle("leftMargin",5);
      }
   }
}

