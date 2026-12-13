package com.gfp.core.player
{
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.utils.EquipPart;
   
   public class TurnBackPlayer extends MultiEquipPlayer
   {
      
      public function TurnBackPlayer(param1:UserInfo, param2:IActionSprite)
      {
         super(param1,param2);
         _defType = param1.defEquipType;
      }
      
      override public function setEquipList(param1:Vector.<SingleEquipInfo>, param2:Boolean = false) : void
      {
         super.setEquipList(param1,param2);
      }
      
      override protected function creatPlayers() : void
      {
         var _loc1_:SinEquipPlayer = null;
         _playerNum = 6;
         _players = new Vector.<SinEquipPlayer>(_playerNum,true);
         var _loc2_:uint = 0;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_WING,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_WING,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_WEAPON,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_CLOTH,2,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_WEAPON,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
         _loc1_ = new SinEquipPlayer(EquipPart.FASHION_CLOTH,1,_roleType);
         _players[_loc2_] = _loc1_;
         _loc2_++;
      }
   }
}

