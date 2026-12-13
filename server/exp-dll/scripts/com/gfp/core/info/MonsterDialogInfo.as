package com.gfp.core.info
{
   import org.taomee.ds.HashMap;
   
   public class MonsterDialogInfo
   {
      
      private var _hash:HashMap;
      
      public function MonsterDialogInfo(param1:XML)
      {
         var _loc3_:XML = null;
         var _loc4_:uint = 0;
         super();
         var _loc2_:XMLList = param1.elements("dialog");
         this._hash = new HashMap();
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = uint(_loc3_.@id);
            this._hash.add(_loc4_,_loc3_);
         }
      }
      
      public function getDialog(param1:uint) : String
      {
         var _loc2_:String = this._hash.getValue(param1);
         if(_loc2_)
         {
            return _loc2_;
         }
         return "";
      }
   }
}

