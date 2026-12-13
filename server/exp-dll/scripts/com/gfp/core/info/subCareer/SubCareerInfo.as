package com.gfp.core.info.subCareer
{
   import flash.utils.IDataInput;
   
   public class SubCareerInfo
   {
      
      private var _levelExpArr:Array = [100,300,600,1000,1500,2100,2800];
      
      private var _levelExpComposeArr:Array = [100,300,600,1000,1500,2100,2800];
      
      public var type:uint;
      
      private var _exp:uint;
      
      public var level:uint = 1;
      
      public function SubCareerInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.type = param1.readUnsignedInt();
            this.exp = param1.readUnsignedInt();
            this.level = this.calculateLevel(this._exp);
         }
      }
      
      public function set exp(param1:uint) : void
      {
         this._exp = param1;
         if(this.type == SubCareerType.TYPE_PHARM)
         {
            if(param1 >= 2800)
            {
               this._exp = 2799;
            }
         }
         else if(this.type == SubCareerType.TYPE_COMPOSE)
         {
            if(param1 >= 2800)
            {
               this._exp = 2799;
            }
         }
         this.level = this.calculateLevel(this._exp);
      }
      
      public function get exp() : uint
      {
         return this._exp;
      }
      
      private function calculateLevel(param1:int) : int
      {
         var _loc2_:Array = [];
         if(this.type == SubCareerType.TYPE_PHARM)
         {
            _loc2_ = this._levelExpArr;
         }
         else if(this.type == SubCareerType.TYPE_COMPOSE)
         {
            _loc2_ = this._levelExpComposeArr;
         }
         else if(this.type == SubCareerType.TYPE_NEW_COMPOSE)
         {
            _loc2_ = this._levelExpComposeArr;
         }
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:* = int(_loc3_ - 1);
         while(_loc4_ >= 0)
         {
            if(_loc2_[_loc4_] <= param1)
            {
               return _loc4_ + 2;
            }
            _loc4_--;
         }
         return 1;
      }
   }
}

