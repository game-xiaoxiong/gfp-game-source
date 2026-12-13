package com.gfp.core.info
{
   import com.gfp.core.info.fight.SkillInfo;
   
   public class RoleInfo
   {
      
      public var id:uint;
      
      public var name:String;
      
      public var color:uint;
      
      public var viewLevel:Array;
      
      public var fashionViewLv:Array;
      
      public var turnBackViewLv:Array;
      
      public var length:int;
      
      public var width:int;
      
      public var height:int;
      
      public var skillID:uint;
      
      public var otherSkills:Vector.<int>;
      
      public var beSkillID:uint;
      
      public var unBeSkillID:uint;
      
      public var turnBackSkillID:int;
      
      public var hp:int;
      
      public var mp:int;
      
      public var lv:uint;
      
      public var atk:int;
      
      public var atkDuration:int;
      
      public var defRate:int;
      
      public var hitRate:int;
      
      public var speed:Number;
      
      public var born:uint;
      
      public var hide:uint;
      
      public var visualField:Number;
      
      public var gradation:int;
      
      public var flag:int;
      
      public var type:int;
      
      public var resID:uint;
      
      public var desc:String;
      
      public var nextRide:uint;
      
      public var hideBloodBar:uint;
      
      public var keyBoardOpen:uint;
      
      public var from:String = "";
      
      public var layer:int;
      
      public var actorRun:int;
      
      public var stageEnable:Boolean;
      
      public var monsterSkill:Vector.<SkillInfo>;
      
      public var duration:int;
      
      public var awaysMov:Boolean;
      
      private var _getWay:String;
      
      private var _getpath:String;
      
      public function RoleInfo()
      {
         super();
      }
      
      public function get getWay() : String
      {
         return this._getWay;
      }
      
      public function set getWay(param1:String) : void
      {
         this._getWay = param1;
      }
      
      public function get getpath() : String
      {
         return this._getpath;
      }
      
      public function set getpath(param1:String) : void
      {
         this._getpath = param1;
      }
   }
}

