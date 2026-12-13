package com.gfp.core.info.fight
{
   import com.gfp.core.action.data.AttackInfo;
   import com.gfp.core.action.data.HitEffInfo;
   import com.gfp.core.action.data.RemoteInfo;
   import com.gfp.core.buff.BuffInfo;
   
   public class SkillLevelInfo
   {
      
      public var resID:int;
      
      public var lv:uint;
      
      public var name:String = "";
      
      public var useLv:uint;
      
      public var actionID:uint;
      
      public var desc:String = "";
      
      public var hp:uint;
      
      public var mp:uint;
      
      public var cd:int;
      
      public var cdFlag:int;
      
      public var needItem:Array;
      
      public var sp:uint;
      
      public var stars:uint;
      
      public var duration:int;
      
      public var coins:uint;
      
      public var attackInfo:AttackInfo;
      
      public var hitEffInfo:HitEffInfo;
      
      public var remoteInfos:Vector.<RemoteInfo>;
      
      public var buffInfo:BuffInfo;
      
      public var hitBuffInfo:BuffInfo;
      
      public var attriDamage:int;
      
      public var extraDamage:int;
      
      public var costSkillPoint:int;
      
      public var exHp:int;
      
      public var exMp:int;
      
      public var exAtk:int;
      
      public var exHit:int;
      
      public var exDef:int;
      
      public var exDodge:int;
      
      public var exCrit:int;
      
      public function SkillLevelInfo()
      {
         super();
      }
   }
}

