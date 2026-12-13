package com.gfp.core.config.xml
{
   import com.gfp.core.manager.MainManager;
   import org.taomee.ds.HashMap;
   
   public class LadderGuideXMLInfo
   {
      
      private static var _stepMap:HashMap;
      
      setup();
      
      public function LadderGuideXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         _stepMap = new HashMap();
      }
      
      public static function getCurStepXml() : XML
      {
         var _loc1_:XML = null;
         var _loc2_:int = int(MainManager.actorInfo.lv);
         var _loc3_:Array = _stepMap.getValues();
         _loc1_ = _loc3_[0];
         var _loc4_:String = _loc1_.@Need_lv;
         var _loc5_:Array = _loc4_.split(" ");
         if(_loc2_ < parseInt(_loc5_[0]))
         {
            return _loc1_;
         }
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc6_];
            _loc4_ = _loc1_.@Need_lv;
            _loc5_ = _loc4_.split(" ");
            if(parseInt(_loc5_[0]) <= _loc2_ && parseInt(_loc5_[1]) >= _loc2_)
            {
               return _loc1_;
            }
            _loc6_++;
         }
         return null;
      }
   }
}

