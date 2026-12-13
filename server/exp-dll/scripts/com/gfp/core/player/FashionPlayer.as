package com.gfp.core.player
{
   import com.gfp.core.Constant;
   import com.gfp.core.config.xml.PlayerOrgeXMLInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.utils.EquipPart;
   
   public class FashionPlayer extends MultiEquipPlayer
   {
      
      private const PLAYER_MAX_NUM:uint = 16;
      
      private var _turnBackPlayerPartList:Array = [EquipPart.FASHION_WING,EquipPart.FASHION_WEAPON,EquipPart.FASHION_CLOTH];
      
      public function FashionPlayer(param1:UserInfo, param2:IActionSprite)
      {
         super(param1,param2);
         _defType = param1.defEquipType;
      }
      
      override protected function creatPlayers() : void
      {
         var _loc1_:SinEquipPlayer = null;
         if(_roleType > 4 && _roleType <= Constant.MAX_ROLE_TYPE || PlayerOrgeXMLInfo.isCat(_roleType) || PlayerOrgeXMLInfo.isTiger(_roleType))
         {
            _playerNum = 16;
         }
         else
         {
            _playerNum = 14;
         }
         _players = new Vector.<SinEquipPlayer>(_playerNum,true);
         var _loc2_:uint = 0;
         if(_playerNum == this.PLAYER_MAX_NUM)
         {
            _loc1_ = new SinEquipPlayer(EquipPart.FASHION_WEAPON,2,_roleType);
         }
         else
         {
            _loc1_ = new SinEquipPlayer(EquipPart.FASHION_CLOTH,2,_roleType);
         }
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_WING,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         if(_playerNum == this.PLAYER_MAX_NUM)
         {
            _loc1_ = new SinEquipPlayer(EquipPart.FASHION_CLOTH,2,_roleType);
         }
         else
         {
            _loc1_ = new SinEquipPlayer(EquipPart.FASHION_WEAPON,2,_roleType);
         }
         _players[_loc2_] = _loc1_;
         _loc2_++;
         if(_playerNum == this.PLAYER_MAX_NUM)
         {
            _loc1_ = new SinEquipPlayer(EquipPart.FASHION_BELT,2,_roleType);
            _players[_loc2_] = _loc1_;
            _loc2_++;
         }
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_HAND,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_PANTS,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_SHOES,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_PANTS,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_CLOTH,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         if(_playerNum == this.PLAYER_MAX_NUM)
         {
            _loc1_ = new SinEquipPlayer(EquipPart.FASHION_BELT,1,_roleType);
            _players[_loc2_] = _loc1_;
            _loc2_++;
         }
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_HEAD,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_SHOES,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_CLOTH,3,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_WEAPON,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_HAND,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_WING,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
      }
      
      public function hideMorePlayers(param1:Boolean) : void
      {
         var _loc2_:SinEquipPlayer = null;
         for each(_loc2_ in _players)
         {
            if(this._turnBackPlayerPartList.indexOf(_loc2_.equipPart) == -1)
            {
               _loc2_.visible = param1;
            }
         }
      }
   }
}

