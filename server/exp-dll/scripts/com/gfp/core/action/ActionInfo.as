package com.gfp.core.action
{
   import com.gfp.core.action.data.EffectInfo;
   import com.gfp.core.action.data.NodeInfo;
   
   public class ActionInfo
   {
      
      public var actionID:uint;
      
      public var skillID:uint;
      
      public var skillLv:uint;
      
      public var depHP:uint;
      
      public var depMP:uint;
      
      public var name:String;
      
      public var type:uint;
      
      public var subType:uint;
      
      public var space:uint;
      
      public var publicCDTime:int;
      
      public var cdTime:int;
      
      public var nodes:Array = [];
      
      public var effects:Array = [];
      
      public function ActionInfo()
      {
         super();
      }
      
      public function clone() : ActionInfo
      {
         var _loc2_:NodeInfo = null;
         var _loc3_:EffectInfo = null;
         var _loc1_:ActionInfo = new ActionInfo();
         _loc1_.actionID = this.actionID;
         _loc1_.skillID = this.skillID;
         _loc1_.skillLv = this.skillLv;
         _loc1_.depHP = this.depHP;
         _loc1_.depMP = this.depMP;
         _loc1_.name = this.name;
         _loc1_.type = this.type;
         _loc1_.space = this.space;
         _loc1_.subType = this.subType;
         _loc1_.publicCDTime = this.publicCDTime;
         _loc1_.cdTime = this.cdTime;
         for each(_loc2_ in this.nodes)
         {
            _loc1_.nodes.push(_loc2_.clone());
         }
         for each(_loc3_ in this.effects)
         {
            _loc1_.effects.push(_loc3_.clone());
         }
         return _loc1_;
      }
   }
}

