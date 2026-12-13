package com.gfp.core.config.xml
{
   import com.gfp.core.info.MonsterDialogInfo;
   import org.taomee.ds.HashMap;
   
   public class MonsterDialogXMLInfo
   {
      
      private static var _hash:HashMap;
      
      private static var xmlClass:Class = MonsterDialogXMLInfo_xmlClass;
      
      setup();
      
      public function MonsterDialogXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc2_:XML = null;
         var _loc3_:uint = 0;
         var _loc1_:XMLList = XML(new xmlClass()).elements("monster");
         _hash = new HashMap();
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = uint(_loc2_.@id);
            _hash.add(_loc3_,new MonsterDialogInfo(_loc2_));
         }
      }
      
      public static function getDialog(param1:uint, param2:uint) : String
      {
         var _loc3_:MonsterDialogInfo = _hash.getValue(param1);
         if(_loc3_)
         {
            return _loc3_.getDialog(param2);
         }
         return "";
      }
   }
}

