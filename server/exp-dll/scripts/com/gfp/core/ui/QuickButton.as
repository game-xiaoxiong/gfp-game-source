package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.utils.KeyCodeType;
   import flash.display.DisplayObject;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import org.taomee.manager.DepthManager;
   import org.taomee.utils.AlignType;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.GraphicsUtil;
   
   public class QuickButton extends ViewSprite
   {
      
      private static const TOWER_STAGE_MIN:uint = 801;
      
      private static const TOWER_STAGE_MAX:uint = 900;
      
      public var lv:uint;
      
      protected var _bg:Sprite;
      
      protected var _icon:DisplayObject;
      
      private var _txtName:TextField;
      
      protected var _txtNum:TextField;
      
      private var _funcID:uint;
      
      protected var _keyName:String = "";
      
      private var _keyCode:uint;
      
      private var _keyType:uint;
      
      private var _dataID:uint;
      
      private var _cdTargetID:uint;
      
      private var _cdTotal:uint;
      
      private var _cdRun:uint;
      
      protected var _cdGray:Shape;
      
      protected var _cdMask:Shape = new Shape();
      
      private var _keyInfo:KeyInfo;
      
      private var _enabled:Boolean = true;
      
      private var _itemNum:int;
      
      private var _itemCountAvailable:Boolean = false;
      
      private var _itemLevelAvailable:Boolean = false;
      
      private var _itemPvpAvailable:Boolean = false;
      
      private var _mapType:int;
      
      private var _stageID:uint;
      
      private var _iconUrl:String;
      
      public function QuickButton(param1:KeyInfo, param2:int = -1)
      {
         super();
         this._keyInfo = param1;
         this._funcID = param1.funcID;
         if(param2 != -1)
         {
            this._keyCode = param2;
         }
         else
         {
            this._keyCode = param1.code;
         }
         this._keyName = param1.name;
         mouseChildren = false;
         this.creatNameTxt();
         this.creatGrayMC();
      }
      
      protected function creatGrayMC() : void
      {
         this._cdGray = new Shape();
         this._cdGray.graphics.beginFill(0,0.6);
         this._cdGray.graphics.drawRect(0,0,40,40);
         this._cdGray.graphics.endFill();
      }
      
      protected function creatNameTxt() : void
      {
         this._txtName = new TextField();
         this._txtName.textColor = 16777215;
         this._txtName.autoSize = TextFieldAutoSize.LEFT;
         addChild(this._txtName);
         this._txtName.text = this._keyName;
         this._txtName.width = this._txtName.textWidth;
         this._txtName.height = this._txtName.textHeight;
      }
      
      public function get keyInfo() : KeyInfo
      {
         return this._keyInfo;
      }
      
      public function get funcID() : uint
      {
         return this._funcID;
      }
      
      public function get keyCode() : uint
      {
         return this._keyCode;
      }
      
      public function get keyName() : String
      {
         return this._keyName;
      }
      
      public function get keyType() : uint
      {
         return this._keyType;
      }
      
      public function get dataID() : uint
      {
         return this._dataID;
      }
      
      public function get itemNum() : int
      {
         return this._itemNum;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         if(this._enabled != param1)
         {
            this._enabled = param1;
            this.updateStatus();
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(this._bg)
         {
            this._bg.cacheAsBitmap = false;
         }
         this._bg = null;
         this._icon = null;
         this._txtName = null;
         SwfCache.cancel(this._iconUrl,this.onLoad);
      }
      
      public function clear() : void
      {
         SwfCache.cancel(this._iconUrl,this.onLoad);
         if(this._icon)
         {
            DisplayUtil.removeForParent(this._icon);
            this._icon = null;
         }
         this._dataID = 0;
         this._keyType = 0;
         this.lv = 0;
      }
      
      public function setBackground(param1:Sprite, param2:Boolean = false) : void
      {
         if(param1)
         {
            this._bg = param1;
            this._bg.cacheAsBitmap = true;
            addChildAt(this._bg,0);
            width = this._bg.width;
            height = this._bg.height;
            this._txtName.x = 2;
            this._txtName.y = 2;
            this._txtNum = param1["num_tf"];
            if(param2)
            {
               DisplayUtil.removeAllChild(this._bg);
               this._bg.addChild(this._txtNum);
            }
         }
      }
      
      public function init(param1:uint, param2:int, param3:uint = 0) : void
      {
         if(this._dataID != param1)
         {
            this.clear();
         }
         this._dataID = param1;
         this._keyType = param2;
         this.lv = param3;
         if(this._dataID > 0)
         {
            if(this._keyType == KeyCodeType.SKILL)
            {
               this._iconUrl = ClientConfig.getSkillIcon(this._dataID,param3);
               SwfCache.getSwfInfo(this._iconUrl,this.onLoad);
            }
            else if(this._keyType == KeyCodeType.ITEM)
            {
               this._iconUrl = ClientConfig.getItemIcon(this._dataID);
               SwfCache.getSwfInfo(this._iconUrl,this.onLoad);
            }
         }
      }
      
      public function set count(param1:uint) : void
      {
         if(this._keyInfo.dataID != 0 && Boolean(this._txtNum))
         {
            this._txtNum.text = param1.toString();
            this._itemNum = param1;
            if(this._itemNum <= 0)
            {
               this._itemCountAvailable = false;
            }
            else
            {
               this._itemCountAvailable = true;
            }
            this.updateItemStatus();
         }
      }
      
      public function checkUserLevel() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(this._keyType == KeyCodeType.ITEM)
         {
            _loc1_ = int(MainManager.actorModel.info.lv);
            _loc2_ = int(ItemXMLInfo.getUserLevel(this._keyInfo.dataID));
            if(_loc1_ < _loc2_)
            {
               this._itemLevelAvailable = false;
            }
            else
            {
               this._itemLevelAvailable = true;
            }
            this.updateItemStatus();
         }
      }
      
      public function checkUserHpMp() : void
      {
         var _loc1_:int = 0;
         var _loc2_:SkillLevelInfo = null;
         if(this._keyType == KeyCodeType.SKILL)
         {
            if(this._keyInfo != null && this._keyInfo.dataID > 0)
            {
               if(SkillXMLInfo.getType(this._keyInfo.dataID) == 1)
               {
                  return;
               }
               _loc1_ = int(ItemXMLInfo.getUserLevel(this._keyInfo.dataID));
               _loc2_ = SkillXMLInfo.getLevelInfo(this._keyInfo.dataID,this._keyInfo.lv);
               this._enabled = true;
               if(SkillXMLInfo.caculateMP(this._keyInfo.dataID,this._keyInfo.lv) > MainManager.actorModel.getMP())
               {
                  this._enabled = false;
               }
               if(_loc2_.hp > MainManager.actorModel.getHP())
               {
                  this._enabled = false;
               }
               this.updateStatus();
            }
         }
      }
      
      public function checkMapType(param1:int, param2:uint) : void
      {
         this._mapType = param1;
         this._stageID = param2;
         this.updateItemStatus();
      }
      
      private function checkPvpAvailable() : void
      {
         var _loc1_:Boolean = false;
         if(this._keyType == KeyCodeType.ITEM)
         {
            _loc1_ = ItemXMLInfo.getPvpAvailable(this._keyInfo.dataID);
            if(_loc1_)
            {
               this._itemPvpAvailable = true;
            }
            else
            {
               this._itemPvpAvailable = false;
            }
            this.updateItemStatus();
         }
      }
      
      private function checkTowerAvailable() : void
      {
         var _loc1_:Boolean = false;
         if(this._keyType == KeyCodeType.ITEM)
         {
            MapManager.mapInfo;
            _loc1_ = ItemXMLInfo.getPvpAvailable(this._keyInfo.dataID);
            if(_loc1_)
            {
               this._itemPvpAvailable = true;
            }
            else
            {
               this._itemPvpAvailable = false;
            }
            this.updateItemStatus();
         }
      }
      
      private function updateItemStatus() : void
      {
         this._enabled = true;
         if(this.isInPvpMap())
         {
            if(this._itemCountAvailable && this._itemLevelAvailable && this._itemPvpAvailable)
            {
               this._enabled = true;
            }
            else
            {
               this._enabled = false;
            }
         }
         else if(this.isInTowerMap())
         {
            if(this._keyType == KeyCodeType.ITEM && !ItemManager.isRepairRobotItem(this._dataID))
            {
               this._enabled = false;
            }
         }
         else if(this._itemCountAvailable && this._itemLevelAvailable)
         {
            this._enabled = true;
         }
         else
         {
            this._enabled = false;
         }
         this.updateStatus();
      }
      
      private function updateStatus() : void
      {
         if(this._enabled)
         {
            if(this._cdGray.mask == null)
            {
               this._cdGray.mask = this._cdMask;
            }
         }
         else if(this._cdGray.mask != null)
         {
            this._cdGray.mask = null;
            this._cdMask.graphics.clear();
         }
      }
      
      private function isInPvpMap() : Boolean
      {
         return this._mapType == MapType.PVP;
      }
      
      private function isInTowerMap() : Boolean
      {
         return this._stageID >= TOWER_STAGE_MIN && this._stageID <= TOWER_STAGE_MAX;
      }
      
      public function get icon() : DisplayObject
      {
         return this._icon;
      }
      
      public function resetIconPos() : void
      {
         if(this._icon)
         {
            DisplayUtil.align(this._icon,new Rectangle(0,0,_width,_height),AlignType.MIDDLE_CENTER);
         }
      }
      
      protected function onLoad(param1:SwfInfo) : void
      {
         this._icon = param1.content;
         this._icon.width = 40;
         this._icon.height = 40;
         this._bg.addChild(this._icon);
         addChild(this._cdGray);
         DisplayUtil.align(this._icon,new Rectangle(0,0,_width,_height),AlignType.MIDDLE_CENTER);
         DisplayUtil.align(this._cdGray,new Rectangle(0,0,_width,_height),AlignType.MIDDLE_CENTER);
         this._cdMask.x = this._cdGray.x;
         this._cdMask.y = this._cdGray.y;
         addChild(this._cdMask);
         if(this._keyType == KeyCodeType.ITEM && this._txtNum != null && int(this._txtNum.text) == 0)
         {
            this._cdGray.mask = null;
         }
         else
         {
            this._cdGray.mask = this._cdMask;
         }
         this.checkUserLevel();
         this.checkPvpAvailable();
         if(this._txtName)
         {
            DepthManager.bringToTop(this._txtName);
         }
         if(this._txtNum)
         {
            DepthManager.bringToTop(this._txtNum);
         }
      }
      
      public function get textName() : TextField
      {
         return this._txtName;
      }
      
      public function startCD(param1:uint, param2:uint) : void
      {
         if(!this._enabled)
         {
            return;
         }
         if(param1 > this._cdTotal - this._cdRun)
         {
            this._cdTargetID = param2;
            this._cdTotal = param1;
            this._cdRun = 0;
            this.updateCDShow();
         }
      }
      
      public function updateCD(param1:uint, param2:uint) : void
      {
         if(this._cdTargetID == param2)
         {
            this._cdRun = param1;
            this.updateCDShow();
         }
      }
      
      public function endCD(param1:uint) : void
      {
         if(this._cdTargetID == param1)
         {
            this._cdTargetID = 0;
            this._cdTotal = 0;
            this._cdRun = 0;
            this.updateCDShow();
         }
      }
      
      public function updateCDShow() : void
      {
         if(!this._enabled)
         {
            return;
         }
         this._cdMask.graphics.clear();
         this._cdMask.graphics.lineStyle(1,65280);
         this._cdMask.graphics.beginFill(65280);
         var _loc1_:Number = this._cdRun / this._cdTotal;
         var _loc2_:Number = 90 - 360 * _loc1_;
         var _loc3_:Number = -360 * (1 - _loc1_);
         GraphicsUtil.drawWedge(this._cdMask.graphics,20,20,_loc2_,_loc3_,30);
         this._cdGray.mask = this._cdMask;
      }
      
      public function get cdRun() : uint
      {
         return this._cdRun;
      }
      
      public function get cdTotal() : uint
      {
         return this._cdTotal;
      }
      
      public function get cdTargetID() : uint
      {
         return this._cdTargetID;
      }
   }
}

