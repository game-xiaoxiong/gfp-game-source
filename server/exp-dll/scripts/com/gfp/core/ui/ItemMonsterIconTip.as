package com.gfp.core.ui
{
   import com.gfp.core.config.ClientConfig;
   
   public class ItemMonsterIconTip extends ItemIconTip
   {
      
      private var _roleID:uint;
      
      public function ItemMonsterIconTip(param1:Boolean = false, param2:uint = 44, param3:uint = 44, param4:String = "", param5:Boolean = false)
      {
         super(param1,param2,param3,param4,param5);
      }
      
      public function get roleID() : uint
      {
         return this._roleID;
      }
      
      public function set roleID(param1:uint) : void
      {
         this._roleID = param1;
      }
      
      public function setRoleID(param1:int) : void
      {
         this.roleID = param1;
      }
      
      override protected function getURL() : String
      {
         if(this.roleID == 0)
         {
            return super.getURL();
         }
         return ClientConfig.getRoleIcon(this.roleID);
      }
   }
}

