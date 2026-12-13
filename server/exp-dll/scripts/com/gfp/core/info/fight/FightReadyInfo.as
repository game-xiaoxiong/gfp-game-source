package com.gfp.core.info.fight
{
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import flash.utils.IDataInput;
   
   public class FightReadyInfo
   {
      
      private var _mapID:uint;
      
      private var _roles:Array;
      
      private var _ogres:Array;
      
      private var _mapOgreVec:Vector.<MapOgreListInfo>;
      
      public function FightReadyInfo(param1:IDataInput)
      {
         var _loc3_:UserInfo = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:KeyInfo = null;
         var _loc8_:uint = 0;
         var _loc9_:MapOgreListInfo = null;
         var _loc10_:uint = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:uint = 0;
         var _loc14_:int = 0;
         var _loc15_:uint = 0;
         var _loc16_:uint = 0;
         var _loc17_:int = 0;
         var _loc18_:SingleEquipInfo = null;
         var _loc19_:MapOgreListInfo = null;
         var _loc20_:int = 0;
         super();
         this._roles = [];
         this._ogres = [];
         this._mapOgreVec = new Vector.<MapOgreListInfo>();
         this._mapID = param1.readUnsignedInt();
         var _loc2_:int = int(param1.readUnsignedInt());
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = new UserInfo();
            _loc3_.roleType = param1.readUnsignedInt();
            _loc3_.userID = param1.readUnsignedInt();
            _loc3_.createTime = param1.readUnsignedInt();
            _loc3_.nick = param1.readUTFBytes(16);
            _loc3_.lv = param1.readShort();
            _loc3_.countryId = param1.readUnsignedInt() - 1;
            _loc10_ = param1.readUnsignedInt();
            _loc3_.isAdvanced = _loc10_ >= 1;
            _loc3_.isCanChangeCloth = param1.readUnsignedInt() > 0;
            _loc3_.isSuperAdvc = _loc10_ >= 2;
            _loc11_ = int(param1.readUnsignedInt());
            _loc3_.isTurnBack = _loc11_ > 0;
            _loc3_.secondTurnBackType = _loc11_ - 1;
            _loc3_.troop = param1.readUnsignedByte();
            _loc12_ = int(_loc3_.troop);
            _loc3_.taskTeamFightItemID = param1.readUnsignedInt();
            _loc5_ = int(param1.readUnsignedInt());
            _loc3_.skills = new Vector.<KeyInfo>(_loc5_,true);
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc7_ = new KeyInfo();
               _loc7_.dataID = param1.readUnsignedInt();
               _loc7_.lv = param1.readUnsignedInt();
               _loc3_.skills[_loc6_] = _loc7_;
               _loc6_++;
            }
            _loc13_ = param1.readUnsignedInt();
            _loc14_ = 0;
            while(_loc14_ < _loc13_)
            {
               _loc18_ = new SingleEquipInfo();
               _loc18_.itemID = param1.readUnsignedInt();
               _loc3_.clothes.push(_loc18_);
               _loc14_++;
            }
            _loc15_ = param1.readUnsignedInt();
            _loc6_ = 0;
            while(_loc6_ < _loc15_)
            {
               _loc18_ = new SingleEquipInfo();
               _loc18_.itemID = param1.readUnsignedInt();
               _loc3_.fashionClothes.push(_loc18_);
               _loc6_++;
            }
            this._roles.push(_loc3_);
            _loc16_ = param1.readUnsignedInt();
            _loc17_ = 0;
            while(_loc17_ < _loc16_)
            {
               _loc3_ = new UserInfo();
               _loc3_.roleType = param1.readUnsignedInt();
               _loc5_ = int(param1.readUnsignedInt());
               _loc3_.skills = new Vector.<KeyInfo>(_loc5_,true);
               _loc6_ = 0;
               while(_loc6_ < _loc5_)
               {
                  _loc7_ = new KeyInfo();
                  _loc7_.dataID = param1.readUnsignedInt();
                  _loc7_.lv = param1.readUnsignedInt();
                  _loc3_.skills[_loc6_] = _loc7_;
                  _loc6_++;
               }
               _loc3_.troop = _loc12_;
               this._ogres.push(_loc3_);
               _loc17_++;
            }
            _loc4_++;
         }
         _loc2_ = int(param1.readUnsignedInt());
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc19_ = new MapOgreListInfo(param1.readUnsignedInt());
            _loc8_ = param1.readUnsignedInt();
            _loc20_ = 0;
            while(_loc20_ < _loc8_)
            {
               _loc3_ = new UserInfo();
               _loc3_.roleType = param1.readUnsignedInt();
               _loc3_.nick = param1.readUTFBytes(16);
               _loc5_ = int(param1.readUnsignedInt());
               _loc3_.skills = new Vector.<KeyInfo>(_loc5_,true);
               _loc6_ = 0;
               while(_loc6_ < _loc5_)
               {
                  _loc7_ = new KeyInfo();
                  _loc7_.dataID = param1.readUnsignedInt();
                  _loc7_.lv = param1.readUnsignedInt();
                  _loc3_.skills[_loc6_] = _loc7_;
                  _loc6_++;
               }
               _loc19_.addOgre(_loc3_);
               _loc20_++;
            }
            this._mapOgreVec.push(_loc19_);
            _loc4_++;
         }
         for each(_loc9_ in this._mapOgreVec)
         {
            for each(_loc3_ in _loc9_.ogreList)
            {
               this._ogres.push(_loc3_);
            }
         }
      }
      
      private function getOgerInfo(param1:uint) : UserInfo
      {
         var _loc2_:UserInfo = null;
         for each(_loc2_ in this._ogres)
         {
            if(_loc2_.roleType == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getMapOgreList(param1:uint) : MapOgreListInfo
      {
         var _loc2_:MapOgreListInfo = null;
         for each(_loc2_ in this._mapOgreVec)
         {
            if(_loc2_.mapId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getPlayerInfo(param1:uint) : UserInfo
      {
         var _loc2_:UserInfo = null;
         for each(_loc2_ in this._roles)
         {
            if(_loc2_.userID == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get mapOgreVec() : Vector.<MapOgreListInfo>
      {
         return this._mapOgreVec;
      }
      
      public function destroy() : void
      {
         this._roles = null;
         this._ogres = null;
      }
      
      public function get mapID() : uint
      {
         return this._mapID;
      }
      
      public function get roles() : Array
      {
         return this._roles;
      }
      
      public function get ogres() : Array
      {
         return this._ogres;
      }
   }
}

