package org.taomee.text
{
   import flash.text.engine.TextBlock;
   import flash.text.engine.TextLine;
   
   public class Paragraph
   {
      
      public var text:String;
      
      public var textLines:Vector.<TextLine>;
      
      public var textBlock:TextBlock;
      
      public function Paragraph()
      {
         super();
      }
      
      public function dispose() : void
      {
         var _loc1_:TextLine = null;
         this.textBlock = null;
         if(this.textLines != null)
         {
            for each(_loc1_ in this.textLines)
            {
               if(_loc1_.parent != null)
               {
                  _loc1_.parent.removeChild(_loc1_);
               }
            }
         }
         this.textLines = null;
      }
   }
}

