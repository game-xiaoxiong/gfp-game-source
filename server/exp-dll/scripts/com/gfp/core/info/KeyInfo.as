package com.gfp.core.info
{
   import flash.utils.IDataInput;
   
   public class KeyInfo
   {
      
      public var funcID:uint;
      
      public var name:String = "";
      
      public var code:uint;
      
      public var dataID:uint;
      
      public var type:int;
      
      public var lv:uint;
      
      public var isVisual:Boolean = false;
      
      public function KeyInfo(param1:IDataInput = null)
      {
         super();
         if(param1)
         {
            this.dataID = param1.readUnsignedInt();
            this.lv = param1.readUnsignedInt();
            this.funcID = param1.readUnsignedInt();
         }
      }
      
      public function setSkill(param1:IDataInput) : void
      {
         this.dataID = param1.readUnsignedInt();
         this.lv = param1.readUnsignedInt();
         this.funcID = param1.readUnsignedInt();
      }
      
      public function setItem(param1:IDataInput) : void
      {
         this.funcID = param1.readUnsignedInt();
         this.dataID = param1.readUnsignedInt();
      }
      
      public function clear() : void
      {
         this.dataID = 0;
         this.type = 0;
         this.lv = 0;
      }
      
      public function clone() : KeyInfo
      {
         var _loc1_:KeyInfo = new KeyInfo();
         _loc1_.name = this.name;
         _loc1_.type = this.type;
         _loc1_.code = this.code;
         _loc1_.funcID = this.funcID;
         _loc1_.dataID = this.dataID;
         _loc1_.lv = this.lv;
         return _loc1_;
      }
   }
}

