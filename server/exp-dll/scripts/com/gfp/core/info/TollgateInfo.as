package com.gfp.core.info
{
   import flash.geom.Point;
   
   public class TollgateInfo
   {
      
      public var id:uint;
      
      public var rootId:uint;
      
      public var name:String;
      
      public var userLv:uint;
      
      public var minLv:String;
      
      public var maxLv:String;
      
      public var type:uint;
      
      public var star:uint;
      
      public var sacle:uint;
      
      public var monster:String;
      
      public var minDifficultStep:uint;
      
      public var maxDifficultStep:uint;
      
      public var isTeamOnly:Boolean;
      
      public var isSingleOnly:Boolean;
      
      public var ignoreOtherDifficult:Boolean;
      
      public var desc:String;
      
      public var countDownTime:int;
      
      public var unDisplayGo:Boolean;
      
      public var revive:Boolean;
      
      public var loadingResId:uint;
      
      public var tollgateMapID:uint;
      
      public var tollgatePosInMap:Point;
      
      public var tollgateTransPosInMap:Point;
      
      public var canUseAddHP:Boolean;
      
      public var canUseAddMP:Boolean;
      
      public var tranPoint:TransportPoint;
      
      public var mapInstant:uint;
      
      public var quitOnEnd:Boolean;
      
      public var disabledGo:Boolean;
      
      public var disabledAward:Boolean;
      
      public var consume:Array;
      
      public var showCount:Boolean;
      
      public var leftUrl:String;
      
      public var leftRect:RectInfo;
      
      public var onlyTurnback:Boolean;
      
      public var disableMagic:Boolean;
      
      public var tollgatePro:String;
      
      public var tProAddAttTpye:String;
      
      public var tProAddAttValue:int;
      
      public var maxReviveCount:int;
      
      public var features:Array;
      
      private var _recommentFightValue:Array;
      
      public var typeName:String;
      
      public function TollgateInfo()
      {
         super();
      }
      
      public function initForXml(param1:XML) : void
      {
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:XML = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         this.id = uint(param1.@id);
         this.rootId = uint(param1.@rootId);
         this.name = param1.@name;
         this.typeName = param1.@typeName;
         this.maxReviveCount = int(param1.@MaxReviveCount);
         this.minLv = param1.@minLv;
         this.userLv = uint(this.minLv);
         this.maxLv = param1.@maxLv;
         this.type = uint(param1.@type);
         this.star = uint(param1.@star);
         this.sacle = uint(param1.@sacle);
         this.monster = param1.@monster;
         this.minDifficultStep = uint(param1.@minDifficultStep);
         this.maxDifficultStep = uint(param1.@maxDifficultStep);
         this.onlyTurnback = uint(param1.@onlyTurnback) == 1;
         this.isTeamOnly = uint(param1.@isTeamOnly) == 1;
         this.isSingleOnly = uint(param1.@isSingleOnly) == 1;
         this.ignoreOtherDifficult = uint(param1.@ignoreOtherDifficult) == 1;
         this.desc = param1.@desc;
         this.countDownTime = param1.@counDownTime;
         this.unDisplayGo = uint(param1.@unDisplayGo) == 1;
         this.revive = uint(param1.@revive) == 1;
         this.loadingResId = uint(param1.@loadingResId);
         this.loadingResId = this.loadingResId == 0 ? this.id : this.loadingResId;
         var _loc2_:String = String(param1.@Feature);
         if(_loc2_ != "")
         {
            this.features = _loc2_.split(" ");
            _loc5_ = 0;
            while(_loc5_ < this.features.length)
            {
               this.features[_loc5_] = int(this.features[_loc5_]);
               _loc5_++;
            }
         }
         this.tollgateMapID = uint(param1.@mapId);
         var _loc3_:String = param1.@pos;
         this.tollgatePosInMap = new Point();
         if(Boolean(_loc3_) && _loc3_ != "")
         {
            _loc6_ = _loc3_.split(",");
            this.tollgatePosInMap.x = Number(_loc6_[0]);
            this.tollgatePosInMap.y = Number(_loc6_[1]);
         }
         _loc3_ = param1.@tranPos;
         this.tollgateTransPosInMap = new Point();
         if(Boolean(_loc3_) && _loc3_ != "")
         {
            _loc6_ = _loc3_.split(",");
            this.tollgateTransPosInMap.x = Number(_loc6_[0]);
            this.tollgateTransPosInMap.y = Number(_loc6_[1]);
         }
         this.mapInstant = uint(param1.@mapInstant);
         this.quitOnEnd = uint(param1.@quitOnEnd) == 1;
         this.disabledGo = uint(param1.@disabledGo) == 1;
         this.canUseAddHP = uint(param1.@canUseAddHP) == 1;
         this.canUseAddMP = uint(param1.@canUseAddMP) == 1;
         this.disabledAward = uint(param1.@disabledAward) == 1;
         this.disableMagic = uint(param1.@disable72) == 1;
         this.tollgatePro = param1.@tollgatePro;
         this.tProAddAttTpye = param1.@tProAddAttTpye;
         this.tProAddAttValue = int(param1.@tProAddAttValue);
         this.tranPoint = new TransportPoint();
         this.tranPoint.mapId = this.tollgateMapID;
         this.tranPoint.pos = this.tollgateTransPosInMap;
         this.showCount = uint(param1.@showCount) == 1;
         if(param1.hasOwnProperty("@countUrl"))
         {
            this.leftUrl = param1.@countUrl;
         }
         if(param1.hasOwnProperty("rect"))
         {
            _loc7_ = param1.rect[0];
            this.leftRect = RectInfo.parseInfo(_loc7_);
         }
         var _loc4_:String = param1.@consume;
         if(_loc4_)
         {
            this.consume = [];
            _loc8_ = _loc4_.split(",");
            _loc9_ = int(_loc8_.length);
            _loc10_ = 0;
            while(_loc10_ < _loc9_)
            {
               if(_loc8_[_loc10_])
               {
                  this.consume.push(parseInt(_loc8_[_loc10_]));
               }
               _loc10_++;
            }
         }
         _loc3_ = param1.@fightvalue;
         if(_loc3_)
         {
            this._recommentFightValue = [];
            _loc8_ = _loc3_.split(",");
            _loc9_ = int(_loc8_.length);
            _loc10_ = 0;
            while(_loc10_ < _loc9_)
            {
               if(_loc8_[_loc10_])
               {
                  this._recommentFightValue.push(parseInt(_loc8_[_loc10_]));
               }
               _loc10_++;
            }
         }
      }
      
      public function getConsume(param1:int = 1) : int
      {
         if(this.consume)
         {
            if(param1 <= this.consume.length)
            {
               return this.consume[param1 - 1];
            }
            return this.consume[this.consume.length - 1];
         }
         return 0;
      }
      
      public function getRecommentFightValue(param1:int = 1) : int
      {
         if(this._recommentFightValue)
         {
            if(param1 <= this._recommentFightValue.length)
            {
               return this._recommentFightValue[param1 - 1];
            }
            return this._recommentFightValue[this._recommentFightValue.length - 1];
         }
         return 0;
      }
   }
}

