package com.gfp.core.info
{
   public class BetterSummonConfigInfo
   {
      
      private var _id:uint;
      
      private var _level:String;
      
      private var _category:uint;
      
      private var _getWay:String;
      
      private var _description:String;
      
      private var _panel:String;
      
      private var _guardKind:int;
      
      public function BetterSummonConfigInfo(param1:XML)
      {
         super();
         this._id = uint(param1.@ID);
         this._level = String(param1.@Value);
         this._category = uint(param1.@isEquip);
         this._getWay = String(param1.@getWay);
         this._description = String(param1.@Des);
         this._panel = String(param1.@tran);
         this._guardKind = uint(param1.@Kind);
      }
      
      public function get id() : uint
      {
         return this._id;
      }
      
      public function get level() : String
      {
         return this._level;
      }
      
      public function get category() : uint
      {
         return this._category;
      }
      
      public function get getWay() : String
      {
         return this._getWay;
      }
      
      public function get description() : String
      {
         return this._description;
      }
      
      public function get panel() : String
      {
         return this._panel;
      }
      
      public function get guardKind() : uint
      {
         return this._guardKind;
      }
   }
}

