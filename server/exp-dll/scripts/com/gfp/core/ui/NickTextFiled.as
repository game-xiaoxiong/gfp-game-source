package com.gfp.core.ui
{
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.utils.FilterUtil;
   import com.gfp.core.utils.StringConstants;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   
   public class NickTextFiled extends Sprite
   {
      
      public static const CHANGEROLE_NICK_COLOR:uint = 10066431;
      
      public static const VIP_NICK_COLOR:uint = 16763904;
      
      public static const YEARVIP_NICK_COLOR:uint = 16711680;
      
      public static const ADVANCE_NICK_COLOR:uint = 15658734;
      
      protected var _nickTxt:TextField;
      
      protected var _lvTxt:TextField;
      
      protected var _info:UserInfo;
      
      public function NickTextFiled()
      {
         super();
         this.initView();
      }
      
      private function initView() : void
      {
         this._lvTxt = new TextField();
         this._lvTxt.mouseEnabled = false;
         this._lvTxt.cacheAsBitmap = true;
         this._lvTxt.autoSize = TextFieldAutoSize.LEFT;
         addChild(this._lvTxt);
         this._nickTxt = new TextField();
         this._nickTxt.mouseEnabled = false;
         this._nickTxt.cacheAsBitmap = true;
         this._nickTxt.autoSize = TextFieldAutoSize.LEFT;
         addChild(this._nickTxt);
      }
      
      public function setText(param1:UserInfo, param2:Boolean = true) : void
      {
         this._info = param1;
         this._nickTxt.text = param1.nick;
         this._lvTxt.text = "";
         this._lvTxt.x = 0;
         if(param2 && Boolean(param1.nick))
         {
            this._lvTxt.text = StringConstants.LV_NAME + param1.lv;
         }
         this._nickTxt.x = this._lvTxt.width;
      }
      
      public function setSummonNickStyle(param1:uint, param2:uint = 2) : void
      {
         this._lvTxt.textColor = param1;
         this._nickTxt.textColor = param1;
         this._lvTxt.filters = FilterUtil.SUMMON_NICK_FILTER;
         this._nickTxt.filters = FilterUtil.SUMMON_NICK_FILTER;
      }
      
      public function setNicStyle(param1:uint, param2:int = 0) : void
      {
         this._nickTxt.textColor = param1;
         this._lvTxt.textColor = param1;
         this._nickTxt.filters = [];
         this._lvTxt.filters = [];
         if(this._info.isVip)
         {
            if(this._info.isYearVip)
            {
               this._nickTxt.textColor = YEARVIP_NICK_COLOR;
            }
            else
            {
               this._nickTxt.textColor = VIP_NICK_COLOR;
            }
            this._lvTxt.textColor = VIP_NICK_COLOR;
            this._nickTxt.filters = FilterUtil.VIP_NICK_FILTER;
            this._lvTxt.filters = FilterUtil.VIP_NICK_FILTER;
            if(this._info.isAdvanced)
            {
               this._lvTxt.textColor = 15658734;
               this._lvTxt.filters = [];
               this._lvTxt.filters = FilterUtil.ADVANCED_NICK_FILTER;
            }
         }
         else
         {
            this._nickTxt.textColor = param1;
            this._lvTxt.textColor = param1;
            if(param2 == -1)
            {
               this._nickTxt.filters = [];
               this._lvTxt.filters = [];
            }
            else
            {
               this._nickTxt.filters = [new GlowFilter(param2,1,1.5,1.5,10)];
               this._lvTxt.filters = [new GlowFilter(param2,1,1.5,1.5,10)];
            }
            if(this._info.isAdvanced)
            {
               this._lvTxt.textColor = ADVANCE_NICK_COLOR;
               this._nickTxt.textColor = ADVANCE_NICK_COLOR;
               this._lvTxt.filters = FilterUtil.ADVANCED_NICK_FILTER;
               this._nickTxt.filters = FilterUtil.ADVANCED_NICK_FILTER;
            }
         }
         if(this._info.changeClothID != 0)
         {
            this._lvTxt.textColor = ADVANCE_NICK_COLOR;
            this._nickTxt.textColor = CHANGEROLE_NICK_COLOR;
            this._lvTxt.filters = FilterUtil.ADVANCED_NICK_FILTER;
            this._nickTxt.filters = FilterUtil.ADVANCED_NICK_FILTER;
         }
      }
      
      override public function get width() : Number
      {
         return this._lvTxt.textWidth + this._nickTxt.textWidth;
      }
      
      public function destroy() : void
      {
         this._nickTxt.filters = null;
         this._lvTxt.filters = null;
         this._nickTxt = null;
         this._lvTxt = null;
      }
   }
}

