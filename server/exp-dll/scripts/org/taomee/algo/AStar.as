package org.taomee.algo
{
   import flash.geom.Point;
   
   public class AStar
   {
      
      private static var _instance:AStar;
      
      public static const arounds:Array = [new Point(1,0),new Point(0,1),new Point(-1,0),new Point(0,-1),new Point(1,1),new Point(-1,1),new Point(-1,-1),new Point(1,-1)];
      
      private static const COST_STRAIGHT:int = 10;
      
      private static const COST_DIAGONAL:int = 14;
      
      public var maxTry:int = 1000;
      
      private const NOTE_ID:int = 0;
      
      private const NOTE_OPEN:int = 1;
      
      private const NOTE_CLOSED:int = 2;
      
      private var _mapModel:IMapModel;
      
      private var _openList:Array;
      
      private var _openCount:int;
      
      private var _openId:int;
      
      private var _nodeList:Array;
      
      private var _pathScoreList:Array;
      
      private var _movementCostList:Array;
      
      private var _fatherList:Array;
      
      private var _noteMap:Array;
      
      private var _isOptimize:Boolean = true;
      
      public function AStar()
      {
         super();
      }
      
      public static function get instance() : AStar
      {
         if(_instance == null)
         {
            _instance = new AStar();
         }
         return _instance;
      }
      
      public function init(param1:IMapModel) : void
      {
         this._mapModel = param1;
      }
      
      public function find(param1:Point, param2:Point, param3:Boolean = true) : Array
      {
         var _loc7_:int = 0;
         var _loc8_:Point = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:Array = null;
         var _loc13_:Point = null;
         if(this._mapModel == null)
         {
            return null;
         }
         var _loc4_:Point = this.transPoint(param1.clone());
         var _loc5_:Point = this.transPoint(param2.clone());
         if(!this.isArrive(_loc5_))
         {
            return null;
         }
         this._isOptimize = param3;
         this.initLists();
         this._openCount = 0;
         this._openId = -1;
         this.openNote(_loc4_,0,0,0);
         var _loc6_:int = 0;
         while(this._openCount > 0)
         {
            if(++_loc6_ > this.maxTry)
            {
               this.destroyLists();
               return null;
            }
            _loc7_ = int(this._openList[0]);
            this.closeNote(_loc7_);
            _loc8_ = this._nodeList[_loc7_];
            if(_loc5_.equals(_loc8_))
            {
               return this.getPath(_loc4_,_loc7_);
            }
            _loc12_ = this.getArounds(_loc8_);
            for each(_loc13_ in _loc12_)
            {
               _loc10_ = this._movementCostList[_loc7_] + (_loc13_.x == _loc8_.x || _loc13_.y == _loc8_.y ? COST_STRAIGHT : COST_DIAGONAL);
               _loc11_ = _loc10_ + (Math.abs(_loc5_.x - _loc13_.x) + Math.abs(_loc5_.y - _loc13_.y)) * COST_STRAIGHT;
               if(this.isOpen(_loc13_))
               {
                  _loc9_ = int(this._noteMap[_loc13_.y][_loc13_.x][this.NOTE_ID]);
                  if(_loc10_ < this._movementCostList[_loc9_])
                  {
                     this._movementCostList[_loc9_] = _loc10_;
                     this._pathScoreList[_loc9_] = _loc11_;
                     this._fatherList[_loc9_] = _loc7_;
                     this.aheadNote(this._openList.indexOf(_loc9_) + 1);
                  }
               }
               else
               {
                  this.openNote(_loc13_,_loc11_,_loc10_,_loc7_);
               }
            }
         }
         this.destroyLists();
         return null;
      }
      
      private function openNote(param1:Point, param2:int, param3:int, param4:int) : void
      {
         ++this._openCount;
         ++this._openId;
         if(this._noteMap[param1.y] == null)
         {
            this._noteMap[param1.y] = [];
         }
         this._noteMap[param1.y][param1.x] = [];
         this._noteMap[param1.y][param1.x][this.NOTE_OPEN] = true;
         this._noteMap[param1.y][param1.x][this.NOTE_ID] = this._openId;
         this._nodeList.push(param1);
         this._pathScoreList.push(param2);
         this._movementCostList.push(param3);
         this._fatherList.push(param4);
         this._openList.push(this._openId);
         this.aheadNote(this._openCount);
      }
      
      private function closeNote(param1:int) : void
      {
         --this._openCount;
         var _loc2_:Point = this._nodeList[param1];
         this._noteMap[_loc2_.y][_loc2_.x][this.NOTE_OPEN] = false;
         this._noteMap[_loc2_.y][_loc2_.x][this.NOTE_CLOSED] = true;
         if(this._openCount <= 0)
         {
            this._openCount = 0;
            this._openList.length = 0;
            return;
         }
         this._openList[0] = this._openList.pop();
         this.backNote();
      }
      
      private function aheadNote(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(param1 > 1)
         {
            _loc2_ = int(param1 / 2);
            if(this.getScore(param1) >= this.getScore(_loc2_))
            {
               break;
            }
            _loc3_ = int(this._openList[param1 - 1]);
            this._openList[param1 - 1] = this._openList[_loc2_ - 1];
            this._openList[_loc2_ - 1] = _loc3_;
            param1 = _loc2_;
         }
      }
      
      private function backNote() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 1;
         while(true)
         {
            _loc2_ = _loc1_;
            if(2 * _loc2_ <= this._openCount)
            {
               if(this.getScore(_loc1_) > this.getScore(2 * _loc2_))
               {
                  _loc1_ = 2 * _loc2_;
               }
               if(2 * _loc2_ + 1 <= this._openCount)
               {
                  if(this.getScore(_loc1_) > this.getScore(2 * _loc2_ + 1))
                  {
                     _loc1_ = 2 * _loc2_ + 1;
                  }
               }
            }
            if(_loc2_ == _loc1_)
            {
               break;
            }
            _loc3_ = int(this._openList[_loc2_ - 1]);
            this._openList[_loc2_ - 1] = this._openList[_loc1_ - 1];
            this._openList[_loc1_ - 1] = _loc3_;
         }
      }
      
      private function isOpen(param1:Point) : Boolean
      {
         if(this._noteMap[param1.y] == null)
         {
            return false;
         }
         if(this._noteMap[param1.y][param1.x] == null)
         {
            return false;
         }
         return this._noteMap[param1.y][param1.x][this.NOTE_OPEN];
      }
      
      private function isClosed(param1:Point) : Boolean
      {
         if(this._noteMap[param1.y] == null)
         {
            return false;
         }
         if(this._noteMap[param1.y][param1.x] == null)
         {
            return false;
         }
         return this._noteMap[param1.y][param1.x][this.NOTE_CLOSED];
      }
      
      private function getArounds(param1:Point) : Array
      {
         var _loc3_:Point = null;
         var _loc4_:Boolean = false;
         var _loc2_:Array = [];
         var _loc5_:int = 0;
         _loc3_ = param1.add(arounds[_loc5_]);
         _loc5_++;
         var _loc6_:Boolean = this.isArrive(_loc3_);
         if((_loc6_) && !this.isClosed(_loc3_))
         {
            _loc2_.push(_loc3_);
         }
         _loc3_ = param1.add(arounds[_loc5_]);
         _loc5_++;
         var _loc7_:Boolean = this.isArrive(_loc3_);
         if((_loc7_) && !this.isClosed(_loc3_))
         {
            _loc2_.push(_loc3_);
         }
         _loc3_ = param1.add(arounds[_loc5_]);
         _loc5_++;
         var _loc8_:Boolean = this.isArrive(_loc3_);
         if((_loc8_) && !this.isClosed(_loc3_))
         {
            _loc2_.push(_loc3_);
         }
         _loc3_ = param1.add(arounds[_loc5_]);
         _loc5_++;
         var _loc9_:Boolean = this.isArrive(_loc3_);
         if((_loc9_) && !this.isClosed(_loc3_))
         {
            _loc2_.push(_loc3_);
         }
         _loc3_ = param1.add(arounds[_loc5_]);
         _loc5_++;
         _loc4_ = this.isArrive(_loc3_);
         if((_loc4_) && _loc6_ && _loc7_ && !this.isClosed(_loc3_))
         {
            _loc2_.push(_loc3_);
         }
         _loc3_ = param1.add(arounds[_loc5_]);
         _loc5_++;
         _loc4_ = this.isArrive(_loc3_);
         if((_loc4_) && _loc8_ && _loc7_ && !this.isClosed(_loc3_))
         {
            _loc2_.push(_loc3_);
         }
         _loc3_ = param1.add(arounds[_loc5_]);
         _loc5_++;
         _loc4_ = this.isArrive(_loc3_);
         if((_loc4_) && _loc8_ && _loc9_ && !this.isClosed(_loc3_))
         {
            _loc2_.push(_loc3_);
         }
         _loc3_ = param1.add(arounds[_loc5_]);
         _loc5_++;
         _loc4_ = this.isArrive(_loc3_);
         if((_loc4_) && _loc6_ && _loc9_ && !this.isClosed(_loc3_))
         {
            _loc2_.push(_loc3_);
         }
         return _loc2_;
      }
      
      private function getPath(param1:Point, param2:int) : Array
      {
         var _loc3_:Array = [];
         var _loc4_:Point = this._nodeList[param2];
         while(!param1.equals(_loc4_))
         {
            _loc3_.push(_loc4_);
            param2 = int(this._fatherList[param2]);
            _loc4_ = this._nodeList[param2];
         }
         _loc3_.push(param1);
         this.destroyLists();
         _loc3_.reverse();
         if(this._isOptimize)
         {
            this.optimize(_loc3_);
         }
         _loc3_.forEach(this.eachArray);
         return _loc3_;
      }
      
      private function eachArray(param1:Point, param2:int, param3:Array) : void
      {
         param1.x *= this._mapModel.gridSize;
         param1.y *= this._mapModel.gridSize;
      }
      
      private function getScore(param1:int) : int
      {
         return this._pathScoreList[this._openList[param1 - 1]];
      }
      
      private function isArrive(param1:Point) : Boolean
      {
         if(param1.x < 0 || param1.x >= this._mapModel.gridX || param1.y < 0 || param1.y >= this._mapModel.gridY)
         {
            return false;
         }
         return this._mapModel.data[param1.x][param1.y];
      }
      
      private function transPoint(param1:Point) : Point
      {
         param1.x = int(param1.x / this._mapModel.gridSize);
         param1.y = int(param1.y / this._mapModel.gridSize);
         return param1;
      }
      
      private function initLists() : void
      {
         this._openList = [];
         this._nodeList = [];
         this._pathScoreList = [];
         this._movementCostList = [];
         this._fatherList = [];
         this._noteMap = [];
      }
      
      private function destroyLists() : void
      {
         this._openList = null;
         this._nodeList = null;
         this._pathScoreList = null;
         this._movementCostList = null;
         this._fatherList = null;
         this._noteMap = null;
      }
      
      private function optimize(param1:Array, param2:int = 0) : void
      {
         var _loc5_:Point = null;
         var _loc6_:int = 0;
         var _loc7_:Number = NaN;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:Point = null;
         if(param1 == null)
         {
            return;
         }
         var _loc3_:int = param1.length - 1;
         if(_loc3_ < 2)
         {
            return;
         }
         var _loc4_:Point = param1[param2];
         var _loc8_:Array = [];
         var _loc9_:* = _loc3_;
         while(_loc9_ > param2)
         {
            _loc5_ = param1[_loc9_];
            _loc6_ = Point.distance(_loc4_,_loc5_);
            _loc7_ = Math.atan2(_loc5_.y - _loc4_.y,_loc5_.x - _loc4_.x);
            _loc10_ = 1;
            while(_loc10_ < _loc6_)
            {
               _loc12_ = _loc4_.add(Point.polar(_loc10_,_loc7_));
               _loc12_.x = int(_loc12_.x);
               _loc12_.y = int(_loc12_.y);
               if(!this._mapModel.data[_loc12_.x][_loc12_.y])
               {
                  _loc8_.length = 0;
                  break;
               }
               _loc8_.push(_loc12_);
               _loc10_++;
            }
            _loc11_ = int(_loc8_.length);
            if(_loc11_ > 0)
            {
               param1.splice(param2 + 1,_loc9_ - param2 - 1);
               param2 += _loc11_ - 1;
               break;
            }
            _loc9_--;
         }
         if(param2 < _loc3_)
         {
            this.optimize(param1,++param2);
         }
      }
   }
}

