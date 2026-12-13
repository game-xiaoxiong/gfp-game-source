package com.gfp.core.ui.IconCell
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.info.item.SingleItemInfo;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import org.taomee.utils.DisplayUtil;
   
   public class IconImageCell extends EventDispatcher
   {
      
      public static const ITEM:String = "item";
      
      public static const SKILL:String = "skill";
      
      private var _container:DisplayObjectContainer;
      
      private var _url:String;
      
      private var _callFunction:Function;
      
      private var _iconWidth:Number;
      
      private var _iconHeight:Number;
      
      private var _iconType:String;
      
      private var _resID:uint;
      
      private var _bitmap:Bitmap;
      
      private var _bitmapData:BitmapData;
      
      private var _info:Object;
      
      public function IconImageCell(param1:DisplayObjectContainer, param2:Number = 50, param3:Number = 50)
      {
         super();
         this._container = param1;
         this._iconWidth = param2;
         this._iconHeight = param3;
         this.addEvent();
      }
      
      public function setData(param1:Object = null, param2:String = "item", param3:Function = null) : void
      {
         var _loc4_:uint = 0;
         this.clear();
         if(!param1)
         {
            return;
         }
         this._info = param1;
         this._iconType = param2;
         if(param2 == "item")
         {
            _loc4_ = SingleItemInfo(param1).itemID;
         }
         if(_loc4_ == 0)
         {
            return;
         }
         this._iconType = param2;
         this._callFunction = param3;
         this.loadIconRes(_loc4_,param2);
      }
      
      private function addEvent() : void
      {
         this._container.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function removeEvent() : void
      {
         this._container.removeEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         dispatchEvent(new IconCellEvent(IconCellEvent.ICONCELL_CLICK));
      }
      
      public function loadIconRes(param1:uint, param2:String = "item") : void
      {
         switch(param2)
         {
            case ITEM:
               this._url = ClientConfig.getItemIcon(param1);
         }
         SwfCache.getSwfInfo(this._url,this.onLoadComplete);
      }
      
      private function onLoadComplete(param1:SwfInfo) : void
      {
         var _loc2_:Sprite = null;
         var _loc4_:Sprite = null;
         _loc2_ = param1.content as Sprite;
         if(this._container)
         {
            DisplayUtil.removeAllChild(this._container);
         }
         DisplayUtil.stopAllMovieClip(_loc2_,1);
         var _loc3_:Rectangle = _loc2_.getBounds(_loc2_);
         _loc4_ = new Sprite();
         _loc2_.x = -_loc3_.x;
         _loc2_.y = -_loc3_.y;
         _loc4_.addChild(_loc2_);
         var _loc5_:Sprite = new Sprite();
         _loc5_.addChild(_loc4_);
         var _loc6_:Sprite = new Sprite();
         _loc6_.addChild(_loc5_);
         if(!this._bitmap)
         {
            this._bitmap = new Bitmap();
         }
         if(this._bitmapData)
         {
            this._bitmapData.dispose();
            this._bitmapData = null;
         }
         this._bitmapData = new BitmapData(this._iconWidth,this._iconWidth,true,16776960);
         this._bitmapData.draw(_loc6_);
         this._bitmap.bitmapData = this._bitmapData;
         this._bitmap.width = this._iconWidth;
         this._bitmap.height = this._iconHeight;
         var _loc7_:Shape = new Shape();
         _loc7_.graphics.clear();
         _loc7_.graphics.beginFill(16776960,0.001);
         _loc7_.graphics.drawRect(0,0,this._iconWidth,this._iconHeight);
         _loc7_.graphics.endFill();
         this._container.addChild(_loc7_);
         this._container.addChild(this._bitmap);
         DisplayUtil.removeAllChild(_loc4_);
         DisplayUtil.removeAllChild(_loc5_);
         DisplayUtil.removeAllChild(_loc6_);
         _loc2_ = null;
         _loc4_ = null;
         _loc5_ = null;
         _loc6_ = null;
         if(this._callFunction != null)
         {
            this._callFunction(this._bitmap);
         }
      }
      
      private function clear() : void
      {
         DisplayUtil.removeAllChild(this._container);
      }
      
      public function get info() : Object
      {
         return this._info;
      }
      
      public function get type() : String
      {
         return this._iconType;
      }
      
      public function get container() : DisplayObjectContainer
      {
         return this._container;
      }
      
      public function destroy() : void
      {
         this._container = null;
         this._callFunction = null;
         this._bitmap = null;
         if(this._bitmapData)
         {
            this._bitmapData.dispose();
         }
         this._bitmapData = null;
         this._url = null;
         this._info = null;
      }
   }
}

