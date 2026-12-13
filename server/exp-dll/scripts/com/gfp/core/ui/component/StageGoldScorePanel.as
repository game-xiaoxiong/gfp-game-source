package com.gfp.core.ui.component
{
   import com.gfp.core.manager.CustomEventMananger;
   import com.gfp.core.manager.TeamFight3v3CityManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.utils.FilterUtil;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.text.TextField;
   import org.taomee.utils.DisplayUtil;
   
   public class StageGoldScorePanel extends Sprite
   {
      
      private var _mainUI:Sprite;
      
      private var _blackTxt:TextField;
      
      private var _blackShuiMov:MovieClip;
      
      private var _blackFengMov:MovieClip;
      
      private var _blackJiTanMov:MovieClip;
      
      private var _writeTxt:TextField;
      
      private var _writeShuiMov:MovieClip;
      
      private var _writeFengMov:MovieClip;
      
      private var _writeJiTanMov:MovieClip;
      
      public function StageGoldScorePanel()
      {
         super();
         this.initUI();
         this.addEvent();
      }
      
      private function initUI() : void
      {
         this._mainUI = MapManager.currentMap.libManager.getMovieClip("UI_StageGoldScorePanel");
         addChild(this._mainUI);
         this._blackTxt = this._mainUI["blackTxt"];
         this._blackShuiMov = this._mainUI["blackShuiMov"];
         this._blackFengMov = this._mainUI["blackFengMov"];
         this._blackJiTanMov = this._mainUI["blackJiTanMov"];
         this._writeTxt = this._mainUI["writeTxt"];
         this._writeShuiMov = this._mainUI["writeShuiMov"];
         this._writeFengMov = this._mainUI["writeFengMov"];
         this._writeJiTanMov = this._mainUI["writeJiTanMov"];
         this.updateUI();
      }
      
      private function updateUI() : void
      {
         this._writeTxt.text = TeamFight3v3CityManager.getInstance().teamScore1.toString() + "/1000";
         this._blackTxt.text = TeamFight3v3CityManager.getInstance().teamScore2.toString() + "/1000";
         switch(TeamFight3v3CityManager.getInstance().fengTeamId)
         {
            case 0:
               this._blackFengMov.filters = FilterUtil.GRAY_FILTER;
               this._writeFengMov.filters = FilterUtil.GRAY_FILTER;
               break;
            case 1:
               this._blackFengMov.filters = FilterUtil.GRAY_FILTER;
               this._writeFengMov.filters = null;
               break;
            case 2:
               this._blackFengMov.filters = null;
               this._writeFengMov.filters = FilterUtil.GRAY_FILTER;
         }
         switch(TeamFight3v3CityManager.getInstance().shuiTeamId)
         {
            case 0:
               this._blackShuiMov.filters = FilterUtil.GRAY_FILTER;
               this._writeShuiMov.filters = FilterUtil.GRAY_FILTER;
               break;
            case 1:
               this._blackShuiMov.filters = FilterUtil.GRAY_FILTER;
               this._writeShuiMov.filters = null;
               break;
            case 2:
               this._blackShuiMov.filters = null;
               this._writeShuiMov.filters = FilterUtil.GRAY_FILTER;
         }
         switch(TeamFight3v3CityManager.getInstance().jiTanTeamId)
         {
            case 0:
               this._blackJiTanMov.filters = FilterUtil.GRAY_FILTER;
               this._writeJiTanMov.filters = FilterUtil.GRAY_FILTER;
               break;
            case 1:
               this._blackJiTanMov.filters = FilterUtil.GRAY_FILTER;
               this._writeJiTanMov.filters = null;
               break;
            case 2:
               this._blackJiTanMov.filters = null;
               this._writeJiTanMov.filters = FilterUtil.GRAY_FILTER;
         }
      }
      
      public function destory() : void
      {
         this.removeEvent();
         DisplayUtil.removeForParent(this);
      }
      
      private function addEvent() : void
      {
         CustomEventMananger.addEventLisnter(CustomEventMananger.TEAM_GOLD_SCORE_CHANGED,this.onScoreChanged);
      }
      
      private function removeEvent() : void
      {
         CustomEventMananger.removeEventLisnter(CustomEventMananger.TEAM_GOLD_SCORE_CHANGED,this.onScoreChanged);
      }
      
      private function onScoreChanged(param1:Event) : void
      {
         this.updateUI();
      }
   }
}

