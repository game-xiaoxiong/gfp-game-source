package com.gfp.core.info
{
   import org.taomee.ds.HashMap;
   
   public class JuDianNodeInfo
   {
      
      public var id:int;
      
      public var name:String;
      
      public var monsterCount:int;
      
      public var boxCount:int;
      
      public var percent:int;
      
      private var _monsters:HashMap;
      
      private var _boss:HashMap;
      
      private var _doors:HashMap;
      
      public function JuDianNodeInfo()
      {
         super();
         this._monsters = new HashMap();
         this._doors = new HashMap();
         this._boss = new HashMap();
      }
      
      public function addMonster(param1:JuDianMonsterInfo) : void
      {
         this._monsters.add(param1.id,param1);
      }
      
      public function getMonster(param1:int) : JuDianMonsterInfo
      {
         return this._monsters.getValue(param1) as JuDianMonsterInfo;
      }
      
      public function addBoss(param1:JuDianBossInfo) : void
      {
         this._boss.add(param1.id,param1);
      }
      
      public function getBoss(param1:int) : JuDianBossInfo
      {
         return this._boss.getValue(param1) as JuDianBossInfo;
      }
      
      public function addDoor(param1:JuDianDoorInfo) : void
      {
         this._doors.add(param1.id,param1);
      }
      
      public function getDoor(param1:int) : JuDianDoorInfo
      {
         return this._doors.getValue(param1) as JuDianDoorInfo;
      }
   }
}

