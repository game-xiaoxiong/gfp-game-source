package com.gfp.core.info
{
   public class SuitInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var vipOnly:Boolean;
      
      public var cloths:Vector.<int>;
      
      public var subSuitInfos:Vector.<SubSuitInfo>;
      
      public function SuitInfo(param1:XML)
      {
         var _loc6_:XML = null;
         var _loc7_:SubSuitInfo = null;
         super();
         this.id = int(param1.@ID);
         this.name = param1.@Name.toString();
         this.vipOnly = Boolean(param1.@VipOnly);
         this.cloths = new Vector.<int>();
         var _loc2_:Array = param1.@Cloths.toString().split(",");
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            this.cloths.push(int(_loc2_[_loc4_]));
            _loc4_++;
         }
         this.subSuitInfos = new Vector.<SubSuitInfo>();
         var _loc5_:XMLList = param1.elements("Step");
         for each(_loc6_ in _loc5_)
         {
            _loc7_ = new SubSuitInfo(_loc6_);
            this.subSuitInfos.push(_loc7_);
         }
      }
   }
}

