package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class MailEnclosureInfo
   {
      
      public var itemRewards:Array;
      
      public var equipRewards:Array;
      
      public var coin:uint;
      
      public var exp:uint;
      
      public var sp:uint;
      
      public function MailEnclosureInfo()
      {
         super();
      }
      
      public function readForLetter(param1:IDataInput) : void
      {
         var _loc2_:int = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         this.itemRewards = new Array();
         this.equipRewards = new Array();
         var _loc3_:uint = param1.readUnsignedInt();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc4_ = param1.readUnsignedInt();
            _loc5_ = param1.readUnsignedInt();
            if(_loc4_ == 1)
            {
               this.coin = _loc5_;
            }
            else if(_loc4_ == 2)
            {
               this.exp = _loc5_;
            }
            else if(_loc4_ == 3)
            {
               this.sp = _loc5_;
            }
            else if(_loc4_ != 5)
            {
               if(_loc4_ == 6)
               {
               }
            }
            this.itemRewards.push({
               "itemID":_loc4_,
               "itemCount":_loc5_
            });
            _loc2_++;
         }
         _loc3_ = param1.readUnsignedInt();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.equipRewards.push({"equipID":param1.readUnsignedInt()});
            _loc2_++;
         }
      }
      
      public function readForGet(param1:IDataInput) : void
      {
         var _loc2_:int = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         this.itemRewards = new Array();
         this.equipRewards = new Array();
         var _loc3_:uint = param1.readUnsignedInt();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _loc4_ = param1.readUnsignedInt();
            _loc5_ = param1.readUnsignedInt();
            if(_loc4_ == 1)
            {
               this.coin = _loc5_;
            }
            else if(_loc4_ == 2)
            {
               this.exp = _loc5_;
            }
            else if(_loc4_ == 3)
            {
               this.sp = _loc5_;
            }
            this.itemRewards.push({
               "itemID":_loc4_,
               "itemCount":_loc5_
            });
            _loc2_++;
         }
         _loc3_ = param1.readUnsignedInt();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            this.equipRewards.push({
               "onlyID":param1.readUnsignedInt(),
               "equipID":param1.readUnsignedInt(),
               "getTime":param1.readUnsignedInt(),
               "endTime":param1.readUnsignedInt()
            });
            _loc2_++;
         }
      }
   }
}

