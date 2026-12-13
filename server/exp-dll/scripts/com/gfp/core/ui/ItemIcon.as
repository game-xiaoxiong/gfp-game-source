package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.manager.IconQualityFrameManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.player.SimpleBitmapPlayer;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.manager.DepthManager;
   import org.taomee.utils.BitmapDataUtil;
   import org.taomee.utils.DisplayUtil;
   
   public class ItemIcon extends Sprite
   {
      
      private var _itemID:uint;
      
      private var _leftTime:uint;
      
      private var _strenthenLv:uint;
      
      private var _qualityLevel:uint;
      
      private var _part:uint;
      
      private var _level:uint;
      
      private var _skillID:uint;
      
      private var _skillRate:uint;
      
      private var _role:uint;
      
      protected var _obj:Sprite;
      
      private var _url:String;
      
      protected var _sizeW:uint;
      
      protected var _sizeH:uint;
      
      protected var _bQuality:Boolean;
      
      private var _strengthenFullAnimat:MovieClip;
      
      private var _qualityType:String;
      
      private var _strengthenEffectID:uint;
      
      private var _strengthenEffectPlayer:SimpleBitmapPlayer;
      
      private var _strengthenBitMap:Bitmap;
      
      private var _changeSize:Boolean;
      
      private var _target:Sprite;
      
      public function ItemIcon(param1:Boolean = false, param2:uint = 44, param3:uint = 44, param4:String = "", param5:Boolean = false, param6:Sprite = null)
      {
         super();
         this._sizeW = param2;
         this._sizeH = param3;
         this._bQuality = param1;
         this._qualityType = param4;
         this._changeSize = param5;
         this._target = param6;
         mouseChildren = false;
      }
      
      public function setID(param1:uint, param2:uint = 0, param3:uint = 0, param4:uint = 0, param5:uint = 0, param6:uint = 0, param7:uint = 0, param8:uint = 0, param9:uint = 0) : void
      {
         this.clear();
         this._itemID = param1;
         this._leftTime = param2;
         this._strenthenLv = param3;
         this._qualityLevel = param4;
         this._part = param5;
         this._level = param6;
         this._skillID = param7;
         this._skillRate = param8;
         this._role = param9;
         this._url = this.getURL();
         SwfCache.getSwfInfo(this._url,this.onLoad);
      }
      
      protected function getURL() : String
      {
         if(ItemXMLInfo.getCatID(this.itemID) == ItemXMLInfo.SKILLBOOK_CAT)
         {
            return ClientConfig.getItemTypeIcon(ItemXMLInfo.getSkillRole(this.itemID));
         }
         return ClientConfig.getItemIcon(this.itemID);
      }
      
      protected function onLoad(param1:SwfInfo) : void
      {
         this._obj = param1.content as Sprite;
         if(this._changeSize)
         {
            this._obj.width = this._sizeW;
            this._obj.height = this._sizeH;
         }
         this._obj.x = (this._sizeW - this._obj.width) / 2;
         this._obj.y = (this._sizeH - this._obj.height) / 2;
         this.addObject();
         var _loc2_:Sprite = this._target || this._obj;
         if(this._bQuality)
         {
            IconQualityFrameManager.add(_loc2_,this._itemID,(_loc2_.width - IconQualityFrameManager.FRAME_SIZE) / 2,(_loc2_.height - IconQualityFrameManager.FRAME_SIZE) / 2,this._qualityType);
         }
         if(this._strengthenEffectPlayer)
         {
            DepthManager.bringToTop(this._strengthenEffectPlayer);
         }
      }
      
      protected function addObject() : void
      {
         addChild(this._obj);
      }
      
      public function clear() : void
      {
         if(this._url != "")
         {
            SwfCache.cancel(this._url,this.onLoad);
         }
         if(this._obj)
         {
            if(this._bQuality)
            {
               IconQualityFrameManager.remove(this._obj);
            }
            DisplayUtil.removeForParent(this._obj);
            this._obj = null;
         }
         this._itemID = 0;
         this._strengthenEffectID = 0;
         this._url = "";
         if(this._strengthenFullAnimat != null)
         {
            this._strengthenEffectID = 0;
            this._strengthenFullAnimat.stop();
            DisplayUtil.removeForParent(this._strengthenFullAnimat);
            this._strengthenFullAnimat = null;
         }
         if(this._strengthenEffectPlayer)
         {
            DisplayUtil.removeForParent(this._strengthenEffectPlayer);
            this._strengthenEffectPlayer.stop();
            this._strengthenEffectPlayer.destroy();
            this._strengthenEffectPlayer = null;
         }
      }
      
      public function destroy() : void
      {
         this.clear();
         DisplayUtil.removeForParent(this);
      }
      
      public function get itemID() : uint
      {
         return this._itemID;
      }
      
      public function get leftTime() : uint
      {
         return this._leftTime;
      }
      
      public function get equipInfo() : SingleEquipInfo
      {
         var _loc1_:SingleEquipInfo = null;
         if(ItemXMLInfo.isEquipt(this._itemID))
         {
            _loc1_ = new SingleEquipInfo();
            _loc1_.itemID = this._itemID;
            _loc1_.leftTime = this._leftTime;
            _loc1_.strengthenLV = this._strenthenLv;
            _loc1_.qualityLevel = this._qualityLevel;
            _loc1_.part = this._part;
            _loc1_.level = this._level;
            _loc1_.skillID = this._skillID;
            _loc1_.skillRate = this._skillRate;
            return _loc1_;
         }
         if(ItemXMLInfo.isFashionEquip(this._itemID))
         {
            _loc1_ = new SingleEquipInfo();
            _loc1_.itemID = this._itemID;
            return _loc1_;
         }
         return null;
      }
      
      public function get itemInfo() : SingleItemInfo
      {
         var _loc1_:SingleItemInfo = null;
         if(!ItemXMLInfo.isEquipt(this._itemID))
         {
            _loc1_ = new SingleItemInfo();
            _loc1_.itemID = this._itemID;
            return _loc1_;
         }
         return null;
      }
      
      public function setStrengthenFull(param1:uint) : void
      {
         if(param1 >= 4)
         {
            this.initStrengthenEffectgID(param1);
            this.playBitMapAnimat();
         }
      }
      
      private function playBitMapAnimat() : void
      {
         this.strengthenEffectPlayer.frameList = this.getSrengthenBitMapData();
         DisplayUtil.removeForParent(this.strengthenEffectPlayer);
         this.strengthenEffectPlayer.x = -5;
         this.strengthenEffectPlayer.y = -5;
         addChild(this.strengthenEffectPlayer);
         this.strengthenEffectPlayer.play();
         DepthManager.bringToTop(this.strengthenEffectPlayer);
      }
      
      private function playMCAnimat() : void
      {
         DisplayUtil.removeForParent(this.strengthenFullAnimat);
         this.strengthenFullAnimat.x = -2;
         this.strengthenFullAnimat.y = -3;
         addChild(this.strengthenFullAnimat);
         this.strengthenFullAnimat.play();
      }
      
      private function initStrengthenEffectgID(param1:uint) : void
      {
         if(param1 >= 12)
         {
            this._strengthenEffectID = 12;
            return;
         }
         if(param1 >= 7)
         {
            this._strengthenEffectID = 7;
            return;
         }
         if(param1 >= 4)
         {
            this._strengthenEffectID = 4;
            return;
         }
      }
      
      private function get strengthenFullAnimat() : MovieClip
      {
         if(this._strengthenFullAnimat == null)
         {
            this._strengthenFullAnimat = UIManager.getMovieClip("strengthenFullAnimat_" + this._strengthenEffectID);
         }
         return this._strengthenFullAnimat;
      }
      
      private function getSrengthenBitMapData() : Vector.<BitmapData>
      {
         var _loc1_:int = 0;
         var _loc2_:Array = null;
         this._strengthenBitMap = UIManager.getBitmap("strengthenFullBitMap_" + this._strengthenEffectID);
         if(this._strengthenBitMap)
         {
            _loc1_ = this._strengthenEffectID == 12 ? 54 : 50;
            _loc2_ = BitmapDataUtil.makeList(this._strengthenBitMap.bitmapData,_loc1_,_loc1_,24);
            return Vector.<BitmapData>(_loc2_);
         }
         return new Vector.<BitmapData>();
      }
      
      private function get strengthenEffectPlayer() : SimpleBitmapPlayer
      {
         if(this._strengthenEffectPlayer == null)
         {
            this._strengthenEffectPlayer = new SimpleBitmapPlayer();
         }
         return this._strengthenEffectPlayer;
      }
   }
}

