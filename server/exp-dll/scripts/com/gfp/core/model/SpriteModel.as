package com.gfp.core.model
{
   import com.gfp.core.config.xml.PlayerOrgeXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.events.DirectionEvent;
   import com.gfp.core.events.MoveEvent;
   import com.gfp.core.ui.ViewSprite;
   import com.gfp.core.utils.SpriteType;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import org.taomee.manager.DepthManager;
   import org.taomee.utils.DisplayUtil;
   
   public class SpriteModel extends ViewSprite implements ISprite
   {
      
      public static const PEOPLE_MAX:uint = 100;
      
      public static const TELEPORTER_MIN:uint = 101;
      
      public static const TELEPORTER_MAX:uint = 102;
      
      public static const SUMMON_MIN:uint = 1001;
      
      public static const SUMMON_MAX:uint = 9000;
      
      public static const GOD_MIN:uint = 9001;
      
      public static const GOD_MAX:uint = 10000;
      
      public static const NPC_MIN:uint = 10001;
      
      public static const NPC_MAX:uint = 11000;
      
      public static const OGRE_MIN:uint = 11001;
      
      public static const OGRE_MAX:uint = 19000;
      
      public static const SOLID_MIN:uint = 19001;
      
      public static const SOLID_MAX:uint = 30000;
      
      public static const HIDDEN_MIN:uint = 30001;
      
      public static const HIDDEN_Z_STOP_MAX:uint = 32500;
      
      public static const HIDDEN_Z_ANIMAT_MIN:uint = 32501;
      
      public static const CARRIER_MIN:int = 34990;
      
      public static const CARRIER_MAX:int = 34993;
      
      public static const HIDDEN_Z_MAX:uint = 35000;
      
      public static const HIDDEN_NONE_MIN:uint = 35001;
      
      public static const HIDDEN_NONE_STOP_MAX:uint = 37500;
      
      public static const HIDDEN_NONE_ANIMAT_MIN:uint = 37501;
      
      public static const HIDDEN_MAX:uint = 39000;
      
      public static const TREASURE_MIN:uint = 39001;
      
      public static const TREASURE_MAX:uint = 40000;
      
      public static const ENCHANTED_SUMMON_MIN:uint = 40001;
      
      public static const ENCHANTED_SUMMON_MAX:uint = 60000;
      
      public static const SOUL_MIN:uint = 60001;
      
      public static const SOUL_MAX:uint = 70000;
      
      public static const MINIROOM_MIN:uint = 90001;
      
      public static const MINIROOM_MAX:uint = 100000;
      
      protected var _h:Number = 0;
      
      protected var _direction:String = "right";
      
      protected var _parent:DisplayObjectContainer;
      
      protected var _pos:Point = new Point();
      
      protected var _centerPoint:Point = new Point();
      
      protected var _verticalRect:Rectangle = new Rectangle();
      
      protected var _horizontalRect:Rectangle = new Rectangle();
      
      protected var _spriteType:int = 0;
      
      protected var _spriteID:uint;
      
      protected var _depthEnabled:Boolean = true;
      
      private var _destroyTimeID:uint;
      
      public function SpriteModel()
      {
         super();
      }
      
      public static function getSpriteType(param1:uint) : int
      {
         var _loc2_:uint = 0;
         if(param1 == 0)
         {
            return SpriteType.OGRE;
         }
         if(param1 >= TELEPORTER_MIN && param1 <= TELEPORTER_MAX)
         {
            return SpriteType.TELEPORTER;
         }
         if(param1 <= PEOPLE_MAX)
         {
            return SpriteType.PEOPLE;
         }
         if(param1 > PEOPLE_MAX && param1 < SUMMON_MIN)
         {
            return SpriteType.SOLID;
         }
         if(param1 >= SUMMON_MIN && param1 <= SUMMON_MAX)
         {
            return SpriteType.SUMMON;
         }
         if(param1 >= ENCHANTED_SUMMON_MIN && param1 <= ENCHANTED_SUMMON_MAX)
         {
            return SpriteType.SUMMON;
         }
         if(param1 >= SOUL_MIN && param1 <= SOUL_MAX)
         {
            return SpriteType.SOUL;
         }
         if(param1 >= GOD_MIN && param1 <= GOD_MAX)
         {
            return SpriteType.GOD;
         }
         if(param1 >= NPC_MIN && param1 <= NPC_MAX)
         {
            return SpriteType.NPC;
         }
         if(param1 >= OGRE_MIN && param1 <= OGRE_MAX)
         {
            _loc2_ = RoleXMLInfo.getResID(param1);
            if(PlayerOrgeXMLInfo.isPlayerOrge(param1) || PlayerOrgeXMLInfo.isPlayerOrge(_loc2_))
            {
               return SpriteType.PLAYER_OGRE;
            }
            return SpriteType.OGRE;
         }
         if(param1 >= SOLID_MIN && param1 <= SOLID_MAX)
         {
            return SpriteType.SOLID;
         }
         if(param1 >= HIDDEN_MIN && param1 <= HIDDEN_Z_STOP_MAX)
         {
            return SpriteType.Z_HIDDEN_STOP;
         }
         if(param1 >= CARRIER_MIN && param1 <= CARRIER_MAX)
         {
            return SpriteType.CARRIER;
         }
         if(param1 >= HIDDEN_Z_ANIMAT_MIN && param1 <= HIDDEN_Z_MAX)
         {
            return SpriteType.Z_HIDDEN_ANIMAT;
         }
         if(param1 >= HIDDEN_NONE_MIN && param1 <= HIDDEN_NONE_STOP_MAX)
         {
            return SpriteType.HIDDEN_STOP;
         }
         if(param1 >= HIDDEN_NONE_ANIMAT_MIN && param1 <= HIDDEN_MAX)
         {
            return SpriteType.HIDDEN_ANIMAT;
         }
         if(param1 >= TREASURE_MIN && param1 <= TREASURE_MAX)
         {
            return SpriteType.TREASURE_BOX;
         }
         if(param1 >= MINIROOM_MIN && param1 <= MINIROOM_MAX)
         {
            return SpriteType.ROOM_ELEMENTS;
         }
         return SpriteType.UNNKOWN;
      }
      
      override public function destroy() : void
      {
         clearTimeout(this._destroyTimeID);
         super.destroy();
         this._verticalRect = null;
         this._horizontalRect = null;
         this._centerPoint = null;
         this._pos = null;
         this._parent = null;
      }
      
      public function get spriteType() : int
      {
         return this._spriteType;
      }
      
      public function set spriteType(param1:int) : void
      {
         this._spriteType = param1;
      }
      
      public function get spriteID() : uint
      {
         return this._spriteID;
      }
      
      public function set spriteID(param1:uint) : void
      {
         this._spriteID = param1;
      }
      
      public function set pos(param1:Point) : void
      {
         if(!this._pos)
         {
            this._pos = new Point();
         }
         if(!this._pos.equals(param1))
         {
            if(this._pos.y != param1.y)
            {
               this.upDateDepth();
            }
            this._pos.x = param1.x;
            this._pos.y = param1.y;
            super.x = param1.x;
            super.y = param1.y - this._h;
            this.dispatchMoveEvent();
         }
      }
      
      public function get pos() : Point
      {
         if(this._pos)
         {
            return this._pos.clone();
         }
         return null;
      }
      
      override public function set x(param1:Number) : void
      {
         if(super.x != param1)
         {
            super.x = param1;
            this._pos.x = param1;
            this.dispatchMoveEvent();
         }
      }
      
      override public function get x() : Number
      {
         return this._pos.x;
      }
      
      override public function set y(param1:Number) : void
      {
         if(super.y != param1)
         {
            this._pos.y = param1;
            super.y = param1 - this._h;
            this.upDateDepth();
            this.dispatchMoveEvent();
         }
      }
      
      override public function get y() : Number
      {
         return this._pos.y;
      }
      
      public function set h(param1:Number) : void
      {
         this._h = param1;
         super.y = this._pos.y - this._h;
      }
      
      public function get h() : Number
      {
         return this._h;
      }
      
      public function get sprite() : Sprite
      {
         return this;
      }
      
      public function set direction(param1:String) : void
      {
         if(param1 == null || param1 == "")
         {
            return;
         }
         this._direction = param1;
         this.dispatchDirectionEvent();
      }
      
      public function get direction() : String
      {
         return this._direction;
      }
      
      public function get centerPoint() : Point
      {
         this._centerPoint.x = this.x - _length / 2;
         this._centerPoint.y = this.y - _height / 2;
         return this._centerPoint;
      }
      
      public function get verticalRect() : Rectangle
      {
         this._verticalRect.x = this.x - _length / 2;
         this._verticalRect.y = this.y - _height;
         this._verticalRect.width = _length;
         this._verticalRect.height = _height;
         return this._verticalRect;
      }
      
      public function get horizontalRect() : Rectangle
      {
         var _loc1_:Number = _width / 2;
         this._horizontalRect.x = this.x - _loc1_;
         this._horizontalRect.y = this.y - _loc1_;
         this._horizontalRect.width = _width;
         this._horizontalRect.height = _height;
         return this._horizontalRect;
      }
      
      public function set depthEnabled(param1:Boolean) : void
      {
         this._depthEnabled = param1;
      }
      
      public function get depthEnabled() : Boolean
      {
         return this._depthEnabled;
      }
      
      public function addPos(param1:Point) : void
      {
         if(param1.length == 0)
         {
            return;
         }
         this._pos = this._pos.add(param1);
         super.x = this._pos.x;
         super.y = this._pos.y - this._h;
         this.dispatchMoveEvent();
      }
      
      public function subtractPos(param1:Point) : void
      {
         if(param1.length == 0)
         {
            return;
         }
         this._pos = this._pos.subtract(param1);
         super.x = this._pos.x;
         super.y = this._pos.y - this._h;
         this.dispatchMoveEvent();
      }
      
      public function upDateDepth() : void
      {
         if(this._depthEnabled)
         {
            if(parent)
            {
               DepthManager.swapDepth(this,this.y);
            }
         }
      }
      
      public function show() : void
      {
         if(this._parent)
         {
            if(!this._parent.contains(this))
            {
               this.visible = true;
               this._parent.addChild(this);
            }
         }
      }
      
      public function hide() : void
      {
         DisplayUtil.removeForParent(this,false);
      }
      
      public function delayDestroy(param1:uint) : void
      {
         clearTimeout(this._destroyTimeID);
         this._destroyTimeID = setTimeout(this.destroy,param1);
      }
      
      override protected function onAddedToStage(param1:Event) : void
      {
         super.onAddedToStage(param1);
         this._parent = parent;
         this.h = 0;
         this.upDateDepth();
      }
      
      protected function dispatchMoveEvent() : void
      {
         if(hasEventListener(MoveEvent.MOVE))
         {
            dispatchEvent(new MoveEvent(MoveEvent.MOVE,this._pos.clone()));
         }
      }
      
      protected function dispatchDirectionEvent() : void
      {
         if(hasEventListener(DirectionEvent.DIRECTION_CHANGE))
         {
            dispatchEvent(new DirectionEvent(DirectionEvent.DIRECTION_CHANGE,this._direction));
         }
      }
   }
}

