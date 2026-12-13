package com.gfp.core.effect.skill
{
   import com.gfp.core.CommandID;
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.effect.BaseEffect;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.ServerBuffManager;
   import com.gfp.core.model.UserModel;
   import com.gfp.core.net.SocketConnection;
   import com.greensock.TweenLite;
   import flash.events.KeyboardEvent;
   import flash.ui.Keyboard;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import org.taomee.net.SocketEvent;
   
   public class TianCeQuickShot extends BaseEffect
   {
      
      private var _user:UserModel;
      
      private var _keyCode:int;
      
      private var _prevTime:int;
      
      private var _count:int;
      
      public function TianCeQuickShot()
      {
         super();
      }
      
      override protected function doStart() : void
      {
         this._user = _target as UserModel;
         LayerManager.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownHandle);
         SocketConnection.addCmdListener(CommandID.HORSE_EXTRA_ATK,this.responseExtraAtk);
         if(ServerBuffManager.instance.keyBoardControlType == KeyController.CONTROL_WASD)
         {
            this._keyCode = Keyboard.J;
         }
         else
         {
            this._keyCode = Keyboard.C;
         }
      }
      
      protected function onKeyDownHandle(param1:KeyboardEvent) : void
      {
         var _loc2_:int = getTimer();
         if(param1.keyCode == this._keyCode && _loc2_ - this._prevTime > 100 && this._count < 15)
         {
            _loc2_ = this._prevTime;
            this.sendToServer();
         }
      }
      
      private function sendToServer() : void
      {
         SocketConnection.send(CommandID.HORSE_EXTRA_ATK);
      }
      
      private function responseExtraAtk(param1:SocketEvent) : void
      {
         var _loc2_:ByteArray = param1.data as ByteArray;
         this._count = _loc2_.readUnsignedInt();
         this.showCount(this._count);
      }
      
      private function showCount(param1:int) : void
      {
         var ui:NumberUI = null;
         var count:int = param1;
         ui = new NumberUI(count);
         LayerManager.topLevel.addChild(ui);
         ui.x = LayerManager.stageWidth - 66 >> 1;
         ui.y = 300;
         TweenLite.to(ui,1,{
            "alpha":0,
            "y":"-200",
            "onComplete":function():void
            {
               ui.destroy();
            }
         });
      }
      
      override public function destroy() : void
      {
         if(this._user)
         {
            this._user = null;
         }
         LayerManager.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDownHandle);
         SocketConnection.removeCmdListener(CommandID.HORSE_EXTRA_ATK,this.responseExtraAtk);
         super.destroy();
      }
   }
}

import com.gfp.core.cache.SwfCache;
import com.gfp.core.cache.SwfInfo;
import com.gfp.core.config.ClientConfig;
import com.gfp.core.utils.UINumberUtil;
import flash.display.Sprite;
import org.taomee.utils.DisplayUtil;

class NumberUI extends Sprite
{
   
   private var _count:int;
   
   public function NumberUI(param1:int)
   {
      super();
      this._count = param1;
      SwfCache.getSwfInfo(ClientConfig.getSubUI("TianCeQuickShotUI"),this.loadedHandle);
   }
   
   private function loadedHandle(param1:SwfInfo) : void
   {
      var _loc2_:Sprite = param1.content as Sprite;
      UINumberUtil.formatSpriteNumber(this._count,2,_loc2_);
      addChild(_loc2_);
   }
   
   public function destroy() : void
   {
      SwfCache.cancel(ClientConfig.getSubUI("TianCeQuickShotUI"),this.loadedHandle);
      DisplayUtil.removeAllChild(this);
      DisplayUtil.removeForParent(this);
   }
}
