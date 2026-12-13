package com.gfp.core.info.escort
{
   public class EscortDialogInfo
   {
      
      private var _selectDesc:String;
      
      private var _npcDialogs:String;
      
      public function EscortDialogInfo(param1:XML)
      {
         var _loc2_:XML = null;
         var _loc3_:XML = null;
         super();
         if(param1 != null)
         {
            _loc2_ = param1.elements("pnode")[0];
            if(_loc2_ != null)
            {
               this._selectDesc = _loc2_.toString();
            }
            _loc3_ = param1.elements("node")[0];
            if(_loc3_ != null)
            {
               this._npcDialogs = _loc3_.toString();
            }
         }
      }
      
      public function get selectDesc() : String
      {
         return this._selectDesc;
      }
      
      public function get npcDialogs() : String
      {
         return this._npcDialogs;
      }
   }
}

