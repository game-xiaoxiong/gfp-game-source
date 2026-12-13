package com.gfp.core.ui.tips
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.config.xml.SuitXMLInfo;
   import com.gfp.core.info.EquiptSkillAdditionInfo;
   import com.gfp.core.info.SubSuitInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.ui.ItemInfoTip;
   import com.gfp.core.utils.StrengthenNumUtil;
   import com.gfp.core.utils.TextFormatUtil;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import org.taomee.ds.HashMap;
   import org.taomee.utils.DisplayUtil;
   
   public class CommEquipTips extends BaseTips
   {
      
      private static var _arrFormat:Array;
      
      private static var strengthenStartEmptyMC:MovieClip;
      
      private static var strengthenStartArr:Array = new Array();
      
      private static var strengthenMoonArr:Array = new Array();
      
      private static var strengthenCrownArr:Array = new Array();
      
      private static const propertyNameMap:Dictionary = new Dictionary();
      
      propertyNameMap["strength"] = CoreLanguageDefine.ITEM_INFO_TIP_ARR[3];
      propertyNameMap["agility"] = CoreLanguageDefine.ITEM_INFO_TIP_ARR[4];
      propertyNameMap["bodyQuality"] = CoreLanguageDefine.ITEM_INFO_TIP_ARR[5];
      propertyNameMap["hp"] = "HP";
      propertyNameMap["mp"] = "MP";
      propertyNameMap["addHp"] = CoreLanguageDefine.ITEM_INFO_TIP_ARR[6];
      propertyNameMap["addMp"] = CoreLanguageDefine.ITEM_INFO_TIP_ARR[7];
      propertyNameMap["hit"] = CoreLanguageDefine.ITEM_INFO_TIP_ARR[8];
      propertyNameMap["dodge"] = CoreLanguageDefine.ITEM_INFO_TIP_ARR[9];
      propertyNameMap["crit"] = CoreLanguageDefine.ITEM_INFO_TIP_ARR[10];
      propertyNameMap["atk"] = CoreLanguageDefine.ITEM_INFO_TIP_ARR[11];
      propertyNameMap["def"] = CoreLanguageDefine.ITEM_INFO_TIP_ARR[12];
      propertyNameMap["skillAtk"] = CoreLanguageDefine.ITEM_INFO_TIP_ARR[13];
      
      private var _levelAlertFormat:TextFormat;
      
      private var _levelNormalFormat:TextFormat;
      
      private var _strengthenBaseTextFormat:TextFormat = new TextFormat(null,12,65484);
      
      private var _strengthenBaseDefultTextFormat:TextFormat = new TextFormat(null,12,13217637);
      
      public function CommEquipTips(param1:*)
      {
         super(param1);
         _arrFormat = new Array();
         _arrFormat.push({
            "format":new TextFormat(null,16,16777215),
            "filters":[new GlowFilter(3342336,1,2,2)]
         });
         _arrFormat.push({
            "format":new TextFormat(null,16,52224),
            "filters":[new GlowFilter(3342336,1,2,2)]
         });
         _arrFormat.push({
            "format":new TextFormat(null,16,39423),
            "filters":[new GlowFilter(3342336,1,2,2)]
         });
         _arrFormat.push({
            "format":new TextFormat(null,16,16711935),
            "filters":[new GlowFilter(3342336,1,2,2)]
         });
         _arrFormat.push({
            "format":new TextFormat(null,16,16737792),
            "filters":[new GlowFilter(3342336,1,2,2)]
         });
         _arrFormat.push({
            "format":new TextFormat(null,16,16763904),
            "filters":[new GlowFilter(3342336,1,2,2)]
         });
         _arrFormat.push({
            "format":new TextFormat(null,16,16711680),
            "filters":[new GlowFilter(3342336,1,2,2)]
         });
         this._levelAlertFormat = new TextFormat(null,12,16737792);
         this._levelNormalFormat = new TextFormat(null,12,52479);
         initStrengthenRes();
      }
      
      private static function initStrengthenRes() : void
      {
         var _loc4_:MovieClip = null;
         var _loc5_:MovieClip = null;
         var _loc6_:MovieClip = null;
         var _loc1_:int = 0;
         while(_loc1_ < 9)
         {
            _loc4_ = UIManager.getMovieClip("tips_strengthenStartMC");
            strengthenStartArr[_loc1_] = _loc4_;
            _loc1_++;
         }
         var _loc2_:int = 0;
         while(_loc2_ < 11)
         {
            _loc5_ = UIManager.getMovieClip("tips_strengthenMoonMC");
            strengthenMoonArr[_loc2_] = _loc5_;
            _loc2_++;
         }
         var _loc3_:int = 0;
         while(_loc3_ < 12)
         {
            _loc6_ = UIManager.getMovieClip("tips_strengthenCrownMC");
            strengthenCrownArr[_loc3_] = _loc6_;
            _loc3_++;
         }
         strengthenStartEmptyMC = UIManager.getMovieClip("tips_strengthenStartEmptyMC");
      }
      
      private static function initCrown(param1:MovieClip) : void
      {
         var _loc3_:MovieClip = null;
         var _loc2_:int = 0;
         while(_loc2_ < 12)
         {
            _loc3_ = strengthenCrownArr[_loc2_];
            _loc3_.x = _loc2_ * _loc3_.width + 2;
            param1.addChild(_loc3_);
            _loc2_++;
         }
      }
      
      override public function setup() : void
      {
         mcContainer = new EquipTipPanel();
         ItemInfoTip.tipEquipSet(mcContainer as Sprite,this.info);
         addChild(mcContainer);
      }
      
      private function configStrengthenMC(param1:uint, param2:MovieClip) : void
      {
         var _loc3_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc5_:int = 0;
         var _loc6_:MovieClip = null;
         DisplayUtil.removeAllChild(param2);
         if(param1 == 0)
         {
            param2.addChild(strengthenStartEmptyMC);
         }
         if(param1 <= 9 && param1 > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < param1)
            {
               _loc4_ = strengthenStartArr[_loc3_];
               _loc4_.x = _loc3_ * _loc4_.width + 2;
               param2.addChild(_loc4_);
               _loc3_++;
            }
         }
         else if(param1 == 12)
         {
            initCrown(param2);
         }
         else if(param1 == 10 || param1 == 11)
         {
            _loc5_ = 0;
            while(_loc5_ < param1)
            {
               _loc6_ = strengthenMoonArr[_loc5_];
               _loc6_.x = _loc5_ * _loc6_.width + 2;
               param2.addChild(_loc6_);
               _loc5_++;
            }
         }
      }
      
      private function configTfView(param1:TextField, param2:TextField, param3:String, param4:DisplayObjectContainer) : TextField
      {
         var _loc5_:uint = 0;
         if(param3 != null && param3 != "")
         {
            param1.htmlText = param3;
            _loc5_ = param1.name == "tfStrengthenContent" ? uint(param1.numLines - 1) : uint(param1.numLines);
            param1.height = _loc5_ * 17.35 + 2;
            param1.y = param2.y + param2.height;
            param4.addChild(param1);
            return param1;
         }
         DisplayUtil.removeForParent(param1);
         return param2;
      }
      
      private function generateExpireStr(param1:SingleEquipInfo) : String
      {
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc2_:String = "";
         if(param1.endTimeInSecond > 0 && param1.endTimeInSecond < uint.MAX_VALUE)
         {
            _loc4_ = param1.endTimeInSecond - MainManager.loginTimeInSecond;
            _loc5_ = Math.floor(_loc4_ / 86400);
            _loc2_ = TextFormatUtil.substitute(CoreLanguageDefine.ITEM_INFO_TIP_ARR[15],_loc5_.toString());
            _loc3_ = 16711680;
         }
         else if(param1.endTimeInSecond == uint.MAX_VALUE)
         {
            _loc2_ = CoreLanguageDefine.ITEM_INFO_TIP_ARR[16];
            _loc3_ = 16776960;
         }
         if(_loc2_ != "")
         {
            _loc2_ = TextFormatUtil.getColorText(_loc2_,_loc3_);
         }
         return _loc2_;
      }
      
      private function getEquipBaseInfo(param1:SingleEquipInfo) : String
      {
         var _loc5_:uint = 0;
         var _loc6_:Array = null;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc2_:String = "";
         var _loc3_:String = ItemXMLInfo.getAttack(param1.itemID);
         if(_loc3_ != "" && _loc3_ != "0 0")
         {
            _loc5_ = StrengthenNumUtil.getEquiptStrengthenAtkAdd(param1);
            _loc6_ = _loc3_.split(" ");
            _loc7_ = uint(_loc6_[0]) + _loc5_;
            _loc8_ = uint(_loc6_[1]) + _loc5_;
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[11] + _loc6_[0] + " - " + _loc6_[1];
            if(_loc5_ > 0)
            {
               _loc2_ += "(+" + _loc5_ + ")";
            }
            _loc2_ += "\n";
         }
         var _loc4_:String = ItemXMLInfo.getDefense(param1.itemID);
         if(_loc4_ != "" && _loc4_ != "0")
         {
            _loc9_ = StrengthenNumUtil.getClothDefAdd(param1);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[12] + "：" + _loc4_;
            if(_loc9_ > 0)
            {
               _loc2_ += "(+" + _loc9_ + ")";
            }
            _loc2_ += "\n";
         }
         return this.removeTheLastNewLineToken(_loc2_);
      }
      
      private function getEquipAttributeInfo(param1:SingleEquipInfo) : String
      {
         var _loc4_:HashMap = null;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc10_:uint = 0;
         var _loc11_:int = 0;
         var _loc2_:String = "";
         var _loc3_:String = ItemXMLInfo.getStrength(param1.itemID);
         if(ItemXMLInfo.getEquipPart(param1.itemID) == ItemXMLInfo.EQUIPT_PART_WEAPON)
         {
            _loc4_ = StrengthenNumUtil.getWeaponSubjoinAdd(param1.itemID,param1.strengthenLV);
            _loc8_ = _loc4_.getKey("agility") == null ? 0 : uint(_loc4_.getKey("agility"));
            _loc9_ = _loc4_.getKey("strength") == null ? 0 : uint(_loc4_.getKey("strength"));
            _loc10_ = _loc4_.getKey("hit") == null ? 0 : uint(_loc4_.getKey("hit"));
         }
         else
         {
            _loc4_ = StrengthenNumUtil.getClothoesSubjoinAdd(param1.itemID,param1.strengthenLV);
            _loc7_ = _loc4_.getKey("dodge") == null ? 0 : uint(_loc4_.getKey("dodge"));
            _loc5_ = _loc4_.getKey("bodyQuality") == null ? 0 : uint(_loc4_.getKey("bodyQuality"));
            _loc6_ = _loc4_.getKey("hp") == null ? 0 : uint(_loc4_.getKey("hp"));
            _loc11_ = _loc4_.getKey("liqi");
         }
         if(_loc3_ != "" && _loc3_ != "0")
         {
            _loc9_ += uint(_loc3_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[3] + " + " + _loc9_ + "\n";
         }
         var _loc12_:String = ItemXMLInfo.getAgility(param1.itemID);
         if(_loc12_ != "" && _loc12_ != "0")
         {
            _loc8_ += uint(_loc12_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[4] + " + " + _loc8_ + "\n";
         }
         var _loc13_:String = ItemXMLInfo.getBodyQuality(param1.itemID);
         if(_loc13_ != "" && _loc13_ != "0")
         {
            _loc5_ += uint(_loc13_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[5] + " + " + _loc5_ + "\n";
         }
         var _loc14_:String = ItemXMLInfo.getStamina(param1.itemID);
         if(_loc14_ != "" && _loc14_ != "0")
         {
            _loc11_ += int(_loc14_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[18] + " + " + _loc11_ + "\n";
         }
         var _loc15_:String = ItemXMLInfo.getHPAddition(param1.itemID);
         if(_loc15_ != "" && _loc15_ != "0")
         {
            _loc2_ += "HP + " + _loc15_ + "\n";
         }
         var _loc16_:String = ItemXMLInfo.getMPAddition(param1.itemID);
         if(_loc16_ != "" && _loc16_ != "0")
         {
            _loc2_ += "MP + " + _loc16_ + "\n";
         }
         var _loc17_:int = ItemXMLInfo.getHPRecover(param1.itemID);
         if(_loc17_ > 0)
         {
            _loc6_ += uint(_loc17_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[6] + " + " + _loc6_ + "\n";
         }
         var _loc18_:int = ItemXMLInfo.getMPRecover(param1.itemID);
         if(_loc18_ > 0)
         {
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[7] + " + " + _loc18_ + "\n";
         }
         var _loc19_:String = ItemXMLInfo.getHitRate(param1.itemID);
         if(_loc19_ != "" && _loc19_ != "0")
         {
            _loc10_ += uint(_loc19_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[8] + " + " + _loc10_ + "\n";
         }
         var _loc20_:String = ItemXMLInfo.getDodge(param1.itemID);
         if(_loc20_ != "" && _loc20_ != "0")
         {
            _loc7_ += uint(_loc20_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[9] + " + " + _loc7_ + "\n";
         }
         var _loc21_:String = ItemXMLInfo.getCrit(param1.itemID);
         if(_loc21_ != "" && _loc21_ != "0")
         {
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[10] + " + " + _loc21_ + "\n";
         }
         return this.removeTheLastNewLineToken(_loc2_);
      }
      
      private function generateSuitContentStr(param1:int, param2:SingleEquipInfo, param3:UserInfo = null) : String
      {
         var _loc12_:int = 0;
         var _loc4_:uint = 11184810;
         var _loc5_:uint = 11184810;
         var _loc6_:int = int(ItemXMLInfo.getQualityLevel(param2.itemID));
         var _loc7_:TextFormat = _arrFormat[_loc6_ - 1].format as TextFormat;
         _loc5_ = uint(_loc7_.color);
         var _loc8_:Vector.<int> = SuitXMLInfo.getCloths(param1);
         var _loc9_:int = int(_loc8_.length);
         var _loc10_:String = "";
         var _loc11_:int = 0;
         while(_loc11_ < _loc9_)
         {
            _loc12_ = int(_loc8_[_loc11_]);
            if(this.checkWearedKindOfEquip(_loc12_,param3))
            {
               _loc10_ += this.generateColorHtmlStr(_loc5_,ItemXMLInfo.getName(_loc12_));
            }
            else
            {
               _loc10_ += this.generateColorHtmlStr(_loc4_,ItemXMLInfo.getName(_loc12_));
            }
            _loc10_ += "\n";
            _loc11_++;
         }
         return this.removeTheLastNewLineToken(_loc10_);
      }
      
      private function generateSuitAttributeStr(param1:int, param2:SingleEquipInfo, param3:UserInfo = null) : String
      {
         var _loc11_:SubSuitInfo = null;
         var _loc12_:String = null;
         var _loc13_:String = null;
         var _loc4_:uint = 65280;
         var _loc5_:uint = 11184810;
         var _loc6_:int = 0;
         _loc6_ = this.calculateWearedNumOfSuit(param1,param3);
         var _loc7_:Vector.<SubSuitInfo> = SuitXMLInfo.getSubSuitInfoVector(param1);
         var _loc8_:int = int(_loc7_.length);
         var _loc9_:String = "";
         var _loc10_:int = 0;
         while(_loc10_ < _loc8_)
         {
            _loc11_ = _loc7_[_loc10_];
            _loc9_ += "" + _loc11_.count + CoreLanguageDefine.ITEM_INFO_TIP_ARR[14];
            for(_loc12_ in propertyNameMap)
            {
               if(_loc11_[_loc12_])
               {
                  _loc9_ += propertyNameMap[_loc12_] + " + " + _loc11_[_loc12_];
               }
            }
            _loc13_ = this.getEquiptSkillAdditionStr(_loc11_);
            _loc9_ += _loc13_;
            if(_loc6_ >= _loc11_.count)
            {
               _loc9_ = this.generateColorHtmlStr(_loc4_,_loc9_);
            }
            else
            {
               _loc9_ = this.generateColorHtmlStr(_loc5_,_loc9_);
            }
            _loc9_ += "\n";
            _loc10_++;
         }
         return this.removeTheLastNewLineToken(_loc9_);
      }
      
      private function getEquiptSkillAdditionStr(param1:SubSuitInfo) : String
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc2_:String = "";
         var _loc3_:EquiptSkillAdditionInfo = param1.equiptSkillAdditionInfo;
         if(_loc3_)
         {
            _loc4_ = SkillXMLInfo.getName(_loc3_.skillID);
            if(_loc3_.cutCD > 0)
            {
               _loc5_ = TextFormatUtil.substitute(CoreLanguageDefine.ITEM_INFO_TIP_ARR[19],_loc3_.cutCD);
               _loc2_ = _loc4_ + _loc5_;
            }
            if(_loc3_.cutMp > 0)
            {
               _loc2_ = _loc4_ + CoreLanguageDefine.ITEM_INFO_TIP_ARR[20] + _loc3_.cutMp + "%";
            }
            if(_loc3_.attrDmg > 0)
            {
               _loc2_ = _loc4_ + CoreLanguageDefine.ITEM_INFO_TIP_ARR[21] + _loc3_.attrDmg + "%";
            }
            if(_loc3_.extraDmg > 0)
            {
               _loc2_ = _loc4_ + CoreLanguageDefine.ITEM_INFO_TIP_ARR[22] + _loc3_.extraDmg;
            }
         }
         return _loc2_;
      }
      
      private function generateSuitNameStr(param1:int, param2:SingleEquipInfo, param3:UserInfo = null) : String
      {
         if(param1 == 0)
         {
            return "";
         }
         var _loc4_:String = SuitXMLInfo.getName(param1);
         var _loc5_:int = 0;
         var _loc6_:int = int(SuitXMLInfo.getCloths(param1).length);
         var _loc7_:int = int(ItemXMLInfo.getQualityLevel(param2.itemID));
         var _loc8_:TextFormat = _arrFormat[_loc7_ - 1].format as TextFormat;
         var _loc9_:uint = uint(_loc8_.color);
         _loc5_ = this.calculateWearedNumOfSuit(param1,param3);
         return this.generateColorHtmlStr(_loc9_,_loc4_ + "(" + _loc5_ + "/" + _loc6_ + ")");
      }
      
      private function calculateWearedNumOfSuit(param1:int, param2:UserInfo = null) : int
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Vector.<int> = SuitXMLInfo.getCloths(param1);
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = int(_loc4_[_loc6_]);
            if(this.checkWearedKindOfEquip(_loc7_,param2))
            {
               _loc3_++;
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      private function checkWearedKindOfEquip(param1:int, param2:UserInfo = null) : Boolean
      {
         var _loc5_:SingleEquipInfo = null;
         if(param2 == null)
         {
            return false;
         }
         var _loc3_:Boolean = false;
         var _loc4_:Vector.<SingleEquipInfo> = param2.clothes;
         for each(_loc5_ in _loc4_)
         {
            if(param1 == _loc5_.itemID)
            {
               return true;
            }
         }
         return _loc3_;
      }
      
      private function generateDurationStr(param1:int, param2:int) : String
      {
         var _loc3_:String = "";
         var _loc4_:int = 50;
         var _loc5_:Number = param1 / (param2 * _loc4_);
         if(_loc5_ > 0.5)
         {
            _loc3_ = Math.ceil(param1 / _loc4_).toString() + "/" + param2.toString();
         }
         else
         {
            _loc3_ = Math.floor(param1 / _loc4_).toString() + "/" + param2.toString();
         }
         return _loc3_;
      }
      
      private function isShowStrengthenInfo(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:uint = ItemXMLInfo.getEquipPart(param1);
         if(_loc3_ != 2 && _loc3_ != 5 && _loc3_ != 10 && _loc3_ != 0)
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      private function generateColorHtmlStr(param1:uint, param2:String) : String
      {
         return "<font color=\'#" + param1.toString(16) + "\'>" + param2 + "</font>";
      }
      
      private function removeTheLastNewLineToken(param1:String) : String
      {
         return param1.substr(0,param1.length - 1);
      }
      
      public function get info() : SingleEquipInfo
      {
         return super._info as SingleEquipInfo;
      }
      
      override public function detory() : void
      {
         super.detory();
      }
   }
}

