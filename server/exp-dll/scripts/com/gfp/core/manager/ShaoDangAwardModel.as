package com.gfp.core.manager
{
   import com.gfp.core.info.ShaoDangAwardInfo;
   import flash.utils.ByteArray;
   import org.taomee.utils.Utils;
   
   public class ShaoDangAwardModel
   {
      
      public var exp:int;
      
      public var skill:int;
      
      public var money:int;
      
      public var items:Object;
      
      public var stageId:int;
      
      private var _awardLength:int;
      
      private var _awards:Array;
      
      public var totalExp:int;
      
      public var totalSkill:int;
      
      public var totalMoney:int;
      
      public var totalItems:Object;
      
      public function ShaoDangAwardModel()
      {
         super();
         this.items = {};
         this._awards = new Array();
         this._awardLength = 0;
      }
      
      public function get awardLength() : int
      {
         return this._awardLength;
      }
      
      public function addAward(param1:ShaoDangAwardInfo) : void
      {
         this._awards[this._awardLength] = param1;
         ++this._awardLength;
      }
      
      public function setAward(param1:Array) : void
      {
         this._awards = param1;
      }
      
      public function writeToByte(param1:ByteArray) : ByteArray
      {
         param1.writeUnsignedInt(this.stageId);
         param1.writeUnsignedInt(this.exp);
         param1.writeUnsignedInt(this.skill);
         param1.writeUnsignedInt(this.money);
         param1.writeUnsignedInt(this._awardLength);
         param1.writeUnsignedInt(this._awards.length);
         var _loc2_:int = 0;
         while(_loc2_ < this._awards.length)
         {
            (this._awards[_loc2_] as ShaoDangAwardInfo).writeToByte(param1);
            _loc2_++;
         }
         param1.writeObject(this.items);
         return param1;
      }
      
      public function readFromByte(param1:ByteArray) : ShaoDangAwardModel
      {
         this.stageId = param1.readUnsignedInt();
         this.exp = param1.readUnsignedInt();
         this.skill = param1.readUnsignedInt();
         this.money = param1.readUnsignedInt();
         this._awardLength = param1.readUnsignedInt();
         var _loc2_:int = int(param1.readUnsignedInt());
         this._awards = [];
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this._awards.push(new ShaoDangAwardInfo().readFromByte(param1));
            _loc3_++;
         }
         this.items = param1.readObject();
         this.totalExp = this.exp;
         this.totalSkill = this.skill;
         this.totalMoney = this.money;
         this.totalItems = {};
         Utils.copyObjectValue(this.items,this.totalItems);
         return this;
      }
      
      public function get awards() : Array
      {
         return this._awards;
      }
   }
}

