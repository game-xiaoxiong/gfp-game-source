package com.gfp.core.ui
{
   import com.gfp.core.Constant;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.JewelrySystemXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.config.xml.SuitXMLInfo;
   import com.gfp.core.info.EquiptSkillAdditionInfo;
   import com.gfp.core.info.JewelryInfo;
   import com.gfp.core.info.SubSuitInfo;
   import com.gfp.core.info.SummonInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.item.ItemNorInfo;
   import com.gfp.core.info.item.LegendEquipVO;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.manager.WeaponGildManager;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.utils.StrengthenNumUtil;
   import com.gfp.core.utils.TextFormatUtil;
   import com.gfp.core.utils.UINumberUtil;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.setTimeout;
   import org.taomee.ds.HashMap;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.StringUtil;
   
   public class ItemInfoTip
   {
      
      private static var _tipMC:Sprite;
      
      private static var _equipTipMy:Sprite;
      
      private static var _equipTip:Sprite;
      
      private static var _itemTip:Sprite;
      
      private static var _itemComposeTip:Sprite;
      
      private static var _mallPackageTip:Sprite;
      
      private static var _mallTipWithModel:Sprite;
      
      private static var _compareContainer:Sprite;
      
      private static var _arrFormat:Array;
      
      private static var _levelAlertFormat:TextFormat;
      
      private static var _levelNormalFormat:TextFormat;
      
      private static var _intervalCode:uint;
      
      private static var _jewelryItemIcons:Vector.<ItemIcon>;
      
      private static var _jewelryItemIconsMY:Vector.<ItemIcon>;
      
      private static var _strengthenBaseTextFormat:TextFormat = new TextFormat(null,12,65484);
      
      private static var _strengthenBaseDefultTextFormat:TextFormat = new TextFormat(null,12,13217637);
      
      private static var PART:Object = {
         1:"帽子",
         2:"项链",
         3:"护手",
         4:"武器",
         5:"戒指",
         6:"衣服",
         7:"腰带",
         8:"护腿",
         9:"鞋子",
         10:"护符",
         11:"坐骑",
         21:"头部",
         22:"手部",
         23:"武器",
         24:"翅膀",
         25:"衣服",
         26:"腰带",
         27:"裤子",
         28:"鞋子",
         29:"背景卡"
      };
      
      private static const GILD_SKILL_DESCRIBE:Array = ["解除眩晕","解除冰冻","解除减速"];
      
      private static const propertyNameMap:Dictionary = new Dictionary();
      
      private static var tipEwuiptInfo:SingleEquipInfo = new SingleEquipInfo();
      
      private static var tipItemInfo:SingleItemInfo = new SingleItemInfo();
      
      setup();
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
      
      public function ItemInfoTip()
      {
         super();
      }
      
      public static function setup() : void
      {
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
         _levelAlertFormat = new TextFormat(null,12,16737792);
         _levelNormalFormat = new TextFormat(null,12,52479);
      }
      
      public static function getFormats() : Array
      {
         return _arrFormat;
      }
      
      public static function setEquipIntervalTip(param1:SingleEquipInfo, param2:UserInfo = null) : void
      {
         _intervalCode = setTimeout(showEquip,500,param1,param2);
      }
      
      public static function setEquipIntervalComparisonTip(param1:SingleEquipInfo) : void
      {
         _intervalCode = setTimeout(showEquipCompareCheck,500,param1);
      }
      
      public static function setItemIntervalTip(param1:SingleItemInfo) : void
      {
         _intervalCode = setTimeout(showItem,500,param1);
      }
      
      public static function tipEquipSet(param1:Sprite, param2:SingleEquipInfo, param3:Boolean = false, param4:UserInfo = null) : void
      {
         var _loc7_:String = null;
         var _loc12_:String = null;
         var _loc43_:DisplayObject = null;
         var _loc44_:String = null;
         var _loc53_:int = 0;
         var _loc54_:TextFormat = null;
         var _loc55_:int = 0;
         var _loc56_:int = 0;
         var _loc57_:int = 0;
         var _loc5_:ItemIcon = param1["mainIcon"] ? param1["mainIcon"].getChildByName("mainIcon") as ItemIcon : null;
         if(_loc5_)
         {
            _loc5_.setID(param2.itemID);
         }
         var _loc6_:String = ItemXMLInfo.getName(param2.itemID);
         if(param3)
         {
            _loc7_ = CoreLanguageDefine.ITEM_INFO_TIP_ARR[0];
         }
         var _loc8_:String = ItemXMLInfo.getDescription(param2.itemID);
         var _loc9_:String = getEquipBaseInfo(param2);
         var _loc10_:String = getEquipAttributeInfo(param2);
         var _loc11_:String = CoreLanguageDefine.ITEM_INFO_TIP_ARR[1] + (ItemXMLInfo.isTurnBack(param2.itemID) ? "转生" : "") + ItemXMLInfo.getUserLevel(param2.itemID);
         var _loc13_:uint = ItemXMLInfo.getEquipPart(param2.itemID);
         if(_loc13_ == ItemXMLInfo.EQUIPT_PART_WEAPON)
         {
            _loc12_ = StrengthenNumUtil.getWeaponSubjoinAddStr(param2);
         }
         else if(isShowStrengthenInfo(param2.itemID))
         {
            _loc12_ = StrengthenNumUtil.getClothoesSubjoinAddStr(param2);
         }
         if(MainManager.actorInfo.lv >= uint(ItemXMLInfo.getUserLevel(param2.itemID)))
         {
            _loc11_ = generateColorHtmlStr(uint(_levelNormalFormat.color),_loc11_);
         }
         else
         {
            _loc11_ = generateColorHtmlStr(uint(_levelAlertFormat.color),_loc11_);
         }
         var _loc14_:String = ItemXMLInfo.getDuration(param2.itemID).toString();
         var _loc15_:String = "";
         if(uint(_loc14_) != 0)
         {
            _loc15_ = CoreLanguageDefine.ITEM_INFO_TIP_ARR[2] + generateDurationStr(param2.duration,parseInt(_loc14_));
         }
         if(param2.leftTime == 0 && param2.duration == 0)
         {
            _loc15_ = "";
         }
         var _loc16_:String = "";
         var _loc17_:int = int(SuitXMLInfo.getIDForItem(param2.itemID));
         var _loc18_:String = generateSuitNameStr(_loc17_,param2,param4);
         var _loc19_:String = generateSuitContentStr(_loc17_,param2,param4);
         var _loc20_:String = generateSuitAttributeStr(_loc17_,param2,param4);
         var _loc21_:MovieClip = param1["mcRole"];
         if(_loc21_)
         {
            _loc53_ = int(ItemXMLInfo.getCatID(param2.itemID));
            if(_loc53_ == ItemXMLInfo.JEWELRY_CAT || ItemXMLInfo.isMagicWeapon(param2.itemID))
            {
               _loc21_.visible = false;
            }
            else
            {
               _loc21_.visible = true;
               if(_loc53_ == Constant.ROLE_MAGIC)
               {
                  _loc21_.gotoAndStop(ItemXMLInfo.getEquipCot(param2.itemID));
               }
               else
               {
                  _loc21_.gotoAndStop(ItemXMLInfo.getCatID(param2.itemID));
               }
            }
         }
         var _loc22_:TextField = param1["tfName"];
         var _loc23_:TextField = param1["tfOwns"];
         var _loc24_:TextField = param1["tfDesc"];
         var _loc25_:TextField = param1["tfExpired"];
         var _loc26_:TextField = param1["tfBase2"];
         var _loc27_:TextField = param1["tfAttribute"];
         var _loc28_:TextField = param1["tfLevel"];
         var _loc29_:TextField = param1["tfWear"];
         var _loc30_:TextField = param1["tfEmbed"];
         var _loc31_:TextField = param1["tfSuitName"];
         var _loc32_:TextField = param1["tfSuitContent"];
         var _loc33_:TextField = param1["tfSuitAttribute"];
         var _loc34_:TextField = param1["tfExpire"];
         var _loc35_:TextField = param1["tfStrengthenLV"];
         var _loc36_:TextField = param1["tfStrengthenContent"];
         var _loc37_:MovieClip = param1["strengthenMC"];
         var _loc38_:TextField = param1["tradeTxt"];
         var _loc39_:TextField = param1["tfEnchanted"];
         var _loc40_:TextField = param1["tfPart"];
         if(param2.strengthenLV > 0)
         {
            _loc35_.text = "+" + param2.strengthenLV;
         }
         else
         {
            _loc35_.text = "";
         }
         UINumberUtil.formatSpriteNumber(ItemManager.calcEquipScore(param2),4,param1["scoreMC"]);
         var _loc41_:int = int(ItemXMLInfo.getQualityLevel(param2.itemID));
         if(_loc41_ > 0 && _loc41_ < 8)
         {
            _loc54_ = _arrFormat[_loc41_ - 1].format as TextFormat;
            _loc22_.defaultTextFormat = _loc54_;
            _loc22_.filters = _arrFormat[_loc41_ - 1].filters as Array;
         }
         _loc28_.htmlText = _loc11_;
         var _loc42_:MovieClip = param1["vipMC"];
         _loc42_.visible = ItemXMLInfo.getVipOnly(param2.itemID);
         _loc22_.text = _loc6_;
         if(MainManager.actorInfo.clothes.indexOf(param2) != -1)
         {
            _loc23_.text = "已装备";
            param1.addChild(_loc23_);
         }
         else
         {
            DisplayUtil.removeForParent(_loc23_);
         }
         if(param2.isTradeable())
         {
            _loc44_ = TextFormatUtil.getColorText("可交易",2289152);
         }
         else
         {
            _loc44_ = TextFormatUtil.getColorText("不可交易",16711680);
         }
         _loc44_ += " ";
         if(param2.isRonglianable())
         {
            _loc44_ += TextFormatUtil.getColorText("可熔炼",2289152);
         }
         else
         {
            _loc44_ += TextFormatUtil.getColorText("不可熔炼",16711680);
         }
         _loc44_ += "  ";
         if(param2.classType != 0 && param2.classValue != 0)
         {
            _loc44_ += TextFormatUtil.getColorText("附魔:",16776960) + TextFormatUtil.getColorText(Constant.CLASS_NAMES[param2.classType - 1],16711680) + " " + TextFormatUtil.getColorText("点数:",16776960) + TextFormatUtil.getColorText(param2.classValue.toString(),16711680);
         }
         else
         {
            _loc55_ = ItemXMLInfo.getClassId(param2.itemID);
            _loc56_ = ItemXMLInfo.getClassPoint(param2.itemID);
            if(_loc55_ != 0 && _loc56_ != 0)
            {
               _loc44_ += TextFormatUtil.getColorText("属性:",16776960) + TextFormatUtil.getColorText(Constant.CLASS_NAMES[_loc55_ - 1],16711680) + " " + TextFormatUtil.getColorText("点数:",16776960) + TextFormatUtil.getColorText(_loc56_.toString(),16711680);
            }
         }
         _loc38_.htmlText = _loc44_;
         if(isShowStrengthenInfo(param2.itemID) && param2.strengthenLV > 0)
         {
            configStrengthenMC(param2.strengthenLV,_loc37_);
            param1.addChild(_loc37_);
            param1["lineMC0"].y = 165;
         }
         else
         {
            DisplayUtil.removeForParent(_loc37_);
            param1["lineMC0"].y = 145;
         }
         _loc43_ = param1["lineMC0"];
         var _loc45_:int = 8;
         _loc9_ = (_loc9_ == "" ? "" : _loc9_ + "\n") + _loc10_;
         if(_loc9_ != "")
         {
            param1["tfBase1"].y = param1["lineMC0"].y;
            _loc43_ = configTfView(param1["tfBase1"],_loc43_,"基础属性：",param1,_loc45_);
            _loc43_ = configTfView(_loc26_,_loc43_,_loc9_,param1,-2);
         }
         else
         {
            DisplayUtil.removeForParent(param1["tfBase1"]);
            DisplayUtil.removeForParent(_loc26_);
         }
         if(param2.gildSkillID > 0)
         {
            _loc43_ = configTfView(param1["gildLabel"],_loc43_,"镀金效果：\n攻击力+" + WeaponGildManager.instance.getAddAtk(param2.itemID) + "\n掌握技能：" + GILD_SKILL_DESCRIBE[param2.gildSkillID % 10 - 1],param1,-2);
         }
         else
         {
            DisplayUtil.removeForParent(param1["gildLabel"]);
         }
         if(_loc12_ != null)
         {
            _loc12_ = getStrengthAdd(param2) + _loc12_;
         }
         var _loc46_:int = 0;
         if(_loc12_ != "" && _loc12_ != null)
         {
            _loc12_ = _loc12_.replace(new RegExp("\n</font>","g"),"</font>\n");
            _loc12_ = removeTheLastNewLineToken(_loc12_);
            _loc43_ = configTfView(param1["tfStrengthenContent1"],_loc43_,"强化属性：",param1,_loc45_);
            _loc43_ = configTfView(_loc36_,_loc43_,_loc12_,param1,-5);
         }
         else
         {
            DisplayUtil.removeForParent(param1["tfStrengthenContent1"]);
            DisplayUtil.removeForParent(_loc36_);
         }
         param1["lineMC1"].y = _loc43_.y + _loc43_.height;
         _loc43_ = param1["lineMC1"];
         if(initJewelry(param1,param2,param1 == _equipTip ? _jewelryItemIcons : _jewelryItemIconsMY,_loc43_) == 0)
         {
            param1["lineMC1"].visible = false;
            param1["lineMC2"].y = param1["lineMC1"].y;
            DisplayUtil.removeForParent(param1["lineMC1"]);
         }
         else
         {
            param1["lineMC1"].visible = true;
            param1["lineMC2"].y = param1["jewelryItem4"].y + 29;
         }
         _loc43_ = param1["lineMC2"];
         var _loc47_:String = "";
         if(param2.skillID != 0 && param2.skillRate != 0)
         {
            _loc57_ = SkillXMLInfo.getType(param2.skillID);
            if(_loc57_ == 1)
            {
               _loc47_ += TextFormatUtil.substitute(CoreLanguageDefine.ITEM_INFO_TIP_ARR[24],SkillXMLInfo.getName(param2.skillID),param2.skillRate) + "\n";
            }
            else
            {
               _loc47_ += TextFormatUtil.substitute(CoreLanguageDefine.ITEM_INFO_TIP_ARR[23],SkillXMLInfo.getName(param2.skillID),param2.skillRate) + "\n";
            }
         }
         if(_loc47_ != "")
         {
            _loc43_ = configTfView(param1["tfRefine"],_loc43_,_loc47_,param1,_loc46_ + _loc45_);
         }
         else
         {
            DisplayUtil.removeForParent(param1["tfRefine"]);
         }
         var _loc48_:String = getEquipEnchantedInfo(param2);
         if(_loc48_ != "")
         {
            _loc43_ = configTfView(param1["tfEnchanted1"],_loc43_,"魔化效果：",param1,_loc46_ + _loc45_);
            _loc43_ = configTfView(_loc39_,_loc43_,getEquipEnchantedInfo(param2),param1);
         }
         else
         {
            DisplayUtil.removeForParent(param1["tfEnchanted1"]);
            DisplayUtil.removeForParent(_loc39_);
         }
         if(_loc47_ == "" && _loc48_ == "")
         {
            param1["lineMC3"].visible = false;
            DisplayUtil.removeForParent(param1["lineMC3"]);
         }
         else
         {
            param1["lineMC3"].y = _loc43_.y + _loc43_.height;
            param1["lineMC3"].visible = true;
            _loc43_ = param1["lineMC3"];
         }
         _loc40_.text = "部位：" + PART[_loc13_];
         if(_loc53_ == Constant.ROLE_MAGIC && _loc13_ == 24)
         {
            _loc40_.text = "部位：饰品";
         }
         _loc29_.text = _loc15_;
         var _loc49_:String = generateExpireStr(param2);
         if(_loc49_ != "")
         {
            _loc43_ = configTfView(_loc34_,_loc43_,_loc49_,param1);
         }
         else
         {
            DisplayUtil.removeForParent(_loc34_);
         }
         if(StringUtil.trim(_loc8_) != "")
         {
            _loc43_ = configTfView(_loc24_,_loc43_,_loc8_,param1,_loc45_);
         }
         else
         {
            DisplayUtil.removeForParent(_loc24_);
         }
         var _loc50_:String = ItemXMLInfo.getExpiredTime(param2.itemID);
         if((Boolean(_loc50_)) && StringUtil.trim(_loc50_) != "")
         {
            _loc50_ = getTimeStr(_loc50_);
            _loc43_ = configTfView(_loc25_,_loc43_,_loc50_,param1,_loc45_);
         }
         else
         {
            DisplayUtil.removeForParent(_loc25_);
         }
         var _loc51_:Sprite = param1["bgMC"];
         if(_loc51_)
         {
            _loc51_.height = _loc43_.y + _loc43_.height + 4;
         }
         _loc51_ = param1["bgMC1"];
         if(_loc17_ > 0)
         {
            param1.addChild(_loc51_);
            _loc31_.htmlText = _loc18_;
            param1.addChild(_loc31_);
            _loc43_ = _loc31_;
            _loc43_ = configTfView(_loc32_,_loc43_,_loc19_,param1);
            _loc43_ = configTfView(_loc33_,_loc43_,_loc20_,param1);
            _loc51_.height = _loc43_.y + _loc43_.height + 4;
         }
         else
         {
            DisplayUtil.removeForParent(_loc51_);
            DisplayUtil.removeForParent(_loc31_);
            DisplayUtil.removeForParent(_loc32_);
            DisplayUtil.removeForParent(_loc33_);
         }
         var _loc52_:int = _loc17_ > 0 ? int(_loc51_.y + _loc51_.height) : 0;
         if(setLegendInfo(param2,param1["legendMC"]))
         {
            param1["legendMC"].y = _loc52_;
            param1.addChild(param1["legendMC"]);
            _loc52_ += param1["legendMC"].height;
         }
         else
         {
            DisplayUtil.removeForParent(param1["legendMC"]);
         }
         _loc21_.parent.addChild(_loc21_);
      }
      
      private static function setLegendInfo(param1:SingleEquipInfo, param2:Sprite) : Boolean
      {
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc11_:TextFormat = null;
         var _loc3_:ItemNorInfo = ItemXMLInfo.getItemInfo(param1.itemID);
         param1.legendValue1 = param1.legendValue1 || _loc3_.legendValue1;
         param1.legendValue2 = param1.legendValue2 || _loc3_.legendValue2;
         param1.legendValue3 = param1.legendValue3 || _loc3_.legendValue3;
         var _loc4_:LegendEquipVO = ItemXMLInfo.getLegendEquipVO(param1.legendValue1);
         var _loc5_:LegendEquipVO = ItemXMLInfo.getLegendEquipVO(param1.legendValue2);
         var _loc6_:LegendEquipVO = ItemXMLInfo.getLegendEquipVO(param1.legendValue3);
         if(_loc4_ != null || _loc5_ != null || _loc6_ != null)
         {
            _loc7_ = int(ItemXMLInfo.getQualityLevel(param1.itemID));
            _loc8_ = "";
            if(_loc7_ > 0 && _loc7_ < 8)
            {
               _loc11_ = _arrFormat[_loc7_ - 1].format as TextFormat;
               _loc8_ = _loc11_.color.toString(16);
            }
            _loc9_ = "<font color=\'#" + _loc8_ + "\'>" + ItemXMLInfo.getName(param1.itemID) + "</font>\n";
            if(_loc4_ != null)
            {
               _loc9_ += "<font color=\'#66FFFF\'>特效" + ++_loc10_ + "：" + _loc4_.name + "</font>\n" + _loc4_.desc + "\n\n";
            }
            if(_loc5_ != null)
            {
               _loc9_ += "<font color=\'#66FFFF\'>特效" + ++_loc10_ + "：" + _loc5_.name + "</font>\n" + _loc5_.desc + "\n\n";
            }
            if(_loc6_ != null)
            {
               _loc9_ += "<font color=\'#66FFFF\'>特效" + ++_loc10_ + "：" + _loc6_.name + "</font>\n" + _loc6_.desc + "\n\n";
            }
            _loc9_ = StringUtil.trim(_loc9_);
            param2["tfDesc"].htmlText = _loc9_;
            param2["tfDesc"].height = param2["tfDesc"].textHeight + 10;
            param2["bgMC"].height = param2["tfDesc"].height + 25;
            return true;
         }
         return false;
      }
      
      private static function getTimeStr(param1:String) : String
      {
         var _loc2_:Array = param1.split(" ");
         var _loc3_:Array = _loc2_[0].split("-");
         var _loc4_:Array = _loc2_[1].split(":");
         return "该物品将于" + _loc3_[0] + "年" + _loc3_[1] + "月" + _loc3_[2] + "日" + _loc4_[0] + "时" + _loc4_[1] + "分删除";
      }
      
      private static function initJewelry(param1:Sprite, param2:SingleEquipInfo, param3:Vector.<ItemIcon>, param4:DisplayObject) : int
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:JewelryInfo = null;
         if(param2 == null || param2.qualityLevel > 6 || param2.qualityLevel == 1 || param2.part >= 10 || param2.part == 2 || param2.part == 5 || ItemXMLInfo.isMagicWeapon(param2.itemID))
         {
            param1["tfJewelry"].visible = false;
            DisplayUtil.removeForParent(param1["tfJewelry"]);
            _loc5_ = 0;
            while(_loc5_ < 5)
            {
               param1["jewelryItem" + _loc5_].visible = false;
               param1["jewelryItem" + _loc5_].gotoAndStop(2);
               param1["jewelryItem" + _loc5_]["icon"].visible = false;
               param1["jewelryItem" + _loc5_]["itemNameLabel"].visible = false;
               param1["jewelryItem" + _loc5_]["propertyLabel"].visible = false;
               param1["jewelryItem" + _loc5_]["notInLabel"].visible = false;
               param1["jewelryItem" + _loc5_]["notOpenLabel"].visible = true;
               param1["jewelryItem" + _loc5_]["notOpenLabel"].text = ItemXMLInfo.getEquipQualitColor(Math.max(2,_loc5_ + 1)) + "色装备将开启第" + (_loc5_ + 1) + "个珠宝孔";
               DisplayUtil.removeForParent(param1["jewelryItem" + _loc5_]);
               if(param3)
               {
                  param3[_loc5_].clear();
               }
               _loc5_++;
            }
            return 0;
         }
         param1["tfJewelry"].visible = true;
         param1.addChild(param1["tfJewelry"]);
         _loc6_ = param4.y + 2 - param1["tfJewelry"].y;
         param1["tfJewelry"].y += _loc6_;
         _loc7_ = Math.min(param2.qualityLevel,5);
         _loc8_ = Math.min(param2.jewelrys.length,5);
         _loc5_ = 0;
         while(_loc5_ < 5)
         {
            param1["jewelryItem" + _loc5_].visible = true;
            param1["jewelryItem" + _loc5_].y += _loc6_;
            param1.addChild(param1["jewelryItem" + _loc5_]);
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc8_)
         {
            if(param2.jewelrys[_loc5_] > 0)
            {
               param1["jewelryItem" + _loc5_].gotoAndStop(1);
               param1["jewelryItem" + _loc5_]["icon"].visible = true;
               param1["jewelryItem" + _loc5_]["itemNameLabel"].visible = true;
               param1["jewelryItem" + _loc5_]["itemNameLabel"].text = ItemXMLInfo.getName(param2.jewelrys[_loc5_]);
               param1["jewelryItem" + _loc5_]["propertyLabel"].visible = true;
               _loc9_ = JewelrySystemXMLInfo.getValue(param2.jewelrys[_loc5_]);
               if(_loc9_)
               {
                  param1["jewelryItem" + _loc5_]["propertyLabel"].text = JewelrySystemXMLInfo.getPropertyName(_loc9_.propertyType) + "+" + _loc9_.propertyValue;
               }
               else
               {
                  param1["jewelryItem" + _loc5_]["propertyLabel"].text = "";
               }
               param1["jewelryItem" + _loc5_]["notInLabel"].visible = false;
               param1["jewelryItem" + _loc5_]["notOpenLabel"].visible = false;
               param3[_loc5_].setID(param2.jewelrys[_loc5_]);
            }
            else
            {
               unInlay(param1["jewelryItem" + _loc5_]);
               param3[_loc5_].clear();
            }
            _loc5_++;
         }
         _loc5_ = _loc8_;
         while(_loc5_ < _loc7_)
         {
            unInlay(param1["jewelryItem" + _loc5_]);
            param3[_loc5_].clear();
            _loc5_++;
         }
         _loc5_ = _loc7_;
         while(_loc5_ < 5)
         {
            param1["jewelryItem" + _loc5_].gotoAndStop(2);
            param1["jewelryItem" + _loc5_]["icon"].visible = false;
            param1["jewelryItem" + _loc5_]["itemNameLabel"].visible = false;
            param1["jewelryItem" + _loc5_]["propertyLabel"].visible = false;
            param1["jewelryItem" + _loc5_]["notInLabel"].visible = false;
            param1["jewelryItem" + _loc5_]["notOpenLabel"].visible = true;
            param1["jewelryItem" + _loc5_]["notOpenLabel"].text = ItemXMLInfo.getEquipQualitColor(_loc5_ + 1) + "色装备将开启第" + (_loc5_ + 1) + "个珠宝孔";
            param3[_loc5_].clear();
            _loc5_++;
         }
         return 155;
      }
      
      private static function unInlay(param1:MovieClip) : void
      {
         param1.gotoAndStop(1);
         param1["icon"].visible = false;
         param1["itemNameLabel"].visible = false;
         param1["propertyLabel"].visible = false;
         param1["notInLabel"].visible = true;
         param1["notOpenLabel"].visible = false;
      }
      
      private static function getEquipEnchantedInfo(param1:SingleEquipInfo) : String
      {
         var _loc3_:String = null;
         var _loc2_:String = "";
         if(param1.legendValue1 > 0 && param1.legendValue1 < 1000)
         {
            _loc3_ = String.fromCharCode(12288);
            _loc2_ = ItemXMLInfo.getEnchantedPropertyName(param1) + "+" + param1.legendValue2 + "\n";
            _loc2_ += ItemXMLInfo.getEnchantedMinorPropertyName(param1) + "+" + param1.legendValue3;
         }
         return _loc2_;
      }
      
      private static function generateDurationStr(param1:int, param2:int) : String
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
      
      private static function generateSuitNameStr(param1:int, param2:SingleEquipInfo, param3:UserInfo = null) : String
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
         _loc5_ = calculateWearedNumOfSuit(param1,param3);
         return generateColorHtmlStr(_loc9_,_loc4_ + "(" + _loc5_ + "/" + _loc6_ + ")");
      }
      
      private static function calculateWearedNumOfSuit(param1:int, param2:UserInfo = null) : int
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Vector.<int> = SuitXMLInfo.getCloths(param1);
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ = int(_loc4_[_loc6_]);
            if(checkWearedKindOfEquip(_loc7_,param2))
            {
               _loc3_++;
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      private static function generateSuitContentStr(param1:int, param2:SingleEquipInfo, param3:UserInfo = null) : String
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
            if(checkWearedKindOfEquip(_loc12_,param3))
            {
               _loc10_ += generateColorHtmlStr(_loc5_,ItemXMLInfo.getName(_loc12_));
            }
            else
            {
               _loc10_ += generateColorHtmlStr(_loc4_,ItemXMLInfo.getName(_loc12_));
            }
            _loc10_ += "\n";
            _loc11_++;
         }
         return removeTheLastNewLineToken(_loc10_);
      }
      
      private static function generateSuitAttributeStr(param1:int, param2:SingleEquipInfo, param3:UserInfo = null) : String
      {
         var _loc11_:SubSuitInfo = null;
         var _loc12_:int = 0;
         var _loc13_:String = null;
         var _loc14_:String = null;
         var _loc15_:int = 0;
         var _loc16_:String = null;
         var _loc4_:uint = 65280;
         var _loc5_:uint = 11184810;
         var _loc6_:int = 0;
         _loc6_ = calculateWearedNumOfSuit(param1,param3);
         var _loc7_:Vector.<SubSuitInfo> = SuitXMLInfo.getSubSuitInfoVector(param1);
         var _loc8_:int = int(_loc7_.length);
         var _loc9_:String = "";
         var _loc10_:int = 0;
         while(_loc10_ < _loc8_)
         {
            _loc11_ = _loc7_[_loc10_];
            _loc9_ += "" + _loc11_.count + CoreLanguageDefine.ITEM_INFO_TIP_ARR[14];
            _loc12_ = 0;
            for(_loc13_ in propertyNameMap)
            {
               if(_loc11_[_loc13_])
               {
                  if(_loc12_ != 0)
                  {
                     _loc9_ += "\n\t\t " + propertyNameMap[_loc13_] + " + " + _loc11_[_loc13_];
                  }
                  else
                  {
                     _loc9_ += propertyNameMap[_loc13_] + " + " + _loc11_[_loc13_];
                  }
                  _loc12_++;
               }
            }
            _loc14_ = getEquiptSkillAdditionStr(_loc11_);
            _loc9_ += _loc14_;
            if(_loc6_ >= _loc11_.count)
            {
               _loc9_ = generateColorHtmlStr(_loc4_,_loc9_);
            }
            else
            {
               _loc9_ = generateColorHtmlStr(_loc5_,_loc9_);
            }
            _loc9_ += "\n";
            _loc15_ = 0;
            if(_loc7_[_loc10_].addPassiveSkill > 0)
            {
               _loc15_ = _loc7_[_loc10_].addPassiveSkill;
            }
            if(_loc15_ > 0)
            {
               _loc16_ = SkillXMLInfo.getName(_loc15_) + "\n" + SkillXMLInfo.getLevelDesc(_loc15_,1) + "\n";
               _loc9_ += generateColorHtmlStr(_loc6_ >= _loc11_.count ? _loc4_ : _loc5_,_loc16_);
            }
            _loc10_++;
         }
         return removeTheLastNewLineToken(_loc9_);
      }
      
      private static function getEquiptSkillAdditionStr(param1:SubSuitInfo) : String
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
      
      private static function checkEquipWeared(param1:SingleEquipInfo) : Boolean
      {
         var _loc4_:SingleEquipInfo = null;
         var _loc2_:Boolean = false;
         var _loc3_:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes;
         for each(_loc4_ in _loc3_)
         {
            if(param1.leftTime == _loc4_.leftTime)
            {
               return true;
            }
         }
         return _loc2_;
      }
      
      private static function checkWearedKindOfEquip(param1:int, param2:UserInfo = null) : Boolean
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
      
      private static function generateExpireStr(param1:SingleEquipInfo) : String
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
      
      public static function showEquip(param1:SingleEquipInfo, param2:UserInfo = null) : void
      {
         var _loc5_:ItemIcon = null;
         hide();
         _equipTip = UIManager.getSprite("EquipTipPanel");
         _equipTip.mouseChildren = false;
         _equipTip.mouseEnabled = false;
         _jewelryItemIcons = new Vector.<ItemIcon>();
         var _loc3_:int = 0;
         while(_loc3_ < 5)
         {
            _loc5_ = new ItemIcon();
            _jewelryItemIcons[_loc3_] = _loc5_;
            _equipTip["jewelryItem" + _loc3_]["icon"].addChild(_loc5_);
            _loc3_++;
         }
         var _loc4_:ItemIcon = new ItemIcon();
         _loc4_.name = "mainIcon";
         _equipTip["mainIcon"].addChild(_loc4_);
         tipEquipSet(_equipTip,param1,false,param2);
         _tipMC = _equipTip;
         LayerManager.topLevel.addChild(_tipMC);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
         onMouseMove();
      }
      
      public static function showEquipCompare(param1:SingleEquipInfo, param2:SingleEquipInfo) : void
      {
         var _loc3_:int = 0;
         var _loc4_:ItemIcon = null;
         var _loc5_:ItemIcon = null;
         hide();
         if(!_compareContainer)
         {
            _compareContainer = new Sprite();
            _compareContainer.mouseChildren = false;
            _compareContainer.mouseEnabled = false;
            _equipTip = UIManager.getSprite("EquipTipPanel");
            _equipTip.mouseChildren = false;
            _equipTip.mouseEnabled = false;
            _jewelryItemIcons = new Vector.<ItemIcon>();
            _loc3_ = 0;
            while(_loc3_ < 5)
            {
               _loc5_ = new ItemIcon();
               _jewelryItemIcons[_loc3_] = _loc5_;
               _equipTip["jewelryItem" + _loc3_]["icon"].addChild(_loc5_);
               _loc3_++;
            }
            _loc4_ = new ItemIcon();
            _loc4_.name = "mainIcon";
            _equipTip["mainIcon"].addChild(_loc4_);
            _equipTipMy = UIManager.getSprite("EquipTipPanel");
            _equipTipMy.mouseChildren = false;
            _equipTipMy.mouseEnabled = false;
            _jewelryItemIconsMY = new Vector.<ItemIcon>();
            _loc3_ = 0;
            while(_loc3_ < 5)
            {
               _loc5_ = new ItemIcon();
               _jewelryItemIconsMY[_loc3_] = _loc5_;
               _equipTipMy["jewelryItem" + _loc3_]["icon"].addChild(_loc5_);
               _loc3_++;
            }
            _loc4_ = new ItemIcon();
            _loc4_.name = "mainIcon";
            _equipTipMy["mainIcon"].addChild(_loc4_);
         }
         tipEquipSet(_equipTipMy,param1);
         tipEquipSet(_equipTip,param2);
         _equipTipMy.x = -_equipTipMy.width;
         _equipTipMy.y = 0;
         _compareContainer.addChild(_equipTipMy);
         _equipTip.x = 0;
         _equipTip.y = 0;
         _compareContainer.addChild(_equipTip);
         _tipMC = _compareContainer;
         LayerManager.topLevel.addChild(_tipMC);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
         onMouseMove();
      }
      
      public static function showEquipCompareCheck(param1:SingleEquipInfo) : void
      {
         var _loc4_:SingleEquipInfo = null;
         var _loc2_:uint = ItemXMLInfo.getEquipPart(param1.itemID);
         var _loc3_:uint = ItemXMLInfo.getEquipRole(param1.itemID);
         var _loc5_:uint = 0;
         while(_loc5_ < MainManager.actorInfo.clothes.length)
         {
            if(ItemXMLInfo.getEquipPart(SingleEquipInfo(MainManager.actorInfo.clothes[_loc5_]).itemID) == _loc2_ && ItemXMLInfo.getEquipRole(SingleEquipInfo(MainManager.actorInfo.clothes[_loc5_]).itemID) == _loc3_)
            {
               _loc4_ = MainManager.actorInfo.clothes[_loc5_];
               break;
            }
            _loc5_++;
         }
         if(_loc4_)
         {
            showEquipCompare(_loc4_,param1);
         }
         else
         {
            showEquip(param1);
         }
      }
      
      public static function showItem(param1:SingleItemInfo) : void
      {
         hide();
         setForItem(param1);
         LayerManager.topLevel.addChild(_tipMC);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
         onMouseMove();
      }
      
      public static function showForId(param1:uint, param2:int) : void
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc4_:SingleItemInfo = null;
         if(ItemXMLInfo.isEquipt(param1))
         {
            _loc3_ = new SingleEquipInfo();
            _loc3_.itemID = param1;
            _loc3_.strengthenLV = param2;
            showEquip(_loc3_);
         }
         else
         {
            _loc4_ = new SingleItemInfo();
            _loc4_.itemID = param1;
            showItem(_loc4_);
         }
      }
      
      public static function showSummon(param1:SummonInfo) : void
      {
      }
      
      private static function setForItem(param1:SingleItemInfo) : void
      {
         var _loc12_:String = null;
         var _loc17_:TextFormat = null;
         if(!_itemTip)
         {
            _itemTip = UIManager.getSprite("ItemTipPanel2");
            _itemTip.mouseChildren = false;
            _itemTip.mouseEnabled = false;
         }
         _tipMC = _itemTip;
         var _loc2_:TextField = _itemTip["tfName"];
         var _loc3_:TextField = _itemTip["tfDesc"];
         var _loc4_:TextField = _itemTip["tfLevel"];
         var _loc5_:TextField = _itemTip["pvpOnly"];
         var _loc6_:TextField = _itemTip["tfExpired"];
         var _loc7_:String = ItemXMLInfo.getName(param1.itemID);
         var _loc8_:String = ItemXMLInfo.getDescription(param1.itemID);
         var _loc9_:uint = ItemXMLInfo.getUserLevel(param1.itemID);
         var _loc10_:Boolean = ItemXMLInfo.getPvpAvailable(param1.itemID);
         var _loc11_:String = "";
         if(_loc10_)
         {
            _loc11_ = CoreLanguageDefine.ITEM_INFO_TIP_ARR[17];
         }
         if(_loc9_ != 0)
         {
            _loc12_ = CoreLanguageDefine.ITEM_INFO_TIP_ARR[1] + ItemXMLInfo.getUserLevel(param1.itemID);
         }
         var _loc13_:int = int(ItemXMLInfo.getQualityLevel(param1.itemID));
         _loc13_ = Math.max(_loc13_,1);
         if(_loc13_ > 0 && _loc13_ < 8)
         {
            _loc17_ = _arrFormat[_loc13_ - 1].format as TextFormat;
            _loc2_.defaultTextFormat = _loc17_;
            _loc2_.filters = _arrFormat[_loc13_ - 1].filters as Array;
         }
         _loc2_.autoSize = TextFieldAutoSize.LEFT;
         var _loc14_:MovieClip = _itemTip["mcRole"];
         _loc2_.text = _loc7_;
         if(_loc2_.width > 125)
         {
            _itemTip["bgMC"].width = _loc2_.width + 58;
            _loc3_.width = _loc4_.width = _loc5_.width = _loc2_.width + 110;
         }
         else
         {
            _itemTip["bgMC"].width = 178;
            _loc3_.width = _loc4_.width = _loc5_.width = 210;
         }
         var _loc15_:DisplayObject = _loc2_;
         _loc15_ = configTfView(_loc3_,_loc15_,_loc8_,_itemTip);
         _loc15_ = configTfView(_loc4_,_loc15_,_loc12_,_itemTip);
         _loc15_ = configTfView(_loc5_,_loc15_,_loc11_,_itemTip);
         var _loc16_:String = ItemXMLInfo.getExpiredTime(param1.itemID);
         if((Boolean(_loc16_)) && StringUtil.trim(_loc16_) != "")
         {
            _loc16_ = getTimeStr(_loc16_);
            _loc15_ = configTfView(_loc6_,_loc15_,_loc16_,_itemTip);
         }
         else
         {
            DisplayUtil.removeForParent(_loc6_);
         }
         _itemTip["bgMC"].height = _loc15_.y + _loc15_.height + 4;
         _loc14_.visible = false;
      }
      
      private static function setForCompose(param1:SingleItemInfo) : void
      {
         var _loc12_:String = null;
         var _loc21_:TextFormat = null;
         if(!_itemComposeTip)
         {
            _itemComposeTip = UIManager.getSprite("ItemComposeTipPanel");
            _itemComposeTip.mouseChildren = false;
            _itemComposeTip.mouseEnabled = false;
         }
         _tipMC = _itemComposeTip;
         var _loc2_:TextField = _itemComposeTip["tfName"];
         var _loc3_:TextField = _itemComposeTip["tfDesc"];
         var _loc4_:TextField = _itemComposeTip["tfLevel"];
         var _loc5_:TextField = _itemComposeTip["pvpOnly"];
         var _loc6_:TextField = _itemComposeTip["tfExpired"];
         var _loc7_:String = ItemXMLInfo.getName(param1.itemID);
         var _loc8_:String = ItemXMLInfo.getDescription(param1.itemID);
         var _loc9_:uint = ItemXMLInfo.getUserLevel(param1.itemID);
         var _loc10_:Boolean = ItemXMLInfo.getPvpAvailable(param1.itemID);
         var _loc11_:String = "";
         if(_loc10_)
         {
            _loc11_ = CoreLanguageDefine.ITEM_INFO_TIP_ARR[17];
         }
         if(_loc9_ != 0)
         {
            _loc12_ = CoreLanguageDefine.ITEM_INFO_TIP_ARR[1] + ItemXMLInfo.getUserLevel(param1.itemID);
         }
         var _loc13_:int = int(ItemXMLInfo.getQualityLevel(param1.itemID));
         _loc13_ = Math.max(_loc13_,1);
         if(_loc13_ > 0 && _loc13_ < 8)
         {
            _loc21_ = _arrFormat[_loc13_ - 1].format as TextFormat;
            _loc2_.defaultTextFormat = _loc21_;
            _loc2_.filters = _arrFormat[_loc13_ - 1].filters as Array;
         }
         _loc2_.autoSize = TextFieldAutoSize.LEFT;
         var _loc14_:MovieClip = _itemComposeTip["mcRole"];
         _loc2_.text = _loc7_;
         var _loc15_:DisplayObject = _loc2_;
         _loc15_ = configTfView(_loc3_,_loc15_,_loc8_,_itemComposeTip);
         _loc15_ = configTfView(_loc4_,_loc15_,_loc12_,_itemComposeTip);
         _loc15_ = configTfView(_loc5_,_loc15_,_loc11_,_itemComposeTip);
         var _loc16_:String = ItemXMLInfo.getExpiredTime(param1.itemID);
         if((Boolean(_loc16_)) && StringUtil.trim(_loc16_) != "")
         {
            _loc16_ = getTimeStr(_loc16_);
            _loc15_ = configTfView(_loc6_,_loc15_,_loc16_,_itemComposeTip);
         }
         else
         {
            DisplayUtil.removeForParent(_loc6_);
         }
         var _loc17_:uint = param1.itemID;
         var _loc18_:int = int(ItemXMLInfo.getCatID(_loc17_));
         if(_loc18_ >= Constant.MIN_ROLE_TYPE && _loc18_ <= Constant.MAX_ROLE_TYPE)
         {
            _loc14_.visible = true;
            _loc14_.gotoAndStop(_loc18_);
         }
         else
         {
            _loc14_.visible = false;
         }
         var _loc19_:Sprite = _itemComposeTip["equiPart"];
         _loc19_.y = _loc15_.y + _loc15_.height + 4;
         var _loc20_:SingleEquipInfo = new SingleEquipInfo();
         _loc20_.itemID = _loc17_;
         tipEquipSet(_loc19_,_loc20_);
         _itemComposeTip["bgMC"].height = _loc19_.y + _loc19_.height + 4;
      }
      
      public static function showMallPackage(param1:String) : void
      {
         hide();
         if(!_mallPackageTip)
         {
            _mallPackageTip = UIManager.getSprite("MallPackageTipPanel");
            _mallPackageTip.mouseChildren = false;
            _mallPackageTip.mouseEnabled = false;
         }
         _tipMC = _mallPackageTip;
         var _loc2_:TextField = _tipMC["tfDesc"];
         _loc2_.htmlText = param1;
         _loc2_.autoSize = TextFieldAutoSize.LEFT;
         var _loc3_:TextField = _loc2_;
         _tipMC["bgMC"].height = _loc3_.y + _loc3_.height + 4;
         LayerManager.topLevel.addChild(_tipMC);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
         onMouseMove();
      }
      
      public static function showMallTipsWithModel(param1:String, param2:int) : void
      {
         var userModel:UserModel = null;
         var onLoadComplete:Function = null;
         var desc:String = param1;
         var roleID:int = param2;
         onLoadComplete = function(param1:Event):void
         {
            if(param1)
            {
               userModel.player.removeEventListener(Event.COMPLETE,onLoadComplete);
            }
            var _loc2_:Rectangle = userModel.getBounds(userModel);
            userModel.x = -_loc2_.x;
            userModel.y = -_loc2_.y;
            _mallTipWithModel["bgMC"].height = _loc2_.height + 4;
         };
         hide();
         if(!_mallTipWithModel)
         {
            _mallTipWithModel = UIManager.getSprite("MallPackageTipPanel");
            _mallTipWithModel.mouseChildren = false;
            _mallTipWithModel.mouseEnabled = false;
            userModel = new UserModel(new UserInfo());
            userModel.disableUserClick = true;
            userModel.hideNick();
            _mallTipWithModel.addChild(userModel);
            userModel.name = "userModel";
         }
         userModel = _mallTipWithModel.getChildByName("userModel") as UserModel;
         userModel.changeRoleView(roleID);
         userModel.player.addEventListener(Event.COMPLETE,onLoadComplete,false,0,true);
         onLoadComplete(null);
         _tipMC = _mallTipWithModel;
         LayerManager.topLevel.addChild(_tipMC);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
         onMouseMove();
      }
      
      public static function showCommTips(param1:Sprite) : void
      {
         _tipMC = param1;
         _tipMC.mouseChildren = false;
         _tipMC.mouseEnabled = false;
         LayerManager.topLevel.addChild(_tipMC);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
         onMouseMove();
      }
      
      public static function shwoSimpleInfo(param1:int, param2:int = 0) : void
      {
         if(param1 <= 0)
         {
            return;
         }
         if(ItemXMLInfo.isEquipt(param1) || ItemXMLInfo.isFashionEquip(param1))
         {
            tipEwuiptInfo.itemID = param1;
            tipEwuiptInfo.part = -1;
            tipEwuiptInfo.legendValue1 = tipEwuiptInfo.legendValue2 = tipEwuiptInfo.legendValue3 = 0;
            showEquip(tipEwuiptInfo);
         }
         else
         {
            tipItemInfo.itemID = param1;
            showItem(tipItemInfo);
         }
      }
      
      public static function hide() : void
      {
         if(_intervalCode != 0)
         {
            clearInterval(_intervalCode);
            _intervalCode = 0;
         }
         LayerManager.stage.removeEventListener(MouseEvent.MOUSE_MOVE,onMouseMove);
         if(_tipMC)
         {
            DisplayUtil.removeForParent(_tipMC);
            _tipMC = null;
         }
         if(_compareContainer)
         {
            DisplayUtil.removeAllChild(_compareContainer);
         }
      }
      
      private static function onMouseMove(param1:MouseEvent = null) : void
      {
         if(_tipMC == _compareContainer)
         {
            if(LayerManager.stage.mouseX + _equipTip.width + 20 >= LayerManager.stageWidth)
            {
               _tipMC.x = LayerManager.stageWidth - _equipTip.width - 10;
            }
            else
            {
               _tipMC.x = LayerManager.stage.mouseX + 10;
            }
            if(LayerManager.stage.mouseY + _tipMC.height + 20 >= LayerManager.stageHeight)
            {
               _tipMC.y = LayerManager.stageHeight - _tipMC.height - 10;
            }
            else
            {
               _tipMC.y = LayerManager.stage.mouseY + 20;
            }
         }
         else
         {
            if(LayerManager.stage.mouseX + _tipMC.width + 20 >= LayerManager.stageWidth)
            {
               _tipMC.x = LayerManager.stageWidth - _tipMC.width - 10;
            }
            else
            {
               _tipMC.x = LayerManager.stage.mouseX + 10;
            }
            if(LayerManager.stage.mouseY + _tipMC.height + 20 >= LayerManager.stageHeight)
            {
               _tipMC.y = LayerManager.stageHeight - _tipMC.height - 10;
            }
            else
            {
               _tipMC.y = LayerManager.stage.mouseY + 20;
            }
         }
         _tipMC.y = _tipMC.y > 0 ? _tipMC.y : 0;
      }
      
      private static function getStrengthAdd(param1:SingleEquipInfo) : String
      {
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc2_:String = "";
         var _loc3_:String = ItemXMLInfo.getAttack(param1.itemID);
         if(_loc3_ != "" && _loc3_ != "0 0")
         {
            _loc6_ = StrengthenNumUtil.getEquiptStrengthenAtkAdd(param1);
            if(_loc6_ > 0)
            {
               _loc2_ += "攻击力： +" + _loc6_ + "\n";
            }
         }
         var _loc4_:String = ItemXMLInfo.getDefense(param1.itemID);
         if(uint(_loc4_) != 0)
         {
            _loc7_ = StrengthenNumUtil.getClothDefAdd(param1);
            if(_loc7_ > 0)
            {
               _loc2_ += "防御力： +" + _loc7_ + "\n";
            }
         }
         var _loc5_:uint = ItemXMLInfo.getEquipPart(param1.itemID);
         if(_loc5_ != ItemXMLInfo.EQUIPT_PART_WEAPON)
         {
            if(ItemXMLInfo.getEquipPart(param1.itemID) != ItemXMLInfo.EQUIPT_PART_WEAPON)
            {
               _loc8_ = StrengthenNumUtil.getClothHpAdd(param1);
               if(_loc8_ > 0)
               {
                  _loc2_ += "血量： +" + _loc8_ + "\n";
               }
            }
         }
         return _loc2_;
      }
      
      private static function getEquipBaseInfo(param1:SingleEquipInfo) : String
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
            if(uint(_loc6_[0]) != 0 || uint(_loc6_[1]) != 0)
            {
               _loc7_ = uint(_loc6_[0]) + _loc5_;
               _loc8_ = uint(_loc6_[1]) + _loc5_;
               _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[11] + _loc6_[0] + " - " + _loc6_[1];
               _loc2_ += "\n";
            }
         }
         var _loc4_:String = ItemXMLInfo.getDefense(param1.itemID);
         if(uint(_loc4_) != 0)
         {
            _loc9_ = StrengthenNumUtil.getClothDefAdd(param1);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[12] + "：" + _loc4_;
            _loc2_ += "\n";
         }
         _loc2_ = removeTheLastNewLineToken(_loc2_);
         return _loc2_ == "" ? "" : "<font color=\'#FF0000\'>" + _loc2_ + "</font>";
      }
      
      private static function getEquipAttributeInfo(param1:SingleEquipInfo) : String
      {
         var _loc4_:HashMap = null;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc8_:uint = 0;
         var _loc9_:uint = 0;
         var _loc10_:int = 0;
         var _loc11_:uint = 0;
         var _loc2_:String = "";
         var _loc3_:String = ItemXMLInfo.getStrength(param1.itemID);
         if(ItemXMLInfo.getEquipPart(param1.itemID) == ItemXMLInfo.EQUIPT_PART_WEAPON)
         {
            _loc4_ = StrengthenNumUtil.getWeaponSubjoinAdd(param1.itemID,param1.strengthenLV);
            _loc8_ = _loc4_.getKey("agility") == null ? 0 : uint(_loc4_.getKey("agility"));
            _loc9_ = _loc4_.getKey("strength") == null ? 0 : uint(_loc4_.getKey("strength"));
            _loc11_ = _loc4_.getKey("hit") == null ? 0 : uint(_loc4_.getKey("hit"));
         }
         else
         {
            _loc4_ = StrengthenNumUtil.getClothoesSubjoinAdd(param1.itemID,param1.strengthenLV);
            _loc5_ = _loc4_.getKey("bodyQuality") == null ? 0 : uint(_loc4_.getKey("bodyQuality"));
            _loc6_ = _loc4_.getKey("hp") == null ? 0 : uint(_loc4_.getKey("hp"));
            _loc7_ = _loc4_.getKey("dodge") == null ? 0 : uint(_loc4_.getKey("dodge"));
            _loc10_ = _loc4_.getKey("liqi");
         }
         if(uint(_loc3_) != 0)
         {
            _loc9_ += uint(_loc3_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[3] + " + " + _loc9_ + "\n";
         }
         var _loc12_:String = ItemXMLInfo.getAgility(param1.itemID);
         if(uint(_loc12_) != 0)
         {
            _loc8_ += uint(_loc12_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[4] + " + " + _loc8_ + "\n";
         }
         var _loc13_:String = ItemXMLInfo.getBodyQuality(param1.itemID);
         if(uint(_loc13_) != 0)
         {
            _loc5_ += uint(_loc13_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[5] + " + " + _loc5_ + "\n";
         }
         var _loc14_:String = ItemXMLInfo.getStamina(param1.itemID);
         if(uint(_loc14_) != 0)
         {
            _loc10_ += int(_loc14_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[18] + " + " + _loc10_ + "\n";
         }
         var _loc15_:String = ItemXMLInfo.getHPAddition(param1.itemID);
         if(uint(_loc15_) != 0)
         {
            _loc2_ += "HP + " + _loc15_ + "\n";
         }
         var _loc16_:String = ItemXMLInfo.getMPAddition(param1.itemID);
         if(uint(_loc16_) != 0)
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
         if(uint(_loc19_) != 0)
         {
            _loc11_ += uint(_loc19_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[8] + " + " + _loc11_ + "\n";
         }
         var _loc20_:String = ItemXMLInfo.getDodge(param1.itemID);
         if(uint(_loc20_) != 0)
         {
            _loc7_ += uint(_loc20_);
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[9] + " + " + _loc7_ + "\n";
         }
         var _loc21_:String = ItemXMLInfo.getCrit(param1.itemID);
         if(uint(_loc21_) != 0)
         {
            _loc2_ += CoreLanguageDefine.ITEM_INFO_TIP_ARR[10] + " + " + _loc21_ + "\n";
         }
         return removeTheLastNewLineToken(_loc2_);
      }
      
      private static function configTfView(param1:TextField, param2:DisplayObject, param3:String, param4:Sprite, param5:int = 0) : DisplayObject
      {
         var _loc6_:uint = 0;
         if(param3 != null && param3 != "")
         {
            param1.htmlText = param3;
            _loc6_ = uint(param1.numLines);
            param1.height = _loc6_ * 17.35 + 3;
            param1.y = param2.y + param2.height + param5;
            param4.addChild(param1);
            return param1;
         }
         DisplayUtil.removeForParent(param1);
         return param2;
      }
      
      private static function configStrengthenMC(param1:uint, param2:MovieClip) : void
      {
         var _loc6_:MovieClip = null;
         DisplayUtil.removeAllChild(param2);
         var _loc3_:int = 0;
         var _loc4_:int = Math.min(15,param1);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = UIManager.getMovieClip("Tips__StarMC");
            _loc6_.gotoAndStop(2);
            _loc6_.x = _loc3_;
            _loc6_.scaleX = _loc6_.scaleY = 0.9;
            _loc3_ += _loc6_.width + 1;
            param2.addChild(_loc6_);
            _loc5_++;
         }
      }
      
      private static function removeTheLastNewLineToken(param1:String) : String
      {
         return StringUtil.rightTrim(param1);
      }
      
      private static function isShowStrengthenInfo(param1:int) : Boolean
      {
         var _loc2_:Boolean = false;
         if(ItemXMLInfo.isFashionEquip(param1))
         {
            return false;
         }
         var _loc3_:uint = ItemXMLInfo.getEquipPart(param1);
         if(_loc3_ != 2 && _loc3_ != 5 && _loc3_ != 10 && _loc3_ != 0)
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      private static function generateColorHtmlStr(param1:uint, param2:String) : String
      {
         return "<font color=\'#" + param1.toString(16) + "\'>" + param2 + "</font>";
      }
   }
}

