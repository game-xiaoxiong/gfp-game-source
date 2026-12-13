package com.gfp.module.app.bag.baglist
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.events.CDEvent;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.manager.CDManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.ui.ItemIcon;
   import flash.display.DisplayObject;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.GraphicsUtil;
   
   public class BagListItem extends Sprite
   {
      
      private var _info:*;
      
      private var _icon:ItemIcon;
      
      private var _con:Sprite;
      
      private var _txt:TextField;
      
      private var _url:String = "";
      
      private var _cdGray:Shape;
      
      private var _cdMask:Shape;
      
      private var _cdTargetID:uint;
      
      private var _cdTotal:uint;
      
      private var _cdRun:uint;
      
      private var _unusableMaskArray:Array = [];
      
      private var _isForBag:Boolean;
      
      public function BagListItem(isForBag:Boolean = false)
      {
         var bg:Sprite = null;
         super();
         mouseChildren = false;
         this._icon = new ItemIcon(true);
         this._isForBag = isForBag;
         if(isForBag)
         {
            bg = new UI_BagItemPanel();
         }
         else
         {
            bg = new UI_BagPanel_itemPanel();
         }
         addChild(bg);
         this._con = bg["mc"];
         this._txt = bg["num_txt"];
         this._icon.x = 3;
         this._icon.y = 3;
         this._con.addChild(this._icon);
         this.createCDGray();
         this.createCDMask();
      }
      
      private function createCDGray() : void
      {
         this._cdGray = new Shape();
         var g:Graphics = this._cdGray.graphics;
         g.beginFill(0,0.5);
         g.drawRect(0,0,40,40);
         g.endFill();
         this._cdGray.x = 3;
         addChild(this._cdGray);
      }
      
      private function createCDMask() : void
      {
         this._cdMask = new Shape();
         this._cdMask.x = this._cdGray.x;
         this._cdMask.y = this._cdGray.y;
         this._cdGray.mask = this._cdMask;
         addChild(this._cdMask);
      }
      
      private function hideCD() : void
      {
         DisplayUtil.removeForParent(this._cdGray);
      }
      
      private function showCD() : void
      {
         if(!(this._info is SingleItemInfo))
         {
            return;
         }
         if(!CDManager.itemCD.cdContains(SingleItemInfo(this._info).itemID))
         {
            this._cdTotal = 0;
            this._cdRun = 0;
         }
         this.clearCDGray();
         addChild(this._cdGray);
      }
      
      private function clearCDGray() : void
      {
         this._cdMask.graphics.clear();
      }
      
      private function startCD(cdTotal:uint, cdTargetID:uint) : void
      {
         if(cdTotal > this._cdTotal - this._cdRun)
         {
            this._cdTargetID = cdTargetID;
            this._cdTotal = cdTotal;
            this._cdRun = 0;
            this.updateCDShow();
         }
      }
      
      private function updateCD(cdRun:uint, cdTargetID:uint, cdTotal:uint) : void
      {
         if(this._cdTargetID == cdTargetID)
         {
            this._cdRun = cdRun;
            this._cdTotal = cdTotal;
            this.updateCDShow();
         }
      }
      
      private function endCD(cdTargetID:uint) : void
      {
         if(this._cdTargetID == cdTargetID)
         {
            this._cdTargetID = 0;
            this._cdTotal = 0;
            this._cdRun = 0;
            this.updateCDShow();
         }
      }
      
      private function updateCDShow() : void
      {
         var g:Graphics = this._cdMask.graphics;
         g.clear();
         g.lineStyle(1,65280);
         g.beginFill(65280);
         var percent:Number = this._cdRun / this._cdTotal;
         var beginAngle:Number = 90 - 360 * percent;
         var angle:Number = -360 * (1 - percent);
         GraphicsUtil.drawWedge(g,20,20,beginAngle,angle,30);
         this._cdGray.mask = this._cdMask;
      }
      
      public function getRemainCDTime() : int
      {
         return this._cdTotal;
      }
      
      public function get icon() : DisplayObject
      {
         return this._icon;
      }
      
      public function setItemInfo(i:SingleItemInfo) : void
      {
         this._info = i;
         if(this._info.itemNum > 1)
         {
            this._txt.text = this._info.itemNum.toString();
         }
         this._icon.setID(i.itemID);
         this.showCD();
         this.addCDEventListener();
      }
      
      private function addCDEventListener() : void
      {
         var itemCatlogId:uint = 0;
         if(this._info is SingleItemInfo)
         {
            itemCatlogId = uint(ItemXMLInfo.getCatID(this._info.itemID));
            if(itemCatlogId == ItemXMLInfo.MEDICINE_CAT)
            {
               CDManager.itemCD.addEventListener(CDEvent.START,this.onItemCD);
               CDManager.itemCD.addEventListener(CDEvent.RUNING,this.onItemCD);
               CDManager.itemCD.addEventListener(CDEvent.RUNED,this.onItemCD);
               CDManager.itemCD.addEventListener(CDEvent.CDING,this.onItemCD);
               CDManager.itemCD.addEventListener(CDEvent.CDED,this.onItemCD);
            }
         }
      }
      
      private function removeCDEventListener() : void
      {
         var itemCatlogId:uint = 0;
         if(this._info is SingleItemInfo)
         {
            itemCatlogId = uint(ItemXMLInfo.getCatID(this._info.itemID));
            if(itemCatlogId == ItemXMLInfo.MEDICINE_CAT)
            {
               CDManager.itemCD.removeEventListener(CDEvent.START,this.onItemCD);
               CDManager.itemCD.removeEventListener(CDEvent.RUNING,this.onItemCD);
               CDManager.itemCD.removeEventListener(CDEvent.RUNED,this.onItemCD);
               CDManager.itemCD.removeEventListener(CDEvent.CDING,this.onItemCD);
               CDManager.itemCD.removeEventListener(CDEvent.CDED,this.onItemCD);
            }
         }
      }
      
      private function onItemCD(evt:CDEvent) : void
      {
         var cdType:int = 0;
         var evtType:String = evt.type;
         var targetCDType:int = int(CDManager.itemCD.getCDType(evt.targetID));
         switch(evtType)
         {
            case CDEvent.START:
               if(evt.targetID == SingleItemInfo(this._info).itemID)
               {
                  this.startCD(evt.cdTime,evt.targetID);
               }
               else
               {
                  cdType = int(CDManager.itemCD.getCDType(SingleItemInfo(this._info).itemID));
                  if(cdType != targetCDType)
                  {
                     break;
                  }
                  this.startCD(evt.runTime,evt.targetID);
               }
               break;
            case CDEvent.RUNING:
               if(evt.targetID != SingleItemInfo(this._info).itemID)
               {
                  this.updateCD(evt.time,evt.targetID,evt.runTime);
               }
               break;
            case CDEvent.RUNED:
               if(evt.targetID != SingleItemInfo(this._info).itemID)
               {
                  this.endCD(evt.targetID);
               }
               break;
            case CDEvent.CDING:
               if(evt.targetID == SingleItemInfo(this._info).itemID)
               {
                  this.updateCD(evt.time,evt.targetID,evt.cdTime);
               }
               break;
            case CDEvent.CDED:
               if(evt.targetID == SingleItemInfo(this._info).itemID)
               {
                  this.endCD(evt.targetID);
               }
         }
      }
      
      public function setEquipInfo(i:SingleEquipInfo) : void
      {
         this._info = i;
         this._icon.setID(i.itemID);
         var equipInfo:SingleEquipInfo = this._info as SingleEquipInfo;
         if(this.isNotJewelry(i.itemID))
         {
            this.markIconUnusable(this._icon,16711680);
         }
         if(this.isLevelUnavailable(i.itemID) || this.isOnlyForVip(i.itemID) || this.isStoreDecorateItem(i.itemID))
         {
            this.markIconUnusable(this._icon,0);
         }
      }
      
      public function get info() : *
      {
         return this._info;
      }
      
      public function set text(v:String) : void
      {
         this._txt.text = v;
      }
      
      public function clear() : void
      {
         this.hideCD();
         this.removeCDEventListener();
         this._info = null;
         this._con.filters = [];
         this._txt.text = "";
         this.clearIconUnusableMask();
         this._icon.clear();
      }
      
      public function set overFilter(bOver:Boolean) : void
      {
         if(bOver)
         {
            this._con.filters = [new GlowFilter(16711680)];
         }
         else
         {
            this._con.filters = [];
         }
      }
      
      private function isNotJewelry(equipId:uint) : Boolean
      {
         if(!ItemXMLInfo.isFashionEquip(equipId) || !MainManager.actorInfo.isTurnBack || Boolean(ItemXMLInfo.isTurnBack(equipId)))
         {
            return ItemXMLInfo.isMagicWeapon(equipId) == false && ItemXMLInfo.getCatID(equipId) != ItemXMLInfo.JEWELRY_CAT && ItemXMLInfo.getCatID(equipId) != MainManager.actorInfo.roleType;
         }
         return true;
      }
      
      private function isLevelUnavailable(equipId:uint) : Boolean
      {
         if(ItemXMLInfo.isTurnBack(equipId) == MainManager.actorInfo.isTurnBack)
         {
            return ItemXMLInfo.getUserLevel(equipId) > MainManager.actorInfo.lv;
         }
         return ItemXMLInfo.isTurnBack(equipId);
      }
      
      private function isOnlyForVip(equipId:uint) : Boolean
      {
         return Boolean(ItemXMLInfo.getVipOnly(equipId)) && MainManager.actorInfo.isVip == false;
      }
      
      private function isStoreDecorateItem(equipId:uint) : Boolean
      {
         return ItemXMLInfo.getEquipPart(equipId) == 0;
      }
      
      private function markIconUnusable(icon:Sprite, color:uint) : void
      {
         var maskWidth:int = 40;
         var maskHeight:int = 40;
         var _unusableMask:Shape = new Shape();
         _unusableMask.graphics.beginFill(color,0.3);
         _unusableMask.graphics.drawRect(0,0,maskWidth,maskHeight);
         _unusableMask.graphics.endFill();
         _unusableMask.x = _unusableMask.y = 5;
         this._con.addChild(_unusableMask);
         this._unusableMaskArray.push(_unusableMask);
      }
      
      private function clearIconUnusableMask() : void
      {
         for(var i:int = 0; i < this._unusableMaskArray.length; i++)
         {
            if(Boolean(this._unusableMaskArray[i]))
            {
               DisplayUtil.removeForParent(this._unusableMaskArray[i]);
            }
         }
         this._unusableMaskArray = [];
      }
   }
}

