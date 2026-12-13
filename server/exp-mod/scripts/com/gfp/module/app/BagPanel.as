package com.gfp.module.app
{
   import com.gfp.app.bag.BagEvent;
   import com.gfp.app.fight.CustomEvent;
   import com.gfp.app.im.IMController;
   import com.gfp.app.manager.RepairManager;
   import com.gfp.app.module.BaseExchangeModule;
   import com.gfp.app.toolBar.SystemPanel;
   import com.gfp.app.user.UserEquipmentShow;
   import com.gfp.core.CommandID;
   import com.gfp.core.behavior.ClothBehavior;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.GloryXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.events.GloryEvent;
   import com.gfp.core.events.TaskActionEvent;
   import com.gfp.core.events.TaskEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.honor.HonorXMLInfo;
   import com.gfp.core.info.EquipAdditionInfo;
   import com.gfp.core.info.GuideInfo;
   import com.gfp.core.info.GuideNodeInfo;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.RideInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.fight.SkillInfo;
   import com.gfp.core.info.fight.SkillLevelInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.info.item.SingleItemInfo;
   import com.gfp.core.language.AppLanguageDefine;
   import com.gfp.core.language.ModuleLanguageDefine;
   import com.gfp.core.manager.ActivityExchangeCommander;
   import com.gfp.core.manager.ActivityExchangeTimesManager;
   import com.gfp.core.manager.AlertManager;
   import com.gfp.core.manager.CustomEventMananger;
   import com.gfp.core.manager.GloryManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.KeyManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.manager.PayPasswordManager;
   import com.gfp.core.manager.RelationManager;
   import com.gfp.core.manager.RideManager;
   import com.gfp.core.manager.ServerBuffManager;
   import com.gfp.core.manager.SkillManager;
   import com.gfp.core.manager.SummonManager;
   import com.gfp.core.manager.TasksManager;
   import com.gfp.core.manager.TeamsRelationManager;
   import com.gfp.core.manager.UIManager;
   import com.gfp.core.manager.UserInfoManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.player.PlayerType;
   import com.gfp.core.popup.ModalType;
   import com.gfp.core.ui.FashionBackgroundIcon;
   import com.gfp.core.ui.ItemInfoTip;
   import com.gfp.core.ui.QuickButton;
   import com.gfp.core.ui.TipsManager;
   import com.gfp.core.ui.controller.GuideAdapter;
   import com.gfp.core.ui.tips.ArrowTip;
   import com.gfp.core.utils.EquipPart;
   import com.gfp.core.utils.KeyCodeType;
   import com.gfp.core.utils.PanelType;
   import com.gfp.core.utils.SkillType;
   import com.gfp.core.utils.TextFormatUtil;
   import com.gfp.core.utils.UserAttributeUtil;
   import com.gfp.module.app.bag.BagDataManager;
   import com.gfp.module.app.bag.BagTabType;
   import com.gfp.module.app.bag.ChangeNickName;
   import com.gfp.module.app.bag.baglist.BagList;
   import com.gfp.module.app.bag.baglist.BagListItem;
   import com.gfp.module.app.bag.events.BagTypeEvent;
   import com.gfp.module.app.bag.events.ChangeClothEvent;
   import com.gfp.module.app.bag.preview.BagClothPreview;
   import com.gfp.module.app.bag.preview.FashionClothPreview;
   import com.gfp.module.app.bag.preview.PropertyClothPreview;
   import com.gfp.module.app.bag.preview.TurnBackClothPreview;
   import com.gfp.module.app.bag.typelist.BagShowType;
   import com.gfp.module.app.userInfo.UserLvIcon;
   import com.gfp.module.app.util.PageInfo;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.InteractiveObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.utils.ByteArray;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import org.taomee.manager.ToolTipManager;
   import org.taomee.net.SocketEvent;
   import org.taomee.utils.DisplayUtil;
   
   [SWF(width="500", height="375", backgroundColor="#ffffff", frameRate="24")]
   public class BagPanel extends BaseExchangeModule
   {
      
      public static const PREV_PAGE:String = "prevPage";
      
      public static const NEXT_PAGE:String = "nextPage";
      
      public static const SHOW_CLOTH:String = "showCloth";
      
      public static const SHOW_COLLECTION:String = "showCollection";
      
      public static var suitID:uint = 0;
      
      public static var currTab:uint = BagTabType.CLOTH;
      
      private const TYPE_KIND:uint = 8;
      
      private const TYPE_NAMES:Array = ["装备","时装","道具","材料","个人信息","任务道具","消耗道具","仙兽装备"];
      
      private var _nextBtn:SimpleButton;
      
      private var _prevBtn:SimpleButton;
      
      private var _typeBtns:Vector.<MovieClip>;
      
      private var _infoPanelBtn:SimpleButton;
      
      private var _btnTypeArr:Array;
      
      private var _toggleBtn:SimpleButton;
      
      private var _searchTxt:TextField;
      
      private var _bagList:BagList;
      
      private var _container:DisplayObjectContainer;
      
      private var _fashionPrev:BagClothPreview;
      
      private var _propertyPrev:PropertyClothPreview;
      
      private var _currentPrev:BagClothPreview;
      
      private var _userEquipShow:UserEquipmentShow;
      
      private var _fashionBackGround:FashionBackgroundIcon;
      
      private var _clickItemID:uint;
      
      private var _showMc:Sprite;
      
      private var changeNick:ChangeNickName;
      
      private var _lastOpenTab:uint = 1;
      
      private var _oldClothesUniqueIdStr:String;
      
      private var _equipRepairBtn:SimpleButton;
      
      private var _sellBtn:SimpleButton;
      
      private var _sortType:int = -1;
      
      private var _taskArrow:ArrowTip;
      
      private var _rolePlayerType:uint;
      
      private var _turnBackPoint:Point = new Point(424,369);
      
      private var _norPoint:Point = new Point(360,180);
      
      private var _pos:Point;
      
      private var _tbBtn:SimpleButton;
      
      private var _mBBtn:SimpleButton;
      
      private var _powerTxt:MovieClip;
      
      private var _powerBtn:SimpleButton;
      
      private var _ckBtn:SimpleButton;
      
      private var _infoMc:MovieClip;
      
      private var _honorlevelBar:MovieClip;
      
      private var _titleTxt:TextField;
      
      private var _winTxt:TextField;
      
      private var _comboTxt:TextField;
      
      private var _honorTxt:TextField;
      
      private var _honorTips:MovieClip;
      
      private var _allowGroupBtn:MovieClip;
      
      private var _payPasswordrBtn:MovieClip;
      
      private var TIPS:Object = {};
      
      private var _isFight:Boolean;
      
      private var _topUi:Sprite;
      
      private var _userLvIcon:UserLvIcon;
      
      private var _guide:GuideAdapter;
      
      private var _silverTicket:TextField;
      
      private var _silverCoin:TextField;
      
      public function BagPanel()
      {
         super();
      }
      
      override public function setup() : void
      {
         setMainUI(new UI_BagPanel());
         _type = PanelType.HIDE;
         _modalType = ModalType.BLUR;
         this.TIPS = {
            "chButton":"称号",
            "xstButton":"侠士团",
            "hysButton":"好友",
            "lssButton":"灵兽",
            "fmdButton":"伏魔录",
            "cjButton":"成就"
         };
         this._bagList = new BagList();
         _mainUI.addChild(this._bagList);
         this._bagList.x = 215;
         this._bagList.y = 56;
         DisplayUtil.removeAllChild(_mainUI["conMc"]);
         this._topUi = new Sprite();
         _mainUI.addChild(this._topUi);
         this._typeBtns = new Vector.<MovieClip>();
         for(var i:int = 0; i < this.TYPE_KIND; i++)
         {
            this._typeBtns.push(_mainUI["typeBtn_" + i]);
            ToolTipManager.add(this._typeBtns[i],this.TYPE_NAMES[i]);
         }
         this._infoPanelBtn = _mainUI["infoPanelBtn"];
         this._equipRepairBtn = _mainUI["bagBg"]["repairBtn"];
         this._sellBtn = _mainUI["bagBg"]["sellBtn"];
         ToolTipManager.add(this._equipRepairBtn,"快速修理装备");
         this._prevBtn = _mainUI["bagBg"]["prev_btn"];
         this._nextBtn = _mainUI["bagBg"]["next_btn"];
         this._toggleBtn = _mainUI["shortcut_btn"];
         this._ckBtn = _mainUI["bagBg"]["ckBtn"];
         this._searchTxt = DisplayObjectContainer(_mainUI["bagBg"]["searchMc"]).getChildByName("search_txt") as TextField;
         this._searchTxt.maxChars = 12;
         ToolTipManager.add(_mainUI["bagBg"]["searchMc"],"在输入框中输入文本可搜索背包中道具");
         this._propertyPrev = new PropertyClothPreview(_mainUI["magicWeaponMC"]);
         this._rolePlayerType = MainManager.actorInfo.equipPlayerType;
         if(this._rolePlayerType == PlayerType.TWO_EQUIP_TYPE)
         {
            this._fashionPrev = new TurnBackClothPreview();
         }
         else
         {
            this._fashionPrev = new FashionClothPreview();
         }
         this._powerTxt = _mainUI["powerTxt"];
         this._powerBtn = _mainUI["powerBtn"];
         this._tbBtn = _mainUI["tbBtn"];
         this._mBBtn = _mainUI["mbBtn"];
         this._tbBtn.visible = MainManager.actorInfo.lv >= 80;
         this._silverTicket = _mainUI["silverTicket"];
         this._silverCoin = _mainUI["silverCoin"];
         this._infoMc = new UI_BagInfo();
         this._infoMc["miId_txt"].text = "(" + MainManager.actorInfo.userID + ")";
         this.changeNick = new ChangeNickName();
         this.changeNick.init(this._infoMc);
         this._honorlevelBar = this._infoMc["levelBar"];
         this._titleTxt = this._infoMc["titleTxt"];
         this._winTxt = this._infoMc["winTxt"];
         this._comboTxt = this._infoMc["comboTxt"];
         this._honorTxt = this._infoMc["honorTxt"];
         this._honorTips = this._infoMc["honorTips"];
         this._honorTips.buttonMode = true;
         this._allowGroupBtn = this._infoMc["allowGroupBtn"];
         this._payPasswordrBtn = this._infoMc["payPasswordrBtn"];
         this._bagList.setLockMc(_mainUI["bagBg"]);
         _mainUI["tfCash"].text = MainManager.actorInfo.coins.toString();
         this._container = _mainUI["container"];
         this.initUserShow();
         mTbText = _mainUI["tfMbTxt"];
         UIManager.setButtonAsBitmap(_mainUI);
         this.updateAllowGroupBtn();
         this.initPayPasswordBtn();
      }
      
      private function initQuickBar(... param) : void
      {
         DisplayUtil.removeAllChild(_mainUI["bagBg"]["bar"]);
         KeyManager.itemQuickKeys.forEach(function(item:uint, index:int, vector:Vector.<uint>):void
         {
            var info:KeyInfo = KeyManager.getSingleInfoForFuncID(item);
            var btn:QuickButton = new QuickButton(info);
            btn.scaleX = 0.85;
            btn.scaleY = 0.85;
            btn.buttonMode = true;
            btn.setBackground(UIManager.getSprite("ToolBar_QuickBackgrund"),true);
            btn.textName.alpha = 0;
            btn.init(info.dataID,info.type,info.lv);
            if(info.type == KeyCodeType.ITEM)
            {
               btn.count = ItemManager.getItemCount(info.dataID);
            }
            btn.x = index * (btn.width + 13);
            _mainUI["bagBg"]["bar"].addChild(btn);
            if(info.type == KeyCodeType.ITEM)
            {
               btn.addEventListener(MouseEvent.ROLL_OVER,onItemOver,false,0,true);
               btn.addEventListener(MouseEvent.ROLL_OUT,onItemOut,false,0,true);
            }
         });
      }
      
      private function onItemOver(e:MouseEvent) : void
      {
         var btn:QuickButton = e.currentTarget as QuickButton;
         var info:SingleItemInfo = new SingleItemInfo();
         info.itemID = btn.dataID;
         info.itemNum = btn.itemNum;
         if(Boolean(info.itemID))
         {
            ItemInfoTip.showItem(info);
         }
      }
      
      private function onItemOut(e:MouseEvent) : void
      {
         ItemInfoTip.hide();
      }
      
      private function updatePower(value:int) : void
      {
         var num:MovieClip = null;
         DisplayUtil.removeAllChild(this._powerTxt);
         var str:String = value.toString();
         var x:Number = 0;
         for(var i:int = 0; i < str.length; i++)
         {
            num = new UI_Head_Fight_Num();
            num.gotoAndStop(int(str.charAt(i)) + 1);
            num.cacheAsBitmap = true;
            num.scaleX = num.scaleY = 0.9;
            num.x = x;
            x += num.width + 3;
            this._powerTxt.addChild(num);
         }
         this._powerTxt.x = 366 + (145 - this._powerTxt.width) * 0.5;
      }
      
      override public function init(data:Object = null) : void
      {
         super.init(data);
         this._sortType = int(data);
      }
      
      override public function show() : void
      {
         var info:SingleEquipInfo = null;
         getUserGfCoins();
         _mainUI["tfCash"].text = MainManager.actorInfo.coins.toString();
         this._silverCoin.text = MainManager.actorInfo.silverCoin.toString();
         this._silverTicket.text = "" + ItemManager.getItemCount(1500586);
         if(this._rolePlayerType != MainManager.actorInfo.equipPlayerType)
         {
            this._rolePlayerType = MainManager.actorInfo.equipPlayerType;
            DisplayUtil.removeForParent(this._fashionPrev);
            this._fashionPrev.destroy();
            if(this._rolePlayerType == PlayerType.TWO_EQUIP_TYPE)
            {
               this._fashionPrev = new TurnBackClothPreview();
            }
            else
            {
               this._fashionPrev = new FashionClothPreview();
            }
         }
         this.initEquipRepairBtn();
         BagDataManager.requestBagCloths();
         this.showColth(true);
         this.pageChangeHandler(null);
         if(Boolean(TasksManager.isProcess(3,0)) || Boolean(TasksManager.isProcess(301,0)))
         {
            this.sortTabBtn(2);
            this.checkTaskArrow();
         }
         else if(this._sortType != -1)
         {
            this.sortTabBtn(this._sortType,true);
            this._sortType = -1;
         }
         else
         {
            this.sortTabBtn(0);
         }
         this.updateClothPreview();
         this.recordClothesUniqueId();
         if(!MapManager.isFightMap)
         {
            this.checkEquiptDuration();
         }
         var fashionCloths:Array = BagDataManager.wearFashionData;
         for each(info in fashionCloths)
         {
            if(info.part == EquipPart.FASHION_BACKGROUND)
            {
               this._fashionBackGround.setID(info.itemID);
            }
            else
            {
               this._userEquipShow.addEquipment(info.itemID);
            }
         }
         showFor(LayerManager.topLevel);
         this.updataTempInfo(MainManager.actorInfo,BagDataManager.wearDataVec);
         this.onSkillUpdate();
         this.updatePower(MainManager.actorInfo.fightPower);
         this.initQuickBar();
         if(MainManager.actorInfo.isVip)
         {
            _mainUI["vipIcon"].visible = true;
            _mainUI["vipIcon"].gotoAndStop(MainManager.actorInfo.vipLevel);
         }
         else
         {
            _mainUI["vipIcon"].visible = false;
            _mainUI["vipIcon"].gotoAndStop(1);
         }
         if(this._userLvIcon == null)
         {
            this._userLvIcon = new UserLvIcon();
            _mainUI.addChild(this._userLvIcon);
            this._userLvIcon.x = 486;
            this._userLvIcon.y = 180;
         }
         this._userLvIcon.initIcon(MainManager.actorInfo);
         if(MapManager.currentMap.info.mapType == MapType.PVE || MapManager.currentMap.info.mapType == MapType.PVP)
         {
            this._isFight = true;
         }
         else
         {
            this._isFight = false;
         }
         if(TasksManager.isProcess(1648,1))
         {
            TasksManager.dispatchActionEvent(TaskActionEvent.TASK_SIMPLEACTION,"Task1648_1");
         }
         if(TasksManager.isProcess(520,1))
         {
            TasksManager.dispatchActionEvent(TaskActionEvent.TASK_SIMPLEACTION,"Task520_1");
         }
         this.checkFourYearAward();
         this.checkGuide();
      }
      
      private function checkFourYearAward() : void
      {
         if(ActivityExchangeTimesManager.getTimes(6132) == 0)
         {
            ActivityExchangeCommander.exchange(6132);
         }
      }
      
      private function checkGuide() : void
      {
         if(Boolean(TasksManager.isProcess(1648,1)) || Boolean(TasksManager.isProcess(1648,2)))
         {
            this.clearGuide();
            this._guide = new GuideAdapter(11,this.guideCallBack);
            this._guide.show();
         }
         if(Boolean(TasksManager.isProcess(520,1)) || Boolean(TasksManager.isProcess(520,2)))
         {
            this.clearGuide();
            this._guide = new GuideAdapter(11,this.guideCallBack);
            this._guide.show();
         }
      }
      
      private function guideCallBack(info:GuideNodeInfo, child:GuideInfo) : void
      {
         if(info.id == 11 && child.id == 11)
         {
            if(TasksManager.isProcess(1648,2))
            {
               TasksManager.dispatchActionEvent(TaskActionEvent.TASK_SIMPLEACTION,"Task1648_2");
            }
            if(TasksManager.isProcess(520,2))
            {
               TasksManager.dispatchActionEvent(TaskActionEvent.TASK_SIMPLEACTION,"Task520_2");
            }
         }
      }
      
      private function clearGuide() : void
      {
         if(Boolean(this._guide))
         {
            this._guide.destory();
            this._guide = null;
         }
      }
      
      override protected function layout() : void
      {
         _mainUI.x = LayerManager.stageWidth - 1200 >> 1;
         _mainUI.y = LayerManager.stageHeight - 660 >> 1;
      }
      
      private function initUserShow() : void
      {
         this._fashionBackGround = new FashionBackgroundIcon();
         _mainUI["mcContainer"].addChild(this._fashionBackGround);
         this._fashionBackGround.x = 319;
         this._fashionBackGround.y = 152;
         this._userEquipShow = new UserEquipmentShow();
         this._userEquipShow.setRole(MainManager.actorInfo);
         this._userEquipShow.mouseChildren = false;
         this._userEquipShow.mouseEnabled = false;
         _mainUI["mcContainer"].addChild(this._userEquipShow);
         if(MainManager.actorInfo.equipPlayerType == PlayerType.TWO_EQUIP_TYPE)
         {
            this._userEquipShow.scaleX = this._userEquipShow.scaleY = 1.2;
            this._pos = this._turnBackPoint;
         }
         else
         {
            this._pos = this._norPoint;
         }
         this._userEquipShow.x = this._pos.x;
         this._userEquipShow.y = this._pos.y;
      }
      
      private function openLastOpenedTab(refresh:Boolean = false) : void
      {
         switch(this._lastOpenTab)
         {
            case BagTabType.DEFAULT:
               this.sortTabBtn(0,refresh);
               break;
            case BagTabType.FASHION:
               this.sortTabBtn(1,refresh);
               break;
            case BagTabType.COLLECTION:
               this.sortTabBtn(2);
               break;
            case BagTabType.MATERIALS:
               this.sortTabBtn(3);
               break;
            default:
               this.sortTabBtn(0,refresh);
         }
      }
      
      private function checkEquiptDuration() : void
      {
         var equip:SingleEquipInfo = null;
         var fullDuration:int = 0;
         var currentDuration:int = 0;
         var percent:Number = NaN;
         var arr:Array = new Array();
         var len:int = int(MainManager.actorInfo.clothes.length);
         for(var i:int = 0; i < len; i++)
         {
            equip = MainManager.actorInfo.clothes[i];
            fullDuration = int(ItemXMLInfo.getDuration(equip.itemID));
            currentDuration = int(RepairManager.generateEquipDuration(equip.duration,fullDuration));
            percent = currentDuration / fullDuration;
            if(percent < 0.5)
            {
               AlertManager.showSimpleAlert("小侠士，你的装备耐久度低于50%，会影响打小怪兽的战斗力，打开背包就可以快速修理你的装备了。",this.onEquipRepair);
               return;
            }
         }
      }
      
      private function sortTabBtn(pageID:uint, refresh:Boolean = false) : void
      {
         this._searchTxt.text = "";
         for(var i:int = 0; i < this.TYPE_KIND; i++)
         {
            this._typeBtns[i].gotoAndStop(1);
            this._typeBtns[i].enabled = true;
         }
         this._typeBtns[pageID].gotoAndStop(2);
         this._typeBtns[pageID].enabled = false;
         switch(pageID)
         {
            case 0:
               this.showColth(refresh);
               break;
            case 1:
               this.showFashion(refresh);
               break;
            case 2:
               this.showOther();
               break;
            case 5:
               this.showTask();
               break;
            case 6:
               this.showItems();
               break;
            case 7:
               this.showSummonEquip();
               break;
            case 3:
               this.showMaterials();
               break;
            case 4:
               this.updateInfo(MainManager.actorInfo);
         }
         if(pageID == 4)
         {
            this.showInfoPanel();
         }
         else
         {
            this.showBagInfo();
         }
      }
      
      private function showBagInfo() : void
      {
         if(Boolean(this._infoMc.parent))
         {
            this._infoMc.parent.removeChild(this._infoMc);
         }
         _mainUI.addChild(this._bagList);
         _mainUI["bagBg"].visible = true;
         _mainUI.addChild(this._topUi);
      }
      
      private function onSkillUpdate() : void
      {
         var exHp:uint = 0;
         var exMp:uint = 0;
         var exAtk:uint = 0;
         var exCrit:uint = 0;
         var exDef:uint = 0;
         var exDodge:uint = 0;
         var exHit:uint = 0;
         var skillInfo:SkillInfo = null;
         if(RideManager.callRideID == 0)
         {
            return;
         }
         var rideInfo:RideInfo = RideManager.getRide(RideManager.callRideID);
         if(rideInfo.beSkillID == 0)
         {
            return;
         }
         var skillBeArr:Array = SkillManager.getSkillsByType(SkillType.SKILL_TYPE_BE);
         if(Boolean(skillBeArr))
         {
            for each(skillInfo in skillBeArr)
            {
               if(rideInfo.beSkillID == skillInfo.id)
               {
                  return;
               }
            }
         }
         var levelInfo:SkillLevelInfo = SkillXMLInfo.getLevelInfo(rideInfo.beSkillID,1);
         if(Boolean(levelInfo))
         {
            exHp += levelInfo.exHp;
            exMp += levelInfo.exMp;
            exAtk += levelInfo.exAtk;
            exCrit += levelInfo.exCrit;
            exDef += levelInfo.exDef;
            exDodge += levelInfo.exDodge;
            exHit += levelInfo.exHit;
         }
         var hp:uint = MainManager.actorInfo.hp + exHp;
         var mp:uint = MainManager.actorInfo.mp + exMp;
         _mainUI["hpTxt"].text = hp.toString();
         _mainUI["mpTxt"].text = mp.toString();
         _mainUI["atkTxt"].text = UserAttributeUtil.getAtk(MainManager.actorInfo) + exAtk;
         _mainUI["defTxt"].text = UserAttributeUtil.getDef(MainManager.actorInfo) + exDef;
         _mainUI["hitTxt"].text = UserAttributeUtil.getHit(MainManager.actorInfo) + exHit;
         _mainUI["dodTxt"].text = UserAttributeUtil.getDodge(MainManager.actorInfo) + exDodge;
         _mainUI["superAtkTxt"].text = UserAttributeUtil.getSuperAtk(MainManager.actorInfo) + exCrit;
      }
      
      private function showInfoPanel() : void
      {
         if(Boolean(this._bagList.parent))
         {
            _mainUI.removeChild(this._bagList);
         }
         _mainUI["bagBg"].visible = false;
         this._infoMc.x = 398;
         this._infoMc.y = 38;
         _mainUI["conMc"].addChild(this._infoMc);
      }
      
      private function updateInfo(userInfo:UserInfo) : void
      {
         var titleTxt:String;
         var currentLevelHonor:int;
         var nextLevelHonor:int;
         var currentLevelGainedHonor:int;
         var nextLevelRequiredHonor:int;
         var tipStr:String;
         var title:String = null;
         var level:String = null;
         if(userInfo.titleID == 0)
         {
            userInfo.updateTitleByLv(userInfo.lv);
            this._infoMc["ch_txt"].text = userInfo.title == "" ? AppLanguageDefine.GLORY_LANGUAGE[2] : userInfo.title;
         }
         else
         {
            this._infoMc["ch_txt"].text = GloryXMLInfo.getTitleName(userInfo.titleID);
         }
         if(TeamsRelationManager.instance.getSelfTeamMemberNum() == 0)
         {
            this._infoMc["xst_txt"].text = "无";
         }
         else
         {
            this._infoMc["xst_txt"].text = TeamsRelationManager.instance.fightTeamsMemberInfo.teamID.toString();
         }
         this._infoMc["hys_txt"].text = RelationManager.getFriendInfos(false).length.toString();
         this._infoMc["lss_txt"].text = SummonManager.getActorSummonInfo().summonList.length.toString();
         this._infoMc["fmd_txt"].text = userInfo.huntAward.toString();
         GloryManager.getNewChengJiuPoint();
         GloryManager.addEventListener(GloryEvent.HONOR_ZONG_GOT,function():void
         {
            _infoMc["cj_txt"].text = GloryManager.newChengJiuPoint.toString();
         });
         this._honorlevelBar.scaleX = HonorXMLInfo.getNextLevelProcess(userInfo.honor,userInfo.lv);
         titleTxt = userInfo.title;
         if(titleTxt == "")
         {
            titleTxt = "当前没有称号";
         }
         this._titleTxt.text = titleTxt;
         this._winTxt.text = userInfo.winNum.toString();
         this._comboTxt.text = userInfo.maxCombo.toString();
         currentLevelHonor = int(HonorXMLInfo.getCurrentHonorValue(userInfo.honor,userInfo.lv));
         nextLevelHonor = int(HonorXMLInfo.getNextHonorValue(userInfo.honor,userInfo.lv));
         currentLevelGainedHonor = userInfo.honor - currentLevelHonor;
         nextLevelRequiredHonor = nextLevelHonor - currentLevelHonor;
         tipStr = "";
         if(currentLevelGainedHonor >= nextLevelRequiredHonor)
         {
            title = HonorXMLInfo.getNextStageTitle(userInfo.honor,userInfo.lv);
            level = HonorXMLInfo.getNextStageRequiredLevel(userInfo.honor,userInfo.lv).toString();
            tipStr = "下一决斗等级: " + title + " 需要人物等级:" + TextFormatUtil.getRedText(level.toString());
         }
         else
         {
            tipStr = currentLevelGainedHonor + "/" + nextLevelRequiredHonor;
         }
         this._honorTxt.text = tipStr;
         TextFormatUtil.textFormatTips(this._honorTxt);
         this.changeNick.update();
      }
      
      private function removeUserShowEquip(info:SingleEquipInfo) : void
      {
         if(info.part == EquipPart.FASHION_BACKGROUND)
         {
            this._fashionBackGround.clear();
         }
         else
         {
            this._userEquipShow.removeEquipment(info.itemID);
         }
      }
      
      private function initEquipRepairBtn() : void
      {
         if(MapManager.currentMap.info.mapType == MapType.STAND)
         {
            this._equipRepairBtn.visible = true;
         }
         else
         {
            this._equipRepairBtn.visible = false;
         }
      }
      
      private function updateClothPreview() : void
      {
         if(MapManager.mapInfo.mapType != MapType.STAND && MapManager.currentMap.info.mapType != MapType.TRADE)
         {
            this._propertyPrev.mouseEnabled = false;
            this._propertyPrev.mouseChildren = false;
            this._fashionPrev.mouseEnabled = false;
            this._fashionPrev.mouseChildren = false;
         }
         else
         {
            this._propertyPrev.mouseEnabled = true;
            this._propertyPrev.mouseChildren = true;
            this._fashionPrev.mouseEnabled = true;
            this._fashionPrev.mouseChildren = true;
         }
         this._propertyPrev.initCloth();
         this._fashionPrev.initCloth();
      }
      
      private function recordClothesUniqueId() : void
      {
         var clothArr:Vector.<SingleEquipInfo> = MainManager.actorInfo.clothes.concat(MainManager.actorInfo.fashionClothes);
         var arr:Array = new Array();
         var len:int = int(clothArr.length);
         for(var i:int = 0; i < len; i++)
         {
            arr.push(clothArr[i].leftTime);
         }
         this._oldClothesUniqueIdStr = arr.sort().join(",");
      }
      
      override public function hide() : void
      {
         super.hide();
         ToolTipManager.remove(this._infoPanelBtn);
         currTab = BagTabType.CLOTH;
         DisplayUtil.removeForParent(_mainUI,false);
         this._bagList.hide();
         this._searchTxt.text = "";
      }
      
      private function clearUserShow() : void
      {
         DisplayUtil.removeForParent(this._userEquipShow);
         this._userEquipShow.destroy();
         this._userEquipShow = null;
         this._fashionBackGround.destroy();
         this._fashionBackGround = null;
      }
      
      override public function destroy() : void
      {
         UserManager.removeEventListener(UserEvent.TURN_BACK,this.onTurnBackSuccess);
         UserManager.removeEventListener(UserEvent.SECOND_TURN_BACK,this.onTurnBackSuccess);
         this.changeNick.destory();
         this.changeNick = null;
         super.destroy();
         this._typeBtns = null;
         DisplayUtil.removeForParent(this._currentPrev);
         this.clearUserShow();
         this._fashionPrev.destroy();
         this._fashionPrev = null;
         this._propertyPrev.destroy();
         this._propertyPrev = null;
         if(Boolean(this._userLvIcon))
         {
            this._userLvIcon.destroy();
            this._userLvIcon = null;
         }
         this.clearGuide();
      }
      
      private function checkEquipChange() : Boolean
      {
         var info:SingleEquipInfo = null;
         var newStr:String = null;
         var arrNew:Array = [];
         for each(info in BagDataManager.wearAllEquip)
         {
            arrNew.push(info.leftTime);
         }
         newStr = arrNew.sort().join(",");
         return this._oldClothesUniqueIdStr != newStr;
      }
      
      public function updataTempInfo(userInfo:UserInfo, equips:Vector.<SingleEquipInfo> = null) : void
      {
         var equiptInfo:EquipAdditionInfo = new EquipAdditionInfo();
         equiptInfo.updateInfo(equips);
         _mainUI["hpTxt"].text = String(userInfo.hp);
         _mainUI["mpTxt"].text = String(userInfo.mp);
         _mainUI["atkTxt"].text = UserAttributeUtil.getAtk(userInfo);
         _mainUI["defTxt"].text = UserAttributeUtil.getDef(userInfo);
         _mainUI["hitTxt"].text = UserAttributeUtil.getHit(userInfo);
         _mainUI["dodTxt"].text = UserAttributeUtil.getDodge(userInfo);
         _mainUI["superAtkTxt"].text = UserAttributeUtil.getSuperAtk(userInfo);
      }
      
      private function onShopPanel(event:MouseEvent) : void
      {
         ModuleManager.turnAppModule("Mall","正在加载。。。",{"firstPage":2});
      }
      
      private function onSellItem(event:MouseEvent) : void
      {
         if(this._isFight)
         {
            this.showFightAlert();
            return;
         }
         if(MapManager.mapInfo.mapType == MapType.STAND)
         {
            ModuleManager.turnAppModule("ItemSalePanel");
         }
      }
      
      override protected function addEvent() : void
      {
         var child:DisplayObject = null;
         super.addEvent();
         this._prevBtn.addEventListener(MouseEvent.CLICK,this.prevHandler);
         this._nextBtn.addEventListener(MouseEvent.CLICK,this.nextHandler);
         this._ckBtn.addEventListener(MouseEvent.CLICK,this.onCkClick);
         for(var i:int = 0; i < this.TYPE_KIND; i++)
         {
            this._typeBtns[i].addEventListener(MouseEvent.CLICK,this.groupBtnClickHandler);
         }
         this._searchTxt.addEventListener(Event.CHANGE,this.searchHandler);
         this._bagList.addEventListener(ChangeClothEvent.PUT_ON,this.clothPutOnHandler);
         this._bagList.addEventListener(BagEvent.PAGE_CHANGE,this.pageChangeHandler);
         this._propertyPrev.addEventListener(ChangeClothEvent.TAKE_OFF,this.clothTakeOffHandler);
         this._fashionPrev.addEventListener(ChangeClothEvent.TAKE_OFF,this.clothTakeOffHandler);
         this._equipRepairBtn.addEventListener(MouseEvent.CLICK,this.onEquipRepair);
         this._sellBtn.addEventListener(MouseEvent.CLICK,this.onSellItem);
         ItemManager.addListener(ItemManager.EVENT_ITEMREFLASH,this.itemReflash);
         ItemManager.addListener(ItemManager.EVENT_EQUIPREFLASH,this.equipReflash);
         TipsManager.addTip(this._infoPanelBtn,new BaseInfoMc(_mainUI["baseMc"]));
         this._bagList.addEventListener(BagList.CHANGE_DROP_LIST,this.changeDropListHandler);
         this._bagList.addEventListener(BagTypeEvent.BAG_DATA_UPDATE,this.onBagDataUpdate);
         TasksManager.addListener(TaskEvent.PRO_COMPLETE,this.onTaskProComplete);
         UserManager.addEventListener(UserEvent.TURN_BACK,this.onTurnBackSuccess);
         UserManager.addEventListener(UserEvent.SECOND_TURN_BACK,this.onTurnBackSuccess);
         UserManager.addEventListener(UserEvent.TITLE_PRE_CHANGE,this.onTitleChange);
         this._tbBtn.addEventListener(MouseEvent.CLICK,this.onTbCLick);
         this._mBBtn.addEventListener(MouseEvent.CLICK,this.onMbClick);
         this._powerBtn.addEventListener(MouseEvent.CLICK,this.onPowerBtnClick);
         KeyManager.addEventListener(KeyManager.QUICK_KEY_CHANGE,this.initQuickBar);
         var num:int = this._infoMc.numChildren;
         for(i = 0; i < num; i++)
         {
            child = this._infoMc.getChildAt(i);
            if(child is SimpleButton && child.name.indexOf("Button") != -1)
            {
               child.addEventListener(MouseEvent.CLICK,this.onMouseClick);
               ToolTipManager.add(child as InteractiveObject,this.TIPS[child.name]);
            }
         }
         ToolTipManager.add(this._honorTips,"武斗点");
         this._honorTips.addEventListener(MouseEvent.CLICK,this.onHonorTipClick);
         this._allowGroupBtn.addEventListener(MouseEvent.CLICK,this.onAllowGroupBtnClick);
         this._payPasswordrBtn.addEventListener(MouseEvent.CLICK,this.onPayPasswordBtnClick);
         SocketConnection.addCmdListener(CommandID.BAT_SWAP,this.onBatSwapCompleted);
         CustomEventMananger.addEventLisnter(CustomEvent.REPAIR_COMPLETE,this.onRepairCompelte);
         UserInfoManager.ed.addEventListener(UserEvent.GFD_CHANGE,this.onGfdChange);
         ToolTipManager.add(_mainUI["bagBg"]["setMc"],"在恢复道具一栏点击道具进行快捷设置");
         ToolTipManager.add(_mainUI["hpTxt"],"当前生命值");
         ToolTipManager.add(_mainUI["mpTxt"],"当前精力值");
         ToolTipManager.add(_mainUI["atkTxt"],"当前攻击力");
         ToolTipManager.add(_mainUI["defTxt"],"当前防御力");
         ToolTipManager.add(_mainUI["hitTxt"],"当前命中");
         ToolTipManager.add(_mainUI["dodTxt"],"当前闪避");
         ToolTipManager.add(_mainUI["superAtkTxt"],"当前致命");
         UserManager.addEventListener(UserEvent.DELETE_ITEM,this.onItemDelete);
         ItemManager.addListener(ItemManager.EVENT_ITEMREFLASH,this.onItemNumChange);
      }
      
      private function onRepairCompelte(e:CustomEvent) : void
      {
         _mainUI["tfCash"].text = MainManager.actorInfo.coins.toString();
      }
      
      private function onGfdChange(e:Event) : void
      {
         _mainUI["tfCash"].text = MainManager.actorInfo.coins.toString();
      }
      
      protected function onHonorTipClick(event:MouseEvent) : void
      {
         ModuleManager.turnModule(ClientConfig.getAppModule("PromotionNoticePanel"),AppLanguageDefine.LOAD_MATTER_COLLECTION[7]);
      }
      
      protected function onMouseClick(event:Event) : void
      {
         if(this._isFight)
         {
            this.showFightAlert();
            return;
         }
         var name:String = event.currentTarget.name;
         switch(name)
         {
            case "chButton":
               ModuleManager.turnAppModule("TitlePanel");
               break;
            case "xstButton":
               if(MainManager.actorInfo.fightTeamId <= 0)
               {
                  ModuleManager.turnAppModule("FightTeamListPanel","");
               }
               else
               {
                  ModuleManager.turnAppModule("FightTeamsMemberListPanel","正在加载....",MainManager.actorInfo.fightTeamId);
               }
               break;
            case "hysButton":
               IMController.show();
               break;
            case "lssButton":
               ModuleManager.turnAppModule("NewSummonInfoPanel");
               break;
            case "fmdButton":
               ModuleManager.turnModule(ClientConfig.getAppModule("BossRoadMapPanel"),"正在加载",3);
               break;
            case "cjButton":
               ModuleManager.turnAppModule("NewChengJiuPanel");
         }
      }
      
      protected function onCkClick(event:MouseEvent) : void
      {
         if(this._isFight)
         {
            this.showFightAlert();
            return;
         }
         ModuleManager.turnAppModule("StorehousePanel","",new Object());
      }
      
      protected function onMbClick(event:MouseEvent) : void
      {
         if(this._isFight)
         {
            this.showFightAlert();
            return;
         }
         ModuleManager.turnAppModule("MallChangePanel");
      }
      
      private function showFightAlert() : void
      {
         AlertManager.showSimpleAlarm("战斗场景中不能进行该操作！");
      }
      
      protected function onTbCLick(event:MouseEvent) : void
      {
         this.hide();
         ModuleManager.turnAppModule("GoForSilverCoinPanel");
      }
      
      private function onTurnBackSuccess(event:UserEvent) : void
      {
         this.clearUserShow();
         this.initUserShow();
         this._userLvIcon.initIcon(MainManager.actorInfo);
      }
      
      private function onTitleChange(e:UserEvent) : void
      {
         this.updataTempInfo(MainManager.actorInfo,BagDataManager.wearDataVec);
         if(MainManager.actorInfo.titleID == 0)
         {
            MainManager.actorInfo.updateTitleByLv(MainManager.actorInfo.lv);
            this._infoMc["ch_txt"].text = MainManager.actorInfo.title == "" ? AppLanguageDefine.GLORY_LANGUAGE[2] : MainManager.actorInfo.title;
         }
         else
         {
            this._infoMc["ch_txt"].text = GloryXMLInfo.getTitleName(MainManager.actorInfo.titleID);
         }
      }
      
      private function checkTaskArrow() : void
      {
         var global:Point = null;
         var local:Point = null;
         var firstItem:BagListItem = this._bagList.getItemByIndex(0);
         if(Boolean((TasksManager.isProcess(3,0) || TasksManager.isProcess(301,0)) && firstItem) && Boolean(firstItem.info is SingleItemInfo) && ItemXMLInfo.getName((firstItem.info as SingleItemInfo).itemID).indexOf("谜之琥珀") != -1)
         {
            if(this._taskArrow == null)
            {
               this._taskArrow = new ArrowTip();
               global = firstItem.localToGlobal(new Point(0,0));
               local = _mainUI.globalToLocal(global);
               this._taskArrow.show(270,local.x + 25,local.y + 40,this._topUi);
            }
         }
         else if(Boolean(this._taskArrow))
         {
            this._taskArrow.destory();
            this._taskArrow = null;
         }
      }
      
      override protected function removeEvent() : void
      {
         var child:DisplayObject = null;
         super.removeEvent();
         this._prevBtn.removeEventListener(MouseEvent.CLICK,this.prevHandler);
         this._nextBtn.removeEventListener(MouseEvent.CLICK,this.nextHandler);
         this._ckBtn.removeEventListener(MouseEvent.CLICK,this.onCkClick);
         for(var i:int = 0; i < this.TYPE_KIND; i++)
         {
            this._typeBtns[i].removeEventListener(MouseEvent.CLICK,this.groupBtnClickHandler);
         }
         this._searchTxt.removeEventListener(Event.CHANGE,this.searchHandler);
         this._bagList.removeEventListener(ChangeClothEvent.PUT_ON,this.clothPutOnHandler);
         this._bagList.removeEventListener(BagEvent.PAGE_CHANGE,this.pageChangeHandler);
         this._propertyPrev.removeEventListener(ChangeClothEvent.TAKE_OFF,this.clothTakeOffHandler);
         this._fashionPrev.removeEventListener(ChangeClothEvent.TAKE_OFF,this.clothTakeOffHandler);
         TipsManager.removeTip(this._infoPanelBtn);
         this._bagList.removeEventListener(BagList.CHANGE_DROP_LIST,this.changeDropListHandler);
         this._sellBtn.removeEventListener(MouseEvent.CLICK,this.onSellItem);
         this._bagList.removeEventListener(BagTypeEvent.BAG_DATA_UPDATE,this.onBagDataUpdate);
         TasksManager.removeListener(TaskEvent.PRO_COMPLETE,this.onTaskProComplete);
         this._tbBtn.removeEventListener(MouseEvent.CLICK,this.onTbCLick);
         this._mBBtn.removeEventListener(MouseEvent.CLICK,this.onMbClick);
         this._powerBtn.removeEventListener(MouseEvent.CLICK,this.onPowerBtnClick);
         KeyManager.removeEventListener(KeyManager.QUICK_KEY_CHANGE,this.initQuickBar);
         UserManager.removeEventListener(UserEvent.TITLE_PRE_CHANGE,this.onTitleChange);
         SocketConnection.removeCmdListener(CommandID.BAT_SWAP,this.onBatSwapCompleted);
         UserInfoManager.ed.removeEventListener(UserEvent.GFD_CHANGE,this.onGfdChange);
         var num:int = this._infoMc.numChildren;
         for(i = 0; i < num; i++)
         {
            child = this._infoMc.getChildAt(i);
            if(child is SimpleButton && child.name.indexOf("Button") != -1)
            {
               child.removeEventListener(MouseEvent.CLICK,this.onMouseClick);
               ToolTipManager.remove(child as InteractiveObject);
            }
         }
         ToolTipManager.remove(this._honorTips);
         this._honorTips.removeEventListener(MouseEvent.CLICK,this.onHonorTipClick);
         this._allowGroupBtn.removeEventListener(MouseEvent.CLICK,this.onAllowGroupBtnClick);
         ToolTipManager.remove(this._allowGroupBtn);
         this._payPasswordrBtn.removeEventListener(MouseEvent.CLICK,this.onPayPasswordBtnClick);
         CustomEventMananger.removeEventLisnter(CustomEvent.REPAIR_COMPLETE,this.onRepairCompelte);
         ToolTipManager.remove(_mainUI["bagBg"]["setMc"]);
         ToolTipManager.remove(_mainUI["hpTxt"]);
         ToolTipManager.remove(_mainUI["mpTxt"]);
         ToolTipManager.remove(_mainUI["atkTxt"]);
         ToolTipManager.remove(_mainUI["defTxt"]);
         ToolTipManager.remove(_mainUI["hitTxt"]);
         ToolTipManager.remove(_mainUI["dodTxt"]);
         ToolTipManager.remove(_mainUI["superAtkTxt"]);
         UserManager.removeEventListener(UserEvent.DELETE_ITEM,this.onItemDelete);
         ItemManager.removeListener(ItemManager.EVENT_ITEMREFLASH,this.onItemNumChange);
      }
      
      private function onItemNumChange(e:Event) : void
      {
         this._silverTicket.text = "" + ItemManager.getItemCount(1500586);
      }
      
      private function onItemDelete(e:UserEvent) : void
      {
         this._silverTicket.text = "" + ItemManager.getItemCount(1500586);
      }
      
      private function onBatSwapCompleted(e:SocketEvent) : void
      {
         var id:int;
         var timer:int = 0;
         var data:ByteArray = e.data as ByteArray;
         data.position = 0;
         id = int(data.readUnsignedInt());
         if([658,659,660].indexOf(id) != -1)
         {
            timer = int(setTimeout(function():void
            {
               clearTimeout(timer);
               getUserGfCoins();
            },1000));
         }
      }
      
      private function onPayPasswordBtnClick(event:MouseEvent) : void
      {
         if(this._isFight)
         {
            this.showFightAlert();
            return;
         }
         PayPasswordManager.instance.isSwitchPwd = true;
         PayPasswordManager.instance.showPasswordCheckPanel(this.updatePayPasswordState);
      }
      
      private function updatePayPasswordState() : void
      {
         ServerBuffManager.instance.addUpdateListener(ServerBuffManager.PAY_PASSWORD_INDEX,this.onPayPasswordUpdate);
         ServerBuffManager.instance.setPayPasswordState(!ServerBuffManager.instance.isOpenPayPassword);
      }
      
      private function onPayPasswordUpdate(ev:Event) : void
      {
         ServerBuffManager.instance.removeUpdateListener(ServerBuffManager.PAY_PASSWORD_INDEX,this.onPayPasswordUpdate);
         PayPasswordManager.instance.setPayPasswordState(ServerBuffManager.instance.isOpenPayPassword);
         this.initPayPasswordBtn();
      }
      
      private function initPayPasswordBtn() : void
      {
         if(PayPasswordManager.instance.isOpenPayPassword)
         {
            this._payPasswordrBtn.gotoAndStop(2);
            ToolTipManager.add(this._payPasswordrBtn,"关闭支付密码保护");
         }
         else
         {
            this._payPasswordrBtn.gotoAndStop(1);
            ToolTipManager.add(this._payPasswordrBtn,"开启支付密码保护");
         }
         SystemPanel.initPayPasswordBtn();
      }
      
      private function onAllowGroupBtnClick(evt:MouseEvent) : void
      {
         if(this._isFight)
         {
            this.showFightAlert();
            return;
         }
         if(this._allowGroupBtn.currentFrame == 1)
         {
            AlertManager.showSimpleAnswer("小侠士，确定拒绝所有组队邀请吗？确定后将不能接收任何人的组队邀请？",this.backFunc);
         }
         else
         {
            AlertManager.showSimpleAnswer("小侠士，取消后将可以接受任何人的组队邀请，是否确定取消？",this.backFunc);
         }
      }
      
      private function backFunc() : void
      {
         if(this._allowGroupBtn.currentFrame == 1)
         {
            ServerBuffManager.instance.setRefuseGroupInviteState(true);
            this._allowGroupBtn.gotoAndStop(2);
            ToolTipManager.add(this._allowGroupBtn,"允许所有组队邀请");
         }
         else
         {
            this._allowGroupBtn.gotoAndStop(1);
            ToolTipManager.add(this._allowGroupBtn,"拒绝所有组队邀请");
            ServerBuffManager.instance.setRefuseGroupInviteState(false);
         }
      }
      
      private function updateAllowGroupBtn() : void
      {
         if(ServerBuffManager.instance.isRefuseGroupInvite)
         {
            this._allowGroupBtn.gotoAndStop(2);
            ToolTipManager.add(this._allowGroupBtn,"允许所有组队邀请");
         }
         else
         {
            this._allowGroupBtn.gotoAndStop(1);
            ToolTipManager.add(this._allowGroupBtn,"拒绝所有组队邀请");
         }
      }
      
      private function onPowerBtnClick(e:MouseEvent) : void
      {
         if(!MapManager.isFightMap)
         {
            ModuleManager.closeAllModule();
            ModuleManager.turnAppModule("ImproveFightPanel");
         }
      }
      
      private function onBagDataUpdate(e:Event) : void
      {
         this.checkTaskArrow();
      }
      
      private function onTaskProComplete(e:TaskEvent) : void
      {
         if(e.taskID == 3 && e.proID == 0 || e.taskID == 301 && e.proID == 0)
         {
            this.checkTaskArrow();
         }
      }
      
      private function groupBtnClickHandler(event:MouseEvent) : void
      {
         var btn:MovieClip = event.currentTarget as MovieClip;
         this.sortTabBtn(uint(btn.name.split("_")[1]));
      }
      
      private function changeDropListHandler(evt:Event) : void
      {
         this._searchTxt.text = "";
      }
      
      private function searchHandler(evt:Event = null) : void
      {
         if(this._searchTxt.text != "")
         {
            this._bagList.showSearchItems(this._searchTxt.text);
         }
         else
         {
            this.openLastOpenedTab();
         }
      }
      
      private function itemReflash(e:Event) : void
      {
         if(this._searchTxt.text != "")
         {
            this.searchHandler();
            return;
         }
         BagDataManager.requestBagItems();
         this.goToItem(false);
      }
      
      private function equipReflash(evt:Event) : void
      {
         if(this._searchTxt.text != "")
         {
            this.searchHandler();
            return;
         }
         BagDataManager.requestBagCloths();
         this.goToCloth(false);
      }
      
      private function clothPutOnHandler(e:ChangeClothEvent) : void
      {
         var sortType:uint = 0;
         var tabType:uint = 0;
         var equipID:uint = uint(e.info.itemID);
         if(this.checkEquipUsable(equipID))
         {
            if(ItemXMLInfo.isFashionEquip(equipID))
            {
               sortType = 1;
               tabType = BagTabType.FASHION;
            }
            else
            {
               sortType = 0;
               tabType = BagTabType.CLOTH;
            }
            this.sortTabBtn(sortType);
            if(Boolean(this._currentPrev.getEquipInfoByPart(e.info.part)) && ItemManager.getEquipAvailableCapacity() < 1)
            {
               AlertManager.showSimpleAlarm(ModuleLanguageDefine.BAG_FULL);
               return;
            }
            this._currentPrev.changeCloth(e.info);
            this._userEquipShow.addEquipment(e.info.itemID);
            if(ItemXMLInfo.getEquipPart(equipID) == EquipPart.FASHION_BACKGROUND)
            {
               this._fashionBackGround.setID(equipID);
            }
            if(this._searchTxt.text != "")
            {
               this.searchHandler();
            }
            else
            {
               this._bagList.showTab(tabType);
            }
         }
         this.eqpPutMsgSend();
      }
      
      private function checkEquipUsable(itemID:uint) : Boolean
      {
         if(MapManager.curMapIsTradMap())
         {
            AlertManager.showSimpleAlarm("小侠士，交易房间不能更换装备！");
            return false;
         }
         if(ItemXMLInfo.getEquipPart(itemID) == 0)
         {
            AlertManager.showSimpleAlarm(ModuleLanguageDefine.BAG_MSG_ARR[0]);
            return false;
         }
         if(Boolean(ItemXMLInfo.getVipOnly(itemID)) && !MainManager.actorInfo.isVip)
         {
            AlertManager.showSimpleAlarm(ModuleLanguageDefine.BAG_MSG_ARR[1]);
            return false;
         }
         if(ItemXMLInfo.getCatID(itemID) == MainManager.roleType || ItemXMLInfo.getCatID(itemID) == ItemXMLInfo.JEWELRY_CAT || ItemXMLInfo.getCatID(itemID) == ItemXMLInfo.CAT_MAGIC_WEAPON)
         {
            if(ItemXMLInfo.isTurnBack(itemID) == MainManager.actorInfo.isTurnBack)
            {
               if(MainManager.actorInfo.lv < ItemXMLInfo.getUserLevel(itemID))
               {
                  AlertManager.showSimpleAlarm(ModuleLanguageDefine.BAG_MSG_ARR[2]);
                  return false;
               }
            }
            else if(!MainManager.actorInfo.isTurnBack)
            {
               AlertManager.showSimpleAlarm("此类装备只有在转生后才能穿上!");
               return false;
            }
            if(Boolean(MainManager.actorInfo.isTurnBack) && Boolean(ItemXMLInfo.isFashionEquip(itemID)) && !ItemXMLInfo.isTurnBack(itemID))
            {
               AlertManager.showSimpleAlarm("转生职业不能穿戴此类时装。");
               return false;
            }
            return true;
         }
         AlertManager.showSimpleAlarm(ModuleLanguageDefine.BAG_MSG_ARR[3]);
         return false;
      }
      
      private function clothTakeOffHandler(e:ChangeClothEvent) : void
      {
         var tabType:uint = 0;
         if(MapManager.curMapIsTradMap())
         {
            AlertManager.showSimpleAlarm("小侠士，交易房间不能更换装备！");
            return;
         }
         var info:SingleEquipInfo = e.info;
         if(ItemXMLInfo.isFashionEquip(info.itemID))
         {
            tabType = BagTabType.FASHION;
         }
         else
         {
            tabType = BagTabType.CLOTH;
         }
         if(this._searchTxt.text != "")
         {
            this.searchHandler();
         }
         else
         {
            this._bagList.showTab(tabType);
         }
         this.removeUserShowEquip(info);
         this.eqpPutMsgSend();
      }
      
      private function eqpPutMsgSend() : void
      {
         var info:SingleEquipInfo = null;
         var weared:Object = {};
         var wearEwuips:Vector.<SingleEquipInfo> = new Vector.<SingleEquipInfo>();
         for each(info in BagDataManager.wearAllEquip)
         {
            if(Boolean(weared[info.leftTime]) == false)
            {
               wearEwuips.push(info);
               weared[info.leftTime] = true;
            }
         }
         MainManager.actorModel.execBehavior(new ClothBehavior(wearEwuips));
      }
      
      private function onEquipRepair(evt:MouseEvent = null) : void
      {
         RepairManager.repair();
      }
      
      private function pageChangeHandler(e:BagEvent) : void
      {
         var pageInfo:PageInfo = this._bagList.pageInfo;
         var currentPageNum:int = int(pageInfo.currentPage);
         var totalPageNum:int = int(pageInfo.totalPage);
         this.setPageNum(this._bagList.pageInfo.currentPage,this._bagList.pageInfo.totalPage);
      }
      
      private function onGetItems(e:BagEvent) : void
      {
         BagDataManager.removeCmdListener(BagEvent.ITEM_COMPLETE,this.onGetItems);
         this.goToItem();
      }
      
      private function onOver(e:MouseEvent) : void
      {
         (e.target as MovieClip).gotoAndStop(2);
      }
      
      private function onUp(e:MouseEvent) : void
      {
         if((e.target as MovieClip).currentFrame != 1)
         {
            (e.target as MovieClip).gotoAndStop(3);
         }
      }
      
      private function showColth(refresh:Boolean = false) : void
      {
         if(refresh)
         {
            this._bagList.resetPagination();
            this._propertyPrev.initCloth();
         }
         this._container.addChild(this._propertyPrev);
         DisplayUtil.removeForParent(this._fashionPrev);
         this._currentPrev = this._propertyPrev;
         this._infoPanelBtn.visible = true;
         this.goToCloth();
         this._lastOpenTab = BagTabType.CLOTH;
         this._userEquipShow.x = this._pos.x;
         this._userEquipShow.y = this._pos.y;
      }
      
      private function showFashion(refresh:Boolean = false) : void
      {
         if(refresh)
         {
            this._bagList.resetPagination();
            this._fashionPrev.initCloth();
         }
         this._container.addChild(this._fashionPrev);
         DisplayUtil.removeForParent(this._propertyPrev);
         this._currentPrev = this._fashionPrev;
         this.goToFashion();
         this._lastOpenTab = BagTabType.FASHION;
         if(this._fashionPrev is TurnBackClothPreview)
         {
            this._userEquipShow.x = this._pos.x;
            this._userEquipShow.y = this._pos.y;
         }
      }
      
      private function goToCloth(resetToAll:Boolean = true) : void
      {
         currTab = BagTabType.CLOTH;
         BagShowType.currType = BagShowType.ALL;
         this._bagList.showTab(BagTabType.CLOTH,resetToAll);
      }
      
      private function goToFashion(resetToAll:Boolean = true) : void
      {
         currTab = BagTabType.FASHION;
         BagShowType.currType = BagShowType.ALL;
         this._bagList.showTab(BagTabType.FASHION,resetToAll);
      }
      
      private function showItems() : void
      {
         if(this._currentPrev == null)
         {
            this.showColth();
         }
         BagDataManager.requestBagItems();
         this._bagList.resetPagination();
         currTab = BagTabType.COLLECTION;
         this._lastOpenTab = BagTabType.COLLECTION;
         this.goToItem();
      }
      
      private function goToItem(resetToAll:Boolean = true) : void
      {
         BagShowType.currType = BagShowType.ALL;
         BagShowType.currSuitID = 0;
         this._bagList.showTab(currTab,resetToAll);
      }
      
      private function showSummonEquip() : void
      {
         this._container.addChild(this._propertyPrev);
         DisplayUtil.removeForParent(this._fashionPrev);
         this._currentPrev = this._propertyPrev;
         this._infoPanelBtn.visible = true;
         currTab = BagTabType.SUMMON_EQUIP;
         BagShowType.currType = BagShowType.ALL;
         this._bagList.showTab(BagTabType.SUMMON_EQUIP,true);
         this._lastOpenTab = BagTabType.SUMMON_EQUIP;
         this._userEquipShow.x = this._pos.x;
         this._userEquipShow.y = this._pos.y;
      }
      
      private function showLiBao() : void
      {
         BagDataManager.requestBagItems();
         this._bagList.resetPagination();
         this._lastOpenTab = BagTabType.COLLECTION;
         currTab = BagTabType.LIBAO;
         this.goToItem();
      }
      
      private function showTask() : void
      {
         BagDataManager.requestBagItems();
         this._bagList.resetPagination();
         this._lastOpenTab = BagTabType.COLLECTION;
         currTab = BagTabType.TASK;
         this.goToItem();
      }
      
      private function showOther() : void
      {
         BagDataManager.requestBagItems();
         this._bagList.resetPagination();
         this._lastOpenTab = BagTabType.COLLECTION;
         currTab = BagTabType.OTHER;
         this.goToItem();
      }
      
      private function showMaterials() : void
      {
         if(this._currentPrev == null)
         {
            this.showColth();
         }
         BagDataManager.requestBagMaterials();
         this._bagList.resetPagination();
         this.goToMaterials();
         this._lastOpenTab = BagTabType.MATERIALS;
      }
      
      private function goToMaterials(resetToAll:Boolean = true) : void
      {
         currTab = BagTabType.MATERIALS;
         BagShowType.currType = BagShowType.ALL;
         this._bagList.showTab(BagTabType.MATERIALS,resetToAll);
      }
      
      private function prevHandler(event:MouseEvent) : void
      {
         this._bagList.prevPage();
      }
      
      private function nextHandler(event:MouseEvent) : void
      {
         this._bagList.nextPage();
      }
      
      private function onChangeCloth(event:MouseEvent) : void
      {
         var item:BagListItem = event.currentTarget as BagListItem;
         if(item.info == null)
         {
            return;
         }
         ItemInfoTip.hide();
         this._clickItemID = item.info.itemID;
      }
      
      public function get clickItemID() : uint
      {
         return this._clickItemID;
      }
      
      public function setPageNum(current:uint, total:uint) : void
      {
         _mainUI["bagBg"]["page_txt"].text = current + "/" + total;
      }
   }
}

import com.gfp.core.manager.MainManager;
import com.gfp.core.ui.tips.BaseTips;
import com.gfp.core.utils.UserAttributeUtil;
import flash.display.MovieClip;

class BaseInfoMc extends BaseTips
{
   
   private var mMc:MovieClip;
   
   public function BaseInfoMc(mc:MovieClip)
   {
      mcContainer = mc;
      mcContainer.x = 0;
      mcContainer.y = 0;
      addChild(mcContainer);
      this.mMc = mc;
      super(null);
   }
   
   override public function show() : void
   {
      mcContainer = this.mMc;
      super.show();
      addChild(mcContainer);
      mcContainer["strTxt"].text = UserAttributeUtil.getStrength(MainManager.actorInfo);
      var agilityValue:Number = Number(UserAttributeUtil.getAgility(MainManager.actorInfo));
      mcContainer["agiTxt"].text = agilityValue.toString();
      mcContainer["phyTxt"].text = UserAttributeUtil.getPhysique(MainManager.actorInfo);
      mcContainer["powTxt"].text = UserAttributeUtil.getPower(MainManager.actorInfo);
   }
}
