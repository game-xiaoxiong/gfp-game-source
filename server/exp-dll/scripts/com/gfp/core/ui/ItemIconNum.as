package com.gfp.core.ui
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.manager.ItemManager;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.manager.DepthManager;
   import org.taomee.utils.DisplayUtil;
   
   public class ItemIconNum extends Sprite
   {
      
      private var _itemIcon:ItemIcon;
      
      private var _itemID:int;
      
      private var _leftTime:uint;
      
      private var _itemCount:uint;
      
      private var _mainUI:Sprite;
      
      private var _bg:Sprite;
      
      public function ItemIconNum(param1:Boolean = false, param2:uint = 44, param3:uint = 44, param4:String = "", param5:Boolean = false)
      {
         super();
         this._mainUI = new UI_ItemIconBg();
         addChild(this._mainUI);
         this._mainUI.scaleX = param2 / 44;
         this._mainUI.scaleY = param3 / 44;
         this._bg = this._mainUI["bgCell"];
         this._itemIcon = new ItemIcon(param1,44,44,param4,param5);
         this._itemIcon.x = this._itemIcon.y = 1;
         this._mainUI.addChild(this._itemIcon);
         DepthManager.bringToTop(this._mainUI["numTxt"]);
      }
      
      public function setID(param1:uint, param2:uint = 0, param3:uint = 0, param4:uint = 0, param5:uint = 0, param6:uint = 0, param7:uint = 0, param8:uint = 0) : void
      {
         this._itemID = param1;
         this._leftTime = param2;
         this._itemCount = ItemManager.getItemCount(param1);
         if(ItemXMLInfo.isEquipt(param1))
         {
            this._itemCount = 1;
         }
         this._itemIcon.setID(param1,param2,param3,param4,param5,param6,param7,param8);
         this._mainUI["numTxt"].text = this._itemCount.toString();
         addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
      }
      
      public function setItemCount(param1:uint) : void
      {
         this._mainUI["numTxt"].text = param1.toString();
         this._itemCount = param1;
      }
      
      public function setItemCountStr(param1:String) : void
      {
         this._mainUI["numTxt"].text = param1;
      }
      
      public function setOpaque(param1:Boolean = false) : void
      {
         this._mainUI["bgCell"].visible = !param1;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         ItemInfoTip.hide();
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         if(ItemXMLInfo.isEquipt(this._itemID))
         {
            ItemInfoTip.showEquip(this._itemIcon.equipInfo);
         }
         else
         {
            ItemInfoTip.showItem(this._itemIcon.itemInfo);
         }
      }
      
      public function get itemID() : uint
      {
         return this._itemID;
      }
      
      public function get itemCount() : uint
      {
         return this._itemCount;
      }
      
      public function get itemInfo() : SingleItemInfo
      {
         var _loc1_:SingleItemInfo = new SingleItemInfo();
         _loc1_.itemID = this.itemID;
         _loc1_.itemNum = this.itemCount;
         return _loc1_;
      }
      
      public function get equipInfo() : SingleEquipInfo
      {
         if(ItemXMLInfo.isEquipt(this._itemID))
         {
            return this._itemIcon.equipInfo;
         }
         return null;
      }
      
      public function removeBg() : void
      {
         DisplayUtil.removeForParent(this._bg);
      }
      
      public function clear() : void
      {
         this._itemID = 0;
         this._leftTime = 0;
         this._itemCount = 0;
         this._itemIcon.clear();
         this._mainUI["numTxt"].text = "";
         removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         ItemInfoTip.hide();
      }
      
      public function destroy() : void
      {
         this._itemIcon.destroy();
         this._itemIcon = null;
         removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
   }
}

