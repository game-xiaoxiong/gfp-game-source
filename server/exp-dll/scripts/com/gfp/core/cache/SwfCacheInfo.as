package com.gfp.core.cache
{
   import com.gfp.core.manager.ConvertMovieClipManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   
   public class SwfCacheInfo
   {
      
      public var url:String;
      
      public var name:String;
      
      public var data:*;
      
      public function SwfCacheInfo()
      {
         super();
      }
      
      public function destroy() : void
      {
         if(this.data is BitmapData)
         {
            BitmapData(this.data).dispose();
         }
         this.data = null;
      }
      
      public function toSwfInfo() : SwfInfo
      {
         var _loc1_:SwfInfo = new SwfInfo();
         _loc1_.url = this.url;
         _loc1_.name = this.name;
         if(this.data is BitmapData)
         {
            _loc1_.content = new Bitmap(this.data as BitmapData);
         }
         else if(this.data is Class)
         {
            if(!ConvertMovieClipManager.getInstance().isIdExsit(this.url))
            {
               _loc1_.content = new this.data();
            }
         }
         return _loc1_;
      }
   }
}

