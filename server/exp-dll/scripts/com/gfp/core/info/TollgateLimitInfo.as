package com.gfp.core.info
{
   public class TollgateLimitInfo
   {
      
      public var id:uint;
      
      public var unlimiteItemArr:Array;
      
      public var mustUseItem:uint;
      
      public var diff:uint;
      
      public var beNotice:Boolean;
      
      public function TollgateLimitInfo()
      {
         super();
      }
      
      public function initForXml(param1:XML) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         this.id = uint(param1.@id);
         this.mustUseItem = uint(param1.@mustUseItem);
         var _loc2_:String = param1.@UnlimitidItem;
         if(Boolean(_loc2_) && _loc2_ != "")
         {
            this.unlimiteItemArr = [];
            _loc3_ = _loc2_.split("|");
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc5_ = _loc3_[_loc4_];
               this.unlimiteItemArr.push(_loc5_.split(","));
               _loc4_++;
            }
         }
         this.diff = uint(param1.@diff);
         this.beNotice = Boolean(uint(param1.@beNotice));
      }
   }
}

