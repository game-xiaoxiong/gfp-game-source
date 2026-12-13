package com.gfp.core.cache
{
   import com.gfp.core.utils.ByteArrayUtil;
   import flash.utils.ByteArray;
   
   public class SharedObjectCacheObj
   {
      
      public var nativeObj:Object;
      
      private var _uncompressObj:ByteArray;
      
      public var url:String;
      
      public function SharedObjectCacheObj(param1:String, param2:Object)
      {
         super();
         this.url = param1;
         this.nativeObj = param2;
      }
      
      public function get uncompressObj() : ByteArray
      {
         if(this.nativeObj is ByteArray)
         {
            if(this._uncompressObj == null)
            {
               this._uncompressObj = ByteArrayUtil.clone(this.nativeObj as ByteArray);
               this._uncompressObj.uncompress();
            }
         }
         return this._uncompressObj;
      }
   }
}

