package com.gfp.core.info
{
   import com.gfp.core.info.escort.EscortDialogInfo;
   
   public class EscortConfigInfo
   {
      
      private var _id:int;
      
      private var _type:int;
      
      private var _name:String;
      
      private var _itemID:int;
      
      private var _startNPC:int;
      
      private var _endNPC:int;
      
      private var _costCoin:int;
      
      private var _awardCoin:int;
      
      private var _awardExp:int;
      
      private var _pathArr:Array;
      
      private var _tollgateArr:Array;
      
      private var _swapID:uint;
      
      private var _startDialogs:Array;
      
      private var _endDialogs:Array;
      
      private var _startAlert:String;
      
      private var _fightAlert:String;
      
      private var _failAlert:String;
      
      public function EscortConfigInfo(param1:XML)
      {
         var node:XML;
         var nodeList:XMLList = null;
         var nodeXML:XML = null;
         var item:XML = param1;
         super();
         this._id = item.@id;
         this._type = item.@type;
         this._name = item.@name;
         this._itemID = item.@itemID;
         this._startNPC = item.@startNPC;
         this._endNPC = item.@endNPC;
         this._costCoin = item.@costCoin;
         this._awardCoin = item.@swardCoin;
         this._awardExp = item.@awardExp;
         this._pathArr = String(item.@path).split(",");
         this._tollgateArr = String(item.@tollgate).split(",");
         this._tollgateArr.forEach(function(param1:String, param2:uint, param3:Array):void
         {
            param3[param2] = uint(param1);
         });
         this._swapID = uint(item.@swapID);
         node = item.elements("startNode")[0];
         if(node != null)
         {
            this._startDialogs = new Array();
            nodeList = node.elements("node");
            for each(nodeXML in nodeList)
            {
               this._startDialogs[uint(nodeXML.@id)] = new EscortDialogInfo(nodeXML);
            }
         }
         node = item.elements("endNode")[0];
         if(node != null)
         {
            this._endDialogs = new Array();
            nodeList = node.elements("node");
            for each(nodeXML in nodeList)
            {
               this._endDialogs[uint(nodeXML.@id)] = new EscortDialogInfo(nodeXML);
            }
         }
         this._startAlert = item.elements("startAlert")[0];
         this._fightAlert = item.elements("fightAlert")[0];
         this._failAlert = item.elements("failAlert")[0];
      }
      
      public function get id() : int
      {
         return this._id;
      }
      
      public function get type() : int
      {
         return this._type;
      }
      
      public function get name() : String
      {
         return this._name;
      }
      
      public function get itemID() : int
      {
         return this._itemID;
      }
      
      public function get startNPC() : int
      {
         return this._startNPC;
      }
      
      public function get endNPC() : int
      {
         return this._endNPC;
      }
      
      public function get costCoin() : int
      {
         return this._costCoin;
      }
      
      public function get awardCoin() : int
      {
         return this._awardCoin;
      }
      
      public function get awardExp() : int
      {
         return this._awardExp;
      }
      
      public function get pathArr() : Array
      {
         return this._pathArr;
      }
      
      public function get tollgateArr() : Array
      {
         return this._tollgateArr;
      }
      
      public function get startAlert() : String
      {
         return this._startAlert;
      }
      
      public function get fightAlert() : String
      {
         return this._fightAlert;
      }
      
      public function get swapID() : uint
      {
         return this._swapID;
      }
      
      public function get startDialogs() : Array
      {
         return this._startDialogs;
      }
      
      public function get endDialogs() : Array
      {
         return this._endDialogs;
      }
      
      public function get failAlert() : String
      {
         return this._failAlert;
      }
   }
}

