package com.gfp.core.xmlconfig
{
   import com.gfp.core.info.JuDianBossInfo;
   import com.gfp.core.info.JuDianDoorInfo;
   import com.gfp.core.info.JuDianMonsterInfo;
   import com.gfp.core.info.JuDianNodeInfo;
   import org.taomee.ds.HashMap;
   
   public class JuDianXmlInfo
   {
      
      private static var _judianData:HashMap;
      
      private static var xmlClass:Class = JuDianXmlInfo_xmlClass;
      
      setup();
      
      public function JuDianXmlInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:JuDianNodeInfo = null;
         var _loc5_:XMLList = null;
         var _loc6_:XML = null;
         var _loc7_:XMLList = null;
         var _loc8_:XML = null;
         var _loc9_:XMLList = null;
         var _loc10_:XML = null;
         var _loc11_:JuDianMonsterInfo = null;
         var _loc12_:JuDianBossInfo = null;
         var _loc13_:JuDianDoorInfo = null;
         _judianData = new HashMap();
         var _loc1_:XML = XML(new xmlClass());
         var _loc2_:XMLList = _loc1_.node;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new JuDianNodeInfo();
            _loc4_.name = _loc3_.@name;
            _loc4_.id = int(_loc3_.@id);
            _loc4_.percent = int(_loc3_.@p);
            _loc4_.monsterCount = int(_loc3_.@mCount);
            _loc4_.boxCount = int(_loc3_.@bCount);
            _loc5_ = _loc3_.m;
            for each(_loc6_ in _loc5_)
            {
               _loc11_ = parseJuDianMonster(_loc6_);
               _loc4_.addMonster(_loc11_);
            }
            _loc7_ = _loc3_.boss;
            for each(_loc8_ in _loc7_)
            {
               _loc12_ = parseJuDianMonster(_loc8_,true) as JuDianBossInfo;
               _loc4_.addBoss(_loc12_);
            }
            _loc9_ = _loc3_.door;
            for each(_loc10_ in _loc9_)
            {
               _loc13_ = parseJuDianDoor(_loc10_);
               _loc4_.addDoor(_loc13_);
            }
            _judianData.add(_loc4_.id,_loc4_);
         }
      }
      
      private static function parseJuDianDoor(param1:XML) : JuDianDoorInfo
      {
         var _loc4_:String = null;
         var _loc2_:JuDianDoorInfo = new JuDianDoorInfo();
         _loc2_.id = int(param1.@id);
         var _loc3_:Array = param1.@require.toString().split(",");
         for each(_loc4_ in _loc3_)
         {
            if(_loc4_)
            {
               _loc2_.requires.push(int(_loc4_));
            }
         }
         return _loc2_;
      }
      
      public static function getDoorNeeds(param1:int, param2:int) : Vector.<int>
      {
         var _loc4_:JuDianDoorInfo = null;
         var _loc3_:JuDianNodeInfo = _judianData.getValue(param1) as JuDianNodeInfo;
         if(_loc3_)
         {
            _loc4_ = _loc3_.getDoor(param2);
            if(_loc4_)
            {
               return _loc4_.requires;
            }
         }
         return null;
      }
      
      private static function parseJuDianMonster(param1:XML, param2:Boolean = false) : JuDianMonsterInfo
      {
         var _loc3_:JuDianMonsterInfo = null;
         if(param2)
         {
            _loc3_ = new JuDianBossInfo();
         }
         else
         {
            _loc3_ = new JuDianMonsterInfo();
         }
         _loc3_.id = int(param1.@id);
         _loc3_.viewId = int(param1.@viewId);
         _loc3_.name = param1.@name;
         _loc3_.hp = int(param1.@hp);
         _loc3_.duration = int(param1.@duration);
         _loc3_.atk = int(param1.@atk);
         return _loc3_;
      }
      
      public static function getMonster(param1:int, param2:int, param3:Boolean = false) : JuDianMonsterInfo
      {
         var _loc4_:JuDianNodeInfo = _judianData.getValue(param1) as JuDianNodeInfo;
         if(_loc4_)
         {
            if(param3)
            {
               return _loc4_.getBoss(param2);
            }
            return _loc4_.getMonster(param2);
         }
         return null;
      }
      
      public static function getInfo(param1:int) : JuDianNodeInfo
      {
         return _judianData.getValue(param1);
      }
      
      public static function getInfos() : Array
      {
         return _judianData.getValues();
      }
   }
}

