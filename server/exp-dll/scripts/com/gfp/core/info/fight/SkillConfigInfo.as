package com.gfp.core.info.fight
{
   import org.taomee.ds.HashMap;
   
   public class SkillConfigInfo
   {
      
      public var id:uint;
      
      public var resID:uint;
      
      public var type:int;
      
      public var caromID:uint;
      
      public var turnBackCarom:uint;
      
      public var airID:uint;
      
      public var runID:uint;
      
      public var name:String = "";
      
      public var levels:HashMap = new HashMap();
      
      public var levelsObj:Object = {};
      
      public var roleType:uint;
      
      public var autoConfig:uint;
      
      public var baseMpPer:uint;
      
      public var basePercent:uint;
      
      public var stepPercent:uint;
      
      public var addType:uint;
      
      public var addStart:uint;
      
      public var addStep:uint;
      
      public var baseExtra:uint;
      
      public var stepExtra:uint;
      
      public var preSkill:Array;
      
      public var learnItem:int;
      
      public var useEffect:int;
      
      public var funcType:int;
      
      public var isLoop:Boolean;
      
      public var bruiseMonsterActionID:int;
      
      public var extraEffects:Vector.<SkillExtraEffectInfo>;
      
      public function SkillConfigInfo()
      {
         super();
      }
      
      public function get maxLevel() : int
      {
         return this.levels.length;
      }
      
      public function initLevels() : void
      {
         var _loc1_:Object = null;
         for(_loc1_ in this.levelsObj)
         {
            this.levels.add(_loc1_,this.levelsObj[_loc1_]);
         }
      }
   }
}

