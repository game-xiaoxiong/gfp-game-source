package com.gfp.core.config.xml
{
   import com.gfp.core.info.ModuleLevelLimitInfo;
   import com.gfp.core.info.ModuleOpenNoticeInfo;
   import org.taomee.ds.HashMap;
   
   public class ModuleLevelLimitXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      private static var _openNoticeMap:Array;
      
      private static var xmlClass:Class = ModuleLevelLimitXMLInfo_xmlClass;
      
      setup();
      
      public function ModuleLevelLimitXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:ModuleLevelLimitInfo = null;
         var _loc5_:ModuleOpenNoticeInfo = null;
         _dataMap = new HashMap();
         var _loc1_:XML = XML(new xmlClass());
         var _loc2_:XMLList = _loc1_.elements("module");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new ModuleLevelLimitInfo();
            _loc4_.name = _loc3_.@name;
            _loc4_.level = int(_loc3_.@level);
            _loc4_.alert = _loc3_.@alert;
            _loc4_.isTurnBack = int(_loc3_.@turnback) == 1;
            _loc4_.turnValue = int(_loc3_.@turnback);
            _loc4_.isYaBiaoing = int(_loc3_.@isYaBiaoing) == 1;
            _dataMap.add(_loc4_.name,_loc4_);
         }
         _openNoticeMap = [];
         _loc2_ = _loc1_.elements("openNotice");
         for each(_loc3_ in _loc2_)
         {
            _loc5_ = new ModuleOpenNoticeInfo();
            _loc5_.level = int(_loc3_.@level);
            _loc5_.alert = _loc3_.@alert;
            _loc5_.action = _loc3_.@action;
            _openNoticeMap.push(_loc5_);
         }
      }
      
      public static function getValue(param1:String) : ModuleLevelLimitInfo
      {
         param1 = param1.substring(param1.lastIndexOf("/") + 1,param1.lastIndexOf("."));
         return _dataMap.getValue(param1) as ModuleLevelLimitInfo;
      }
      
      public static function getOpenNoticeInfos(param1:int, param2:int) : Vector.<ModuleOpenNoticeInfo>
      {
         var _loc6_:ModuleOpenNoticeInfo = null;
         var _loc3_:Vector.<ModuleOpenNoticeInfo> = new Vector.<ModuleOpenNoticeInfo>();
         var _loc4_:int = int(_openNoticeMap.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _openNoticeMap[_loc5_];
            if(_loc6_.level > param1 && _loc6_.level <= param2)
            {
               _loc3_.push(_loc6_);
            }
            _loc5_++;
         }
         return _loc3_;
      }
   }
}

