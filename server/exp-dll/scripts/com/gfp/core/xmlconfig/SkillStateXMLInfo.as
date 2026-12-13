package com.gfp.core.xmlconfig
{
   import com.gfp.core.formula.Formula;
   import com.gfp.core.info.SkillStateInfo;
   import flash.utils.Dictionary;
   
   public class SkillStateXMLInfo
   {
      
      private static var xmlClass:Class = SkillStateXMLInfo_xmlClass;
      
      private static var _map:Dictionary = new Dictionary();
      
      setup();
      
      public function SkillStateXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:SkillStateInfo = null;
         var _loc1_:XML = XML(new xmlClass());
         var _loc2_:XMLList = _loc1_.skill;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new SkillStateInfo();
            _loc4_.id = int(_loc3_.@id);
            _loc4_.isSkill = int(_loc3_.@isSkill);
            _loc4_.needStateIcon = int(_loc3_.@needStateIcon);
            _loc4_.needValue = int(_loc3_.@needValue);
            _loc4_.iconFrame = new Formula(String(_loc3_.@iconFrame));
            _loc4_.labelValue = String(_loc3_.@labelValue);
            _loc4_.iconTips = String(_loc3_.@iconTips);
            _loc4_.roleTypes = String(_loc3_.@roleTypes);
            _map[_loc4_.id] = _loc4_;
         }
      }
      
      public static function getInfo(param1:int) : SkillStateInfo
      {
         return _map[param1];
      }
      
      public static function getFuncInfos() : Vector.<SkillStateInfo>
      {
         var _loc2_:SkillStateInfo = null;
         var _loc1_:Vector.<SkillStateInfo> = new Vector.<SkillStateInfo>();
         for each(_loc2_ in _map)
         {
            if(_loc2_.isSkill == 0)
            {
               _loc1_.push(_loc2_);
            }
         }
         return _loc1_;
      }
   }
}

