package com.gfp.core.model
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.ItemFallInfo;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.ui.ItemIcon;
   import com.gfp.core.ui.ItemInfoTip;
   import com.greensock.TweenLite;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class ItemDropModel extends SpriteModel
   {
      
      private var _info:ItemFallInfo;
      
      private var _onlyID:uint;
      
      private var _itemID:uint;
      
      private var _url:String;
      
      private var _obj:Sprite;
      
      private var _icon:ItemIcon;
      
      private var _bg:MovieClip;
      
      private var _label:MovieClip;
      
      private var _tfLabel:TextField;
      
      public function ItemDropModel(param1:ItemFallInfo)
      {
         var _loc3_:Array = null;
         var _loc4_:TextFormat = null;
         super();
         this._info = param1;
         this._onlyID = param1.onlyID;
         this._itemID = param1.itemID;
         this._icon = new ItemIcon();
         this._icon.setID(param1.itemID);
         pos = new Point(this._info.posX,this._info.posY);
         this._bg = UIManager.getMovieClip("ItemFloorBG");
         this._bg.x = -24;
         this._bg.y = -24;
         addChild(this._bg);
         this._label = UIManager.getMovieClip("DropItemLabel");
         this._tfLabel = this._label["_tfLabel"];
         var _loc2_:int = int(ItemXMLInfo.getQualityLevel(this._itemID));
         if(_loc2_ > 0 && _loc2_ < 8)
         {
            _loc3_ = ItemInfoTip.getFormats();
            _loc4_ = new TextFormat(null,12,TextFormat(_loc3_[_loc2_ - 1].format).color);
            this._tfLabel.defaultTextFormat = _loc4_;
            this._tfLabel.filters = _loc3_[_loc2_ - 1].filters;
         }
         this._tfLabel.text = ItemXMLInfo.getName(this._info.itemID);
         this._tfLabel.width = this._tfLabel.textWidth + 4;
         Sprite(this._label["_bgLabel"]).width = this._tfLabel.width + 5;
         this._label.x = -this._label.width / 2;
         this._label.y = -40;
         addChild(this._label);
         this._icon.x = -22;
         this._icon.y = -22;
         addChildAt(this._icon,0);
      }
      
      override public function destroy() : void
      {
         TweenLite.killTweensOf(this);
         this._icon.destroy();
         super.destroy();
         this._bg = null;
         this._tfLabel.filters = [];
         this._tfLabel = null;
         this._label = null;
         this._info = null;
      }
      
      public function get onlyID() : uint
      {
         return this._onlyID;
      }
      
      public function get itemID() : uint
      {
         return this._itemID;
      }
      
      public function get info() : ItemFallInfo
      {
         return this._info;
      }
   }
}

