package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.FeatureXMLInfo;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.UIManager;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class FeatureIcon extends Sprite
   {
      
      private static var _tipsMC:Sprite;
      
      private static var _placeHolder:String = String.fromCharCode(12288);
      
      protected var _featureID:int;
      
      protected var _url:String;
      
      protected var _content:DisplayObject;
      
      public function FeatureIcon()
      {
         super();
         addEventListener(MouseEvent.ROLL_OVER,this.overHandle);
         addEventListener(MouseEvent.ROLL_OUT,this.outHandle);
      }
      
      private function overHandle(param1:MouseEvent) : void
      {
         if(_tipsMC == null)
         {
            _tipsMC = UIManager.getSprite("Tip_FeatureTipsPanel");
         }
         LayerManager.topLevel.addChild(_tipsMC);
         LayerManager.stage.addEventListener(MouseEvent.MOUSE_MOVE,this.mouseMoveHandler);
         this.mouseMoveHandler();
         _tipsMC["nameLabel"].text = FeatureXMLInfo.getName(this._featureID);
         _tipsMC["descLabel"].text = _placeHolder + _placeHolder + _placeHolder + _placeHolder + _placeHolder + FeatureXMLInfo.getDesc(this._featureID);
      }
      
      private function outHandle(param1:MouseEvent) : void
      {
         LayerManager.stage.removeEventListener(MouseEvent.MOUSE_MOVE,this.mouseMoveHandler);
         DisplayUtil.removeForParent(_tipsMC);
      }
      
      private function mouseMoveHandler(param1:MouseEvent = null) : void
      {
         if(LayerManager.stage.mouseX + _tipsMC.width + 20 >= LayerManager.stageWidth)
         {
            _tipsMC.x = LayerManager.stageWidth - _tipsMC.width - 10;
         }
         else
         {
            _tipsMC.x = LayerManager.stage.mouseX + 10;
         }
         if(LayerManager.stage.mouseY + _tipsMC.height + 20 >= LayerManager.stageHeight)
         {
            _tipsMC.y = LayerManager.stageHeight - _tipsMC.height - 10;
         }
         else
         {
            _tipsMC.y = LayerManager.stage.mouseY + 20;
         }
      }
      
      public function setID(param1:uint) : void
      {
         this.clear();
         this._featureID = param1;
         this._url = this.getURL();
         SwfCache.getSwfInfo(this._url,this.onLoad);
      }
      
      protected function getURL() : String
      {
         return ClientConfig.getFeatureIcon(this._featureID);
      }
      
      private function onLoad(param1:SwfInfo) : void
      {
         this._content = param1.content as Sprite;
         addChild(this._content);
      }
      
      public function clear() : void
      {
         if(this._url != "")
         {
            SwfCache.cancel(this._url,this.onLoad);
         }
         if(this._content)
         {
            DisplayUtil.removeForParent(this._content);
            this._content = null;
         }
         this._url = "";
      }
      
      public function destroy() : void
      {
         this.clear();
         DisplayUtil.removeForParent(this);
         removeEventListener(MouseEvent.ROLL_OVER,this.overHandle);
         removeEventListener(MouseEvent.ROLL_OUT,this.outHandle);
         LayerManager.stage.removeEventListener(MouseEvent.MOUSE_MOVE,this.mouseMoveHandler);
      }
   }
}

