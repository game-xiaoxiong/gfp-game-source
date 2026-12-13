package com.gfp.core.ui
{
   import com.gfp.core.config.xml.TollgateXMLInfo;
   import com.gfp.core.info.StagePassGradeInfo;
   import com.gfp.core.info.TollgateInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.UIManager;
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import org.taomee.ds.HashMap;
   import org.taomee.filter.ColorFilter;
   
   public class MapTollgateItem extends Sprite
   {
      
      private var _mainUI:Sprite;
      
      private var _tollgateInfoTxt:TextField;
      
      public function MapTollgateItem(param1:int, param2:Boolean)
      {
         var _loc4_:HashMap = null;
         var _loc5_:StagePassGradeInfo = null;
         var _loc6_:TextFormat = null;
         super();
         var _loc3_:TollgateInfo = TollgateXMLInfo.getTollgateInfoById(param1);
         this._mainUI = UIManager.getSprite("Tips_mapTollgate_arrow");
         this._tollgateInfoTxt = this._mainUI["tollgateInfoTxt"];
         addChild(this._mainUI);
         if(!param2)
         {
            _loc4_ = MainManager.stageRecordInfo.getPassedStageMap();
            _loc5_ = _loc4_.getValue(param1);
            _loc6_ = new TextFormat();
            if(!(Boolean(_loc5_) && _loc5_.valueArr[0] > 0))
            {
               _loc6_.color = "0x666666";
               filters = [ColorFilter.setGrayscale()];
            }
            this._tollgateInfoTxt.defaultTextFormat = _loc6_;
         }
         this._tollgateInfoTxt.text = "Lv:" + _loc3_.minLv + "~" + _loc3_.maxLv + "  " + _loc3_.name;
      }
   }
}

