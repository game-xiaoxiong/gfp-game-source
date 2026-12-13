package com.gfp.core.popup
{
   import com.gfp.core.manager.LayerManager;
   import com.gfp.module.BaseViewModule;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.filters.BlurFilter;
   import flash.geom.Rectangle;
   import org.taomee.utils.DisplayUtil;
   
   public class PopUpManager
   {
      
      private static var _instance:PopUpManager;
      
      private var _catchBmp:Bitmap;
      
      private var _darkLayer:Sprite;
      
      private var _map:Vector.<BaseViewModule>;
      
      private var _catchModule:BaseViewModule;
      
      public function PopUpManager()
      {
         super();
         this._darkLayer = new Sprite();
         this._darkLayer.graphics.beginFill(0,0.6);
         this._darkLayer.graphics.drawRect(0,0,LayerManager.MAX_WIDTH,LayerManager.MAX_HEIGHT);
         this._darkLayer.graphics.endFill();
         this._map = new Vector.<BaseViewModule>();
      }
      
      public static function get instance() : PopUpManager
      {
         return _instance = _instance || new PopUpManager();
      }
      
      public function catchScreen(param1:BaseViewModule) : void
      {
         var _loc2_:BitmapData = null;
         var _loc3_:BlurFilter = null;
         var _loc4_:int = 0;
         if(param1.modalType != ModalType.NONE)
         {
            if(this._catchBmp == null)
            {
               this._catchModule = param1;
               _loc2_ = new BitmapData(LayerManager.stageWidth,LayerManager.stageHeight);
               _loc2_.draw(LayerManager.root,null,null,null,new Rectangle(-LayerManager.root.x,-LayerManager.root.y,LayerManager.stageWidth,LayerManager.stageHeight));
               _loc3_ = new BlurFilter(4,4);
               this._catchBmp = new Bitmap();
               this._catchBmp.bitmapData = _loc2_;
               this._catchBmp.filters = [_loc3_];
               _loc4_ = LayerManager.root.getChildIndex(LayerManager.topLevel);
               LayerManager.root.addChildAt(this._catchBmp,_loc4_);
               LayerManager.mapLevel.visible = false;
               LayerManager.toolUiLevel.visible = false;
               LayerManager.uiLevel.visible = false;
               LayerManager.toolsLevel.visible = false;
               LayerManager.gameLevel.visible = false;
            }
         }
      }
      
      public function add(param1:BaseViewModule) : void
      {
         if(param1.modalType != ModalType.NONE && this._map.indexOf(param1) == -1)
         {
            this._map.push(param1);
            this.reset();
         }
      }
      
      public function remove(param1:BaseViewModule) : void
      {
         if(param1.modalType != ModalType.NONE)
         {
            if(this._catchModule == param1 && Boolean(this._catchBmp))
            {
               this._catchModule = null;
               this._catchBmp.bitmapData.dispose();
               DisplayUtil.removeForParent(this._catchBmp);
               LayerManager.mapLevel.visible = true;
               LayerManager.toolUiLevel.visible = true;
               LayerManager.uiLevel.visible = true;
               LayerManager.toolsLevel.visible = true;
               LayerManager.gameLevel.visible = true;
               this._catchBmp = null;
            }
         }
         var _loc2_:int = this._map.indexOf(param1);
         if(param1.modalType != ModalType.NONE && _loc2_ != -1)
         {
            this._map.splice(_loc2_,1);
            this.reset();
         }
      }
      
      private function reset() : void
      {
         var _loc3_:BaseViewModule = null;
         var _loc1_:int = -1;
         var _loc2_:int = int(this._map.length);
         while(--_loc2_ >= 0)
         {
            _loc3_ = this._map[_loc2_];
            if(Boolean(_loc3_.modalType == ModalType.DARK) && Boolean(_loc3_.sprite) && Boolean(_loc3_.sprite.parent))
            {
               _loc1_ = _loc2_;
               break;
            }
         }
         if(this._darkLayer.parent)
         {
            this._darkLayer.parent.removeChild(this._darkLayer);
         }
         if(_loc1_ != -1)
         {
            LayerManager.topLevel.addChildAt(this._darkLayer,_loc3_.sprite.parent.getChildIndex(_loc3_.sprite));
         }
      }
   }
}

