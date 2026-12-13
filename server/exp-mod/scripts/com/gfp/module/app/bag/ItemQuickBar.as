package com.gfp.module.app.bag
{
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.manager.KeyManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.ui.QuickButton;
   import com.gfp.core.utils.KeyCodeType;
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.taomee.utils.DisplayUtil;
   
   public class ItemQuickBar extends Sprite
   {
      
      private static var _instance:ItemQuickBar;
      
      private static const DATA_NAME:String = "ItemInfo";
      
      private var _btnList:Array;
      
      private var _isChange:Boolean = false;
      
      private var _keyInfoCurrent:KeyInfo;
      
      private var _btnClose:SimpleButton;
      
      public function ItemQuickBar()
      {
         var bg:Sprite;
         this._btnList = [];
         super();
         bg = new UI_BagPanel_ShortCut();
         addChild(bg);
         KeyManager.itemQuickKeys.forEach(function(item:uint, index:int, vector:Vector.<uint>):void
         {
            var info:KeyInfo = KeyManager.getSingleInfoForFuncID(item);
            var btn:QuickButton = new QuickButton(info);
            btn.buttonMode = true;
            btn.setBackground(UIManager.getSprite("Panel_Background_5"));
            btn.init(info.dataID,info.type,info.lv);
            btn.y = 30;
            btn.x = index * (btn.width + 13) + 38.7;
            _btnList.push(btn);
            addChild(btn);
            btn.addEventListener(MouseEvent.MOUSE_DOWN,onItemDown);
         });
         this._btnClose = bg["closeBtn"];
         this._btnClose.addEventListener(MouseEvent.CLICK,this.onClose);
      }
      
      public static function getInstance() : ItemQuickBar
      {
         if(_instance == null)
         {
            _instance = new ItemQuickBar();
         }
         return _instance;
      }
      
      public function show(parent:DisplayObjectContainer = null) : void
      {
         if(Boolean(parent))
         {
            parent.addChild(this);
         }
      }
      
      public function hide() : void
      {
         this.save();
         DisplayUtil.removeForParent(this,false);
      }
      
      public function destroy() : void
      {
         this.hide();
         this._btnList.forEach(function(item:QuickButton, index:int, array:Array):void
         {
            item.removeEventListener(MouseEvent.MOUSE_DOWN,onItemDown);
            item.destroy();
         });
         this._btnList = null;
      }
      
      public function setTarget(keyInfo:KeyInfo) : void
      {
         this._keyInfoCurrent = keyInfo;
      }
      
      public function save() : void
      {
         var infos:Array = null;
         infos = [];
         this._btnList.forEach(function(item:QuickButton, index:int, array:Array):void
         {
            var info:KeyInfo = null;
            if(Boolean(item.dataID))
            {
               info = new KeyInfo();
               info.funcID = item.funcID;
               info.type = item.keyType;
               info.code = item.keyCode;
               info.dataID = item.dataID;
               info.name = item.keyName;
               infos.push(info);
            }
         });
         KeyManager.setItemQuickKeys(infos);
      }
      
      private function onItemDown(e:MouseEvent) : void
      {
         var btn:QuickButton = e.currentTarget as QuickButton;
         if(Boolean(this._keyInfoCurrent))
         {
            btn.init(this._keyInfoCurrent.dataID,KeyCodeType.ITEM);
         }
         this.hide();
      }
      
      private function onClose(e:MouseEvent) : void
      {
         DisplayUtil.removeForParent(this,false);
      }
   }
}

