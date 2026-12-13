package com.gfp.core.info.fight
{
   public class BuffConfigInfo
   {
      
      public var id:uint;
      
      public var buffType:uint;
      
      public var buffViewID:uint;
      
      public var buffName:String;
      
      public var buffLayer:uint;
      
      public var buffAlign:uint;
      
      public var buffExec:String;
      
      public var isIconBuff:Boolean;
      
      public var isEffectBuff:Boolean;
      
      public var extraEffects:Vector.<SkillExtraEffectInfo>;
      
      public var isChangeViewBuff:Boolean;
      
      public function BuffConfigInfo(param1:XML = null)
      {
         var _loc2_:XMLList = null;
         var _loc3_:XML = null;
         super();
         if(param1)
         {
            this.id = uint(param1.@id);
            this.buffType = uint(param1.@buffType);
            this.buffViewID = uint(param1.@view);
            this.buffLayer = uint(param1.@layer);
            this.buffAlign = uint(param1.@align);
            this.buffName = String(param1.@name);
            this.buffExec = String(param1.@exec);
            this.isIconBuff = uint(param1.@isIconBuff) == 1;
            this.isEffectBuff = uint(param1.@isEffectBuff) == 1;
            this.isChangeViewBuff = uint(param1.@isChangeViewBuff) == 1;
            _loc2_ = param1.elements("ExtraEffect");
            if(_loc2_.length())
            {
               this.extraEffects = new Vector.<SkillExtraEffectInfo>();
               for each(_loc3_ in _loc2_)
               {
                  this.extraEffects.push(new SkillExtraEffectInfo(_loc3_));
               }
            }
         }
      }
   }
}

