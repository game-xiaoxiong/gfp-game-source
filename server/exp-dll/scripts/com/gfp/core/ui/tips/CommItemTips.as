package com.gfp.core.ui.tips
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import org.taomee.utils.DisplayUtil;
   
   public class CommItemTips extends BaseTips
   {
      
      private static var _arrFormat:Array;
      
      public function CommItemTips(param1:*)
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
      }
      
      override public function setup() : void
      {
         var _loc10_:String = null;
         var _loc14_:TextFormat = null;
         mcContainer = new ItemTipPanel2();
         var _loc1_:TextField = mcContainer["tfName"];
         var _loc2_:TextField = mcContainer["tfDesc"];
         var _loc3_:TextField = mcContainer["tfLevel"];
         var _loc4_:TextField = mcContainer["pvpOnly"];
         var _loc5_:String = ItemXMLInfo.getName(this.info.itemID);
         var _loc6_:String = ItemXMLInfo.getDescription(this.info.itemID);
         var _loc7_:uint = ItemXMLInfo.getUserLevel(this.info.itemID);
         var _loc8_:Boolean = ItemXMLInfo.getPvpAvailable(this.info.itemID);
         var _loc9_:String = "";
         if(_loc8_)
         {
            _loc9_ = CoreLanguageDefine.ITEM_INFO_TIP_ARR[17];
         }
         if(_loc7_ != 0)
         {
            _loc10_ = CoreLanguageDefine.ITEM_INFO_TIP_ARR[1] + ItemXMLInfo.getUserLevel(this.info.itemID);
         }
         var _loc11_:int = int(ItemXMLInfo.getQualityLevel(this.info.itemID));
         _loc11_ = Math.max(_loc11_,1);
         if(_loc11_ > 0 && _loc11_ < 8)
         {
            _loc14_ = _arrFormat[_loc11_ - 1].format as TextFormat;
            _loc1_.defaultTextFormat = _loc14_;
            _loc1_.filters = _arrFormat[_loc11_ - 1].filters as Array;
         }
         _loc1_.autoSize = TextFieldAutoSize.LEFT;
         var _loc12_:MovieClip = mcContainer["mcRole"];
         _loc1_.text = _loc5_;
         if(_loc1_.width > 125)
         {
            mcContainer["bgMC"].width = _loc1_.width + 53;
            _loc2_.width = _loc3_.width = _loc4_.width = _loc1_.width + 110;
         }
         else
         {
            mcContainer["bgMC"].width = 178;
            _loc2_.width = _loc3_.width = _loc4_.width = 210;
         }
         var _loc13_:TextField = _loc1_;
         _loc13_ = this.configTfView(_loc2_,_loc13_,_loc6_,mcContainer);
         _loc13_ = this.configTfView(_loc3_,_loc13_,_loc10_,mcContainer);
         _loc13_ = this.configTfView(_loc4_,_loc13_,_loc9_,mcContainer);
         mcContainer["bgMC"].height = _loc13_.y + _loc13_.height + 4;
         _loc12_.visible = false;
         addChild(mcContainer);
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
      
      public function get info() : SingleItemInfo
      {
         var _loc1_:SingleItemInfo = new SingleItemInfo();
         _loc1_.itemID = super._info;
         return _loc1_;
      }
      
      override public function detory() : void
      {
         super.detory();
      }
   }
}

