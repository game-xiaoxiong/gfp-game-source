package com.gfp.core.ui.component.page
{
   import com.gfp.core.ui.events.UIEvent;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class BasePagePanel extends Sprite
   {
      
      protected var _pageSize:uint;
      
      protected var _dataList:Array;
      
      protected var _pageInfo:BasePageInfo;
      
      public var _pageItemList:Array;
      
      public function BasePagePanel(param1:uint)
      {
         super();
         this._pageSize = param1;
         this._pageInfo = new BasePageInfo();
         this._pageItemList = [];
      }
      
      public function setData(param1:Array) : void
      {
         this._pageInfo.currentPage = 1;
         this._pageInfo.totalPage = Math.ceil(param1.length / this._pageSize);
         this._pageInfo.totalPage = this._pageInfo.totalPage < 1 ? 1 : this._pageInfo.totalPage;
         this._dataList = param1;
         this.updatePage();
      }
      
      public function leftpage() : void
      {
         if(this._pageInfo.currentPage > 1)
         {
            --this._pageInfo.currentPage;
            this.updatePage();
         }
      }
      
      public function rightpage() : void
      {
         if(this._pageInfo.currentPage < this._pageInfo.totalPage)
         {
            ++this._pageInfo.currentPage;
            this.updatePage();
         }
      }
      
      public function updatePage() : void
      {
         var _loc1_:Array = this._dataList.slice((this._pageInfo.currentPage - 1) * this._pageSize);
         this.clearPageView();
         this.updateView(_loc1_);
         dispatchEvent(new UIEvent(UIEvent.PAGE_CHANGE,this._pageInfo.currentPage));
      }
      
      protected function updateView(param1:Array) : void
      {
      }
      
      public function setPage(param1:uint = 1) : void
      {
         if(param1 >= this._pageInfo.totalPage)
         {
            param1 = this._pageInfo.totalPage;
         }
         this._pageInfo.currentPage = param1;
         this.updatePage();
      }
      
      public function getPageText() : String
      {
         return this._pageInfo.currentPage + "/" + this._pageInfo.totalPage;
      }
      
      protected function clearPageView() : void
      {
         var _loc2_:* = undefined;
         var _loc1_:uint = 0;
         while(_loc1_ < this._pageItemList.length)
         {
            _loc2_ = this._pageItemList[_loc1_];
            if(_loc2_.hasOwnProperty("destroy"))
            {
               _loc2_.destroy();
            }
            DisplayUtil.removeForParent(_loc2_);
            _loc2_ = null;
            _loc1_++;
         }
         this._pageItemList = [];
      }
      
      public function destroy() : void
      {
         this.clearPageView();
      }
      
      public function get pageSize() : uint
      {
         return this._pageSize;
      }
      
      public function set pageSize(param1:uint) : void
      {
         this._pageSize = param1;
      }
      
      public function get pageInfo() : BasePageInfo
      {
         return this._pageInfo;
      }
      
      public function set pageInfo(param1:BasePageInfo) : void
      {
         this._pageInfo = param1;
      }
   }
}

