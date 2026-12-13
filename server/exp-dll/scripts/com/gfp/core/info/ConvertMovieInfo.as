package com.gfp.core.info
{
   import org.taomee.player.data.FrameInfo;
   
   public class ConvertMovieInfo
   {
      
      public var id:String;
      
      public var data:Vector.<FrameInfo>;
      
      public var isComplete:Boolean = false;
      
      public var totalFrame:int;
      
      public function ConvertMovieInfo()
      {
         super();
      }
      
      public function destory() : void
      {
         var _loc1_:FrameInfo = null;
         if(this.data)
         {
            for each(_loc1_ in this.data)
            {
               if(_loc1_.data)
               {
                  _loc1_.data.dispose();
                  _loc1_.data = null;
               }
               _loc1_ = null;
            }
         }
         this.data = null;
      }
   }
}

