package com.gfp.core.player
{
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.utils.EquipPart;
   
   public class PropertyPlayer extends MultiEquipPlayer
   {
      
      public function PropertyPlayer(param1:UserInfo, param2:IActionSprite)
      {
         super(param1,param2);
      }
      
      override protected function creatPlayers() : void
      {
         var _loc1_:SinEquipPlayer = null;
         _playerNum = 12;
         _players = new Vector.<SinEquipPlayer>(_playerNum,true);
         var _loc2_:uint = 0;
         _loc1_ = new SinEquipPlayer(EquipPart.CLOTH,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.WEAPON,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.HAND,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.PANTS,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.SHOE,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.PANTS,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.CLOTH,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.HEAD,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.SHOE,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.CLOTH,3,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.WEAPON,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.HAND,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
      }
   }
}

