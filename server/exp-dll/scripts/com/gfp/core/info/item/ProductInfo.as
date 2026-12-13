package com.gfp.core.info.item
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.manager.ActivityExchangeTimesManager;
   
   public class ProductInfo extends ExtraCareerInfo
   {
      
      private static const ID:int = 300000;
      
      public var methodID:uint;
      
      public var itemID:uint;
      
      public var coins:uint;
      
      public var list:Array;
      
      public var level:uint;
      
      public var roleType:uint;
      
      public var turnType:int;
      
      public var unlockItemID:int;
      
      public var unlockSwapID:int;
      
      public var commonShow:Boolean;
      
      public function ProductInfo(param1:XML)
      {
         var _loc2_:SingleItemInfo = null;
         var _loc3_:SingleItemInfo = null;
         var _loc5_:int = 0;
         var _loc6_:XML = null;
         var _loc7_:XMLList = null;
         var _loc8_:XML = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         super();
         this.methodID = uint(param1.@MethodID);
         id = this.methodID;
         this.itemID = uint(XML(param1.OutItem[0]).@ID);
         outId = this.itemID;
         this.coins = uint(param1.@Coins);
         addExp = uint(param1.@SecondProExp);
         useLv = ItemXMLInfo.getUserLevel(this.itemID);
         energy = uint(param1.@NeedVitality);
         this.level = uint(param1.@NeedSecondProLv);
         this.unlockItemID = uint(param1.@HideItemId);
         this.unlockSwapID = uint(param1.@HideSwapId);
         needLv = this.level;
         name = String(param1.@Name);
         this.roleType = uint(param1.@RoleType);
         subCareerType = uint(param1.@Profession);
         this.commonShow = uint(param1.@CommonShow) == 0;
         this.turnType = this.methodID > ID ? 1 : 0;
         levelLimit = uint(param1.@LevelLimit);
         this.list = new Array();
         productList = new Array();
         var _loc4_:XMLList = param1.InItem;
         for each(_loc6_ in _loc4_)
         {
            _loc2_ = new SingleItemInfo();
            _loc2_.itemID = uint(_loc6_.@ID);
            _loc2_.itemNum = uint(_loc6_.@Cnt);
            this.list.push(_loc2_);
         }
         _loc7_ = param1.OutItem;
         productRatio = new Vector.<SingleItemInfo>();
         for each(_loc8_ in _loc7_)
         {
            _loc2_ = new SingleItemInfo();
            _loc2_.itemID = uint(_loc8_.@ID);
            _loc3_ = new SingleItemInfo();
            _loc3_.itemID = uint(_loc8_.@ID);
            _loc3_.itemNum = uint(_loc8_.@Odds);
            productRatio.push(_loc3_);
            productList.push(_loc2_);
         }
         _loc9_ = int(productRatio.length);
         if(_loc9_ > 2)
         {
            productRatio.sort(this.sortRatio);
            _loc10_ = 100;
            _loc5_ = 0;
            while(_loc5_ < _loc9_)
            {
               if(_loc5_ == 0)
               {
                  productRatio[_loc5_].itemNum += 3;
                  _loc11_ = int(productRatio[_loc5_].itemNum);
               }
               else if(_loc5_ == 1)
               {
                  productRatio[_loc5_].itemNum += 5;
                  _loc12_ = int(productRatio[_loc5_].itemNum);
               }
               else
               {
                  productRatio[_loc5_].itemNum = _loc10_ - _loc11_ - _loc12_;
               }
               _loc5_++;
            }
         }
         materialList = this.list;
      }
      
      public function isUnlocked() : Boolean
      {
         return this.unlockSwapID == 0 || Boolean(ActivityExchangeTimesManager.getTimes(this.unlockSwapID));
      }
      
      private function sortRatio(param1:SingleItemInfo, param2:SingleItemInfo) : Number
      {
         if(ItemXMLInfo.getQualityLevel(param1.itemID) > ItemXMLInfo.getQualityLevel(param2.itemID))
         {
            return -1;
         }
         return 1;
      }
   }
}

