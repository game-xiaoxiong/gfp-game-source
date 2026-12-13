package com.gfp.core.ui
{
   import com.gfp.core.events.CommEvent;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.ui.tips.CommEquipTips;
   import com.gfp.core.uic.UIPageBar;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.events.DynamicEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class EquipSelectPanel extends Sprite
   {
      
      public static const SELECT_EQUIP:String = "SELECT_EQUIP";
      
      private var _pageSize:uint;
      
      private var _rowNum:uint;
      
      private var _pageWidth:Number;
      
      private var _pageHeight:Number;
      
      private var _pageBar:UIPageBar;
      
      private var _equipList:Vector.<SingleEquipInfo>;
      
      private var itemIcos:Vector.<ItemIcon>;
      
      private var _curPage:uint;
      
      private var horizontalGap:Number;
      
      private var verticalGap:Number;
      
      private var _usePageBar:Boolean;
      
      private var _offX:Number;
      
      private var _offY:Number;
      
      public function EquipSelectPanel(param1:uint, param2:uint, param3:Number, param4:Number, param5:Number, param6:Number, param7:Boolean = false, param8:DisplayObject = null)
      {
         super();
         this.pageSize = param1;
         this.rowNum = param2;
         this._pageWidth = param3;
         this._pageHeight = param4;
         this._equipList = new Vector.<SingleEquipInfo>();
         this.itemIcos = new Vector.<ItemIcon>();
         this.horizontalGap = param3 / param2;
         this.verticalGap = param4 / (param1 / param2);
         this._offX = param5;
         this._offY = param6;
         this._usePageBar = param7;
         if(this._usePageBar)
         {
            this._pageBar = new UIPageBar(param8["leftBtn"],param8["rightBtn"],param8["pageTxt"],param1);
            this._pageBar.addEventListener(MouseEvent.CLICK,this.pageChangeHandler);
         }
         this._curPage = 1;
      }
      
      private function pageChangeHandler(param1:DynamicEvent) : void
      {
         this._curPage = this._pageBar.index + 1;
         this.refreshPage();
      }
      
      public function refreshPage() : void
      {
         var _loc3_:int = 0;
         var _loc5_:ItemIcon = null;
         this.clearPage();
         if(!this._equipList)
         {
            return;
         }
         var _loc1_:int = (this._curPage - 1) * this.pageSize;
         var _loc2_:int = Math.min(this._curPage * this.pageSize,this._equipList.length);
         var _loc4_:int = _loc1_;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = new ItemIcon(true);
            _loc5_.setID(this._equipList[_loc4_].itemID,this._equipList[_loc4_].leftTime,this._equipList[_loc4_].strengthenLV,this._equipList[_loc4_].qualityLevel,this._equipList[_loc4_].part,this._equipList[_loc4_].level);
            _loc5_.addEventListener(MouseEvent.CLICK,this.clickHandler);
            _loc5_.x = this._offX + _loc3_ % this.rowNum * this.horizontalGap;
            _loc5_.y = this._offY + int(_loc3_ / this.rowNum) * this.verticalGap;
            _loc5_.buttonMode = true;
            addChild(_loc5_);
            this.itemIcos.push(_loc5_);
            TipsManager.addTip(_loc5_,new CommEquipTips(this._equipList[_loc4_]));
            _loc4_++;
            _loc3_++;
         }
      }
      
      private function clearPage() : void
      {
         var _loc1_:ItemIcon = null;
         for each(_loc1_ in this.itemIcos)
         {
            _loc1_.destroy();
            DisplayUtil.removeForParent(_loc1_);
            _loc1_.removeEventListener(MouseEvent.CLICK,this.clickHandler);
            TipsManager.removeTip(_loc1_);
         }
      }
      
      protected function clickHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new CommEvent(SELECT_EQUIP,ItemIcon(param1.currentTarget).equipInfo));
      }
      
      public function hide() : void
      {
         this.visible = false;
      }
      
      public function destroy() : void
      {
         if(this._pageBar)
         {
            this._pageBar.removeEventListener(MouseEvent.CLICK,this.pageChangeHandler);
            this._pageBar = null;
         }
         this.clearPage();
         this._equipList = null;
         this.itemIcos = null;
         this._pageBar = null;
      }
      
      public function get equipList() : Vector.<SingleEquipInfo>
      {
         return this._equipList;
      }
      
      public function set equipList(param1:Vector.<SingleEquipInfo>) : void
      {
         this._equipList = param1;
         this._pageBar.totalLength = this._equipList.length;
         this._curPage = 1;
         this.refreshPage();
      }
      
      public function get curPage() : uint
      {
         return this._curPage;
      }
      
      public function set curPage(param1:uint) : void
      {
         this._curPage = param1;
         this.refreshPage();
      }
      
      public function get pageSize() : uint
      {
         return this._pageSize;
      }
      
      public function set pageSize(param1:uint) : void
      {
         this._pageSize = param1;
      }
      
      public function get rowNum() : uint
      {
         return this._rowNum;
      }
      
      public function set rowNum(param1:uint) : void
      {
         this._rowNum = param1;
      }
   }
}

