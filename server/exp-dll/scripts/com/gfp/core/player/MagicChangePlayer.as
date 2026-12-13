package com.gfp.core.player
{
   import com.gfp.core.config.MagicChangeConfig;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.utils.EquipPart;
   import org.taomee.ds.HashMap;
   
   public class MagicChangePlayer extends MultiEquipPlayer
   {
      
      public function MagicChangePlayer(param1:UserInfo, param2:IActionSprite)
      {
         super(param1,param2);
         _roleType = param1.magicID;
      }
      
      public function setEquips(param1:int = 0, param2:int = 0, param3:int = 0) : void
      {
         _equipMap = MagicChangeConfig.getDefItems(_roleType);
         if(!_equipMap)
         {
            _equipMap = new HashMap();
         }
         if(ItemXMLInfo.getFashionReplace(param2))
         {
            _equipMap.add(EquipPart.FASHION_WEAPON,param2);
         }
         if(ItemXMLInfo.getFashionReplace(param1))
         {
            _equipMap.add(EquipPart.FASHION_CLOTH,param1);
         }
         setAction(_actionID);
      }
      
      override public function setEquipList(param1:Vector.<SingleEquipInfo>, param2:Boolean = false) : void
      {
      }
      
      override protected function creatPlayers() : void
      {
         var _loc1_:SinEquipPlayer = null;
         _playerNum = 4;
         _players = new Vector.<SinEquipPlayer>(_playerNum,true);
         var _loc2_:uint = 0;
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

