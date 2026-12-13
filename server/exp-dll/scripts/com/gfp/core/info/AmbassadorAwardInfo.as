package com.gfp.core.info
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.language.ModuleLanguageDefine;
   
   public class AmbassadorAwardInfo
   {
      
      public var id:int;
      
      public var exp:int;
      
      public var cash:int;
      
      public var needPeople:int;
      
      public var itemArr:Array;
      
      public var equiptArr:Array;
      
      public function AmbassadorAwardInfo(param1:XML)
      {
         var _loc4_:XML = null;
         var _loc5_:XMLList = null;
         var _loc6_:XML = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         super();
         this.itemArr = new Array();
         this.equiptArr = new Array();
         this.id = param1.@id;
         this.needPeople = param1.@needPeople;
         var _loc2_:XML = param1["award"][0];
         this.exp = _loc2_.@exp;
         this.cash = _loc2_.@cash;
         var _loc3_:XMLList = _loc2_.descendants("item");
         for each(_loc4_ in _loc3_)
         {
            _loc7_ = int(_loc4_.@id);
            _loc8_ = int(_loc4_.@num);
            this.itemArr.push({
               "id":_loc7_,
               "num":_loc8_
            });
         }
         _loc5_ = _loc2_.descendants("equipt");
         for each(_loc6_ in _loc5_)
         {
            this.equiptArr.push(_loc6_.id);
         }
      }
      
      public function getAlertStr() : String
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc1_:String = this.cash + ModuleLanguageDefine.COIN_STR + "\n" + this.exp + ModuleLanguageDefine.EXP_STR + "\n";
         for each(_loc2_ in this.itemArr)
         {
            _loc1_ += _loc2_["num"] + "个" + ItemXMLInfo.getName(_loc2_["id"]) + "\n";
         }
         for each(_loc3_ in this.equiptArr)
         {
            _loc1_ += "1个" + ItemXMLInfo.getName(_loc3_) + "\n";
         }
         return _loc1_ + "已放入你的背包";
      }
   }
}

