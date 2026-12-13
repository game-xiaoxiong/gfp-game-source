package com.gfp.core.controller
{
   import com.gfp.core.action.keyboard.KeyFuncProcess;
   import com.gfp.core.action.keyboard.KeyItemProcess;
   import com.gfp.core.action.keyboard.KeyNormalProcess;
   import com.gfp.core.action.keyboard.KeySkillProcess;
   import com.gfp.core.action.normal.StandAction;
   import com.gfp.core.buff.ActorOperateBuffManager;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.KeyCodeXMLInfo;
   import com.gfp.core.config.xml.SkillXMLInfo;
   import com.gfp.core.controller.keyProcess.KeyProcessManager;
   import com.gfp.core.controller.keyProcess.core.IKeyProcess;
   import com.gfp.core.effect.skill.SkillLiYaRotate;
   import com.gfp.core.events.CDEvent;
   import com.gfp.core.events.FightInteractiveEvent;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.MulitKeyInfo;
   import com.gfp.core.info.fight.SkillConfigInfo;
   import com.gfp.core.manager.CDManager;
   import com.gfp.core.manager.KeyManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SightManager;
   import com.gfp.core.manager.SummonShenTongManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.KeyCodeType;
   import com.gfp.core.utils.SpriteType;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import flash.ui.Keyboard;
   import flash.utils.getTimer;
   import org.taomee.ds.HashSet;
   
   public class KeyController extends EventDispatcher
   {
      
      private static var _instance:KeyController;
      
      public static const CONTROL_UP_DOWN:int = 1;
      
      public static const CONTROL_WASD:int = 2;
      
      public static var currentControlType:int = 1;
      
      public static const FUNCTION_KEY_DOWN:String = "function_key_down";
      
      public static var simpleKeys:HashSet = new HashSet();
      
      private static const ORDER_INV:int = 400;
      
      private static const ORDER_LENGTH:int = 5;
      
      setup();
      
      private var _addTime:int;
      
      private var _downKeyList:Vector.<uint> = new Vector.<uint>();
      
      private var _downTimeList:Vector.<int> = new Vector.<int>();
      
      private var _downLength:int;
      
      private var _downSet:HashSet = new HashSet();
      
      private var _keyCode:uint;
      
      private var _singleInfo:KeyInfo;
      
      private var _mixInfo:MulitKeyInfo;
      
      private var _orderInfo:MulitKeyInfo;
      
      private var _isTextFieldFocus:Boolean = false;
      
      public function KeyController()
      {
         super();
      }
      
      public static function get instance() : KeyController
      {
         if(_instance == null)
         {
            _instance = new KeyController();
         }
         return _instance;
      }
      
      public static function addEventListener(param1:String, param2:Function) : void
      {
         instance.addEventListener(param1,param2);
      }
      
      public static function removeEventListener(param1:String, param2:Function) : void
      {
         instance.removeEventListener(param1,param2);
      }
      
      public static function destroy() : void
      {
         if(_instance)
         {
            _instance.destroy();
            _instance = null;
         }
      }
      
      private static function setup() : void
      {
         simpleKeys.add(32);
         simpleKeys.add(37);
         simpleKeys.add(38);
         simpleKeys.add(39);
         simpleKeys.add(40);
         simpleKeys.add(88);
         simpleKeys.add(69);
         simpleKeys.add(90);
         simpleKeys.add(76);
      }
      
      public static function changeControl(param1:int) : void
      {
         currentControlType = param1;
         KeyCodeXMLInfo.changeControl(param1);
         simpleKeys = new HashSet();
         if(param1 == CONTROL_UP_DOWN)
         {
            simpleKeys.add(32);
            simpleKeys.add(37);
            simpleKeys.add(38);
            simpleKeys.add(39);
            simpleKeys.add(40);
            simpleKeys.add(88);
            simpleKeys.add(69);
            simpleKeys.add(90);
            simpleKeys.add(84);
         }
         else if(param1 == CONTROL_WASD)
         {
            simpleKeys.add(87);
            simpleKeys.add(83);
            simpleKeys.add(68);
            simpleKeys.add(65);
            simpleKeys.add(75);
            simpleKeys.add(88);
            simpleKeys.add(69);
            simpleKeys.add(76);
            simpleKeys.add(84);
         }
         KeyManager.reset();
         KeyManager.upDateSkillQuickKeys(MainManager.actorInfo.skills);
         KeyManager.upDateItemQuickKeys(MainManager.actorInfo.items);
      }
      
      public function init() : void
      {
         LayerManager.stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         LayerManager.stage.addEventListener(KeyboardEvent.KEY_UP,this.onKeyUp);
         LayerManager.stage.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         LayerManager.stage.addEventListener(FocusEvent.MOUSE_FOCUS_CHANGE,this.onMouseFocusChange);
         LayerManager.stage.addEventListener(Event.DEACTIVATE,this.onDeactivate);
         CDManager.skillCD.addEventListener(CDEvent.RUNED,this.onPublicCDed);
      }
      
      public function clear() : void
      {
         this._downSet.clear();
         this._downKeyList.length = 0;
         this._downTimeList.length = 0;
         KeySkillProcess.clearIgnoredKey();
         LayerManager.stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         LayerManager.stage.removeEventListener(KeyboardEvent.KEY_UP,this.onKeyUp);
         LayerManager.stage.removeEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         LayerManager.stage.removeEventListener(Event.DEACTIVATE,this.onDeactivate);
         CDManager.skillCD.removeEventListener(CDEvent.RUNED,this.onPublicCDed);
      }
      
      public function destroy() : void
      {
         this.clear();
         this._downKeyList = null;
         this._downTimeList = null;
         this._downSet = null;
         this._orderInfo = null;
         this._singleInfo = null;
         this._mixInfo = null;
      }
      
      public function setIsTextFocus(param1:Boolean) : void
      {
         this._isTextFieldFocus = param1;
      }
      
      private function onDeactivate(param1:Event) : void
      {
         this._downSet.clear();
         this._downKeyList.length = 0;
         this._downTimeList.length = 0;
         MainManager.actorModel.h = 0;
         this.execStandAction();
      }
      
      private function execStandAction() : void
      {
         var _loc1_:SkillLiYaRotate = MainManager.actorModel.effectManager.getEffect("SkillLiYaRotate") as SkillLiYaRotate;
         if(_loc1_)
         {
            _loc1_.syncMoveAction(new StandAction(MainManager.actorInfo.isVip,true,MainManager.actorInfo.roleType));
            return;
         }
         MainManager.actorModel.execStandAction();
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:SkillConfigInfo = null;
         var _loc4_:KeyInfo = null;
         var _loc5_:IKeyProcess = null;
         this._keyCode = param1.keyCode;
         if(!ClientConfig.isRelease())
         {
            this.setTollgateAtk(this._keyCode);
         }
         if(this._keyCode == Keyboard.ENTER)
         {
            KeyManager.enterPress();
            return;
         }
         if(this._isTextFieldFocus)
         {
            return;
         }
         if(!MapManager.isFightMap)
         {
            if(!simpleKeys.contains(this._keyCode))
            {
               return;
            }
         }
         if(!KeyCodeXMLInfo.isLegal(this._keyCode))
         {
            this._singleInfo = null;
            this._mixInfo = null;
            return;
         }
         this._singleInfo = KeyManager.getSingleInfo(this._keyCode);
         if(Boolean(this._singleInfo) && Boolean(this._singleInfo.type != KeyCodeType.ITEM) && ActorOperateBuffManager.instance.checkFaint())
         {
            _loc2_ = int(this._singleInfo.funcID);
            if(this._singleInfo.type == KeyCodeType.FUNC)
            {
               _loc4_ = SummonShenTongManager.getSkillInfoByFuncID(this._singleInfo.funcID);
               if(_loc4_)
               {
                  _loc2_ = int(_loc4_.dataID);
               }
            }
            _loc3_ = SkillXMLInfo.getInfo(_loc2_);
            if(this._singleInfo.funcID != 16 && (Boolean(_loc3_ == null) || Boolean(_loc3_.funcType & 2 != 1)))
            {
               this._singleInfo = null;
               this._mixInfo = null;
               return;
            }
         }
         if(ActorOperateBuffManager.instance.operaterDisable)
         {
            this._singleInfo = null;
            this._mixInfo = null;
            return;
         }
         if(!this._downSet.contains(this._keyCode))
         {
            this._downSet.add(this._keyCode);
            if(this._downSet.length == 1)
            {
               this._singleInfo = KeyManager.getSingleInfo(this._keyCode);
               _loc5_ = KeyProcessManager.instance.processKeyDown(this._singleInfo);
               if((Boolean(_loc5_)) && _loc5_.processKeyDown(this._singleInfo))
               {
                  FightInteractiveController.instance.dispatchEvent(new FightInteractiveEvent(FightInteractiveEvent.PRESS,this._singleInfo));
                  return;
               }
               if(Boolean(this._singleInfo) && !this._singleInfo.isVisual)
               {
                  if(this._singleInfo.funcID > 0)
                  {
                     this.singleKeyDownExec(this._singleInfo);
                  }
               }
            }
            if(this._downSet.length > 1)
            {
               this._mixInfo = KeyManager.getMixInfo(Vector.<uint>(this._downSet.toArray()));
               if(this._mixInfo)
               {
                  if(this._mixInfo.dataID > 0)
                  {
                     this.multiKeyExec(this._mixInfo);
                  }
               }
               else
               {
                  this._singleInfo = KeyManager.getSingleInfo(this._keyCode);
                  if(this._singleInfo)
                  {
                     if(this._singleInfo.funcID > 0)
                     {
                        _loc5_ = KeyProcessManager.instance.processKeyDown(this._singleInfo);
                        if((Boolean(_loc5_)) && _loc5_.processKeyDown(this._singleInfo))
                        {
                           FightInteractiveController.instance.dispatchEvent(new FightInteractiveEvent(FightInteractiveEvent.PRESS,this._singleInfo));
                           return;
                        }
                        this.singleKeyDownExec(this._singleInfo);
                     }
                  }
               }
            }
            this.parseOrder(this._keyCode,getTimer());
            dispatchEvent(new Event(FUNCTION_KEY_DOWN));
            FightInteractiveController.instance.dispatchEvent(new FightInteractiveEvent(FightInteractiveEvent.PRESS,this._singleInfo));
         }
      }
      
      private function parseOrder(param1:uint, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Vector.<uint> = null;
         var _loc6_:int = 0;
         this._downLength = this._downKeyList.length;
         if(this._downLength > 0)
         {
            _loc4_ = 0;
            while(_loc4_ < this._downLength)
            {
               _loc3_ = this._downTimeList[_loc4_];
               if(param2 - _loc3_ < ORDER_INV)
               {
                  _loc5_ = this._downKeyList.slice(_loc4_);
                  _loc5_.push(param1);
                  this._orderInfo = KeyManager.getOrderInfo(_loc5_);
                  if(this._orderInfo)
                  {
                     _loc6_ = int(this._orderInfo.funcs.length);
                     if(_loc6_ > 0)
                     {
                        if(this._downSet.contains(this._orderInfo.codes[_loc6_ - 1]))
                        {
                           if(this._orderInfo.dataID > 0)
                           {
                              this.multiKeyExec(this._orderInfo);
                           }
                        }
                     }
                  }
                  break;
               }
               _loc4_++;
            }
         }
         this._downKeyList.push(param1);
         this._downTimeList.push(param2);
         if(this._downKeyList.length > ORDER_LENGTH)
         {
            this._downKeyList.shift();
            this._downTimeList.shift();
         }
      }
      
      public function isDownGongNeng() : Boolean
      {
         var _loc3_:int = 0;
         var _loc1_:HashSet = new HashSet();
         _loc1_.add(32);
         _loc1_.add(37);
         _loc1_.add(38);
         _loc1_.add(39);
         _loc1_.add(40);
         _loc1_.add(88);
         _loc1_.add(90);
         _loc1_.add(84);
         _loc1_.add(87);
         _loc1_.add(83);
         _loc1_.add(68);
         _loc1_.add(65);
         _loc1_.add(75);
         _loc1_.add(88);
         _loc1_.add(76);
         _loc1_.add(84);
         var _loc2_:Array = _loc1_.toArray();
         for each(_loc3_ in _loc2_)
         {
            if(this.isKeyDown(_loc3_))
            {
               return true;
            }
         }
         return false;
      }
      
      public function isKeyDownByDataID(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:KeyInfo = null;
         var _loc2_:Array = this._downSet.toArray();
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = KeyManager.getSingleInfo(_loc3_);
            if((Boolean(_loc4_)) && _loc4_.dataID == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function isKeyDown(param1:int) : Boolean
      {
         if(this._downSet.contains(param1))
         {
            return true;
         }
         return false;
      }
      
      private function onKeyUp(param1:KeyboardEvent) : void
      {
         this._downSet.remove(param1.keyCode);
         if(this._isTextFieldFocus)
         {
            return;
         }
         if(!ActorOperateBuffManager.instance.checkOperationBuff(this._keyCode))
         {
            return;
         }
         if(this._downSet.length == 0)
         {
            if(this._singleInfo)
            {
               if(this._singleInfo.funcID > 0)
               {
                  this.execStandAction();
               }
            }
         }
         else if(this._downSet.length == 1)
         {
            this._singleInfo = KeyManager.getSingleInfo(this._downSet.toArray()[0]);
            if(this._singleInfo)
            {
               if(this._singleInfo.funcID > 0)
               {
                  this.singleKeyUpExec(this._singleInfo);
               }
            }
         }
         else if(this._downSet.length > 1)
         {
            this._mixInfo = KeyManager.getMixInfo(Vector.<uint>(this._downSet.toArray()));
            if(this._mixInfo)
            {
               if(this._mixInfo.dataID > 0)
               {
                  this.multiKeyExec(this._mixInfo);
               }
            }
         }
         var _loc2_:KeyInfo = KeyManager.getSingleInfo(param1.keyCode);
         if(_loc2_)
         {
            FightInteractiveController.instance.dispatchEvent(new FightInteractiveEvent(FightInteractiveEvent.RELEASE,_loc2_));
         }
      }
      
      private function onFocusOut(param1:FocusEvent) : void
      {
         this._downSet.clear();
      }
      
      private function onMouseFocusChange(param1:FocusEvent) : void
      {
         if(param1.relatedObject is TextField)
         {
            this._isTextFieldFocus = true;
         }
         else
         {
            this._isTextFieldFocus = false;
         }
      }
      
      private function singleKeyDownExec(param1:KeyInfo) : void
      {
         switch(param1.type)
         {
            case KeyCodeType.NORMAL:
               KeyNormalProcess.exec(MainManager.actorModel,param1.dataID,param1.funcID.toString());
               break;
            case KeyCodeType.FUNC:
               KeyFuncProcess.exec(MainManager.actorModel,param1);
               break;
            case KeyCodeType.SKILL:
               KeySkillProcess.exec(MainManager.actorModel,param1);
               break;
            case KeyCodeType.ITEM:
               KeyItemProcess.exec(MainManager.actorModel,param1);
         }
      }
      
      private function singleKeyUpExec(param1:KeyInfo) : void
      {
         if(param1.type == KeyCodeType.NORMAL)
         {
            KeyNormalProcess.exec(MainManager.actorModel,param1.dataID,param1.funcID.toString());
         }
      }
      
      private function multiKeyExec(param1:MulitKeyInfo) : void
      {
         if(param1.type == KeyCodeType.NORMAL)
         {
            KeyNormalProcess.exec(MainManager.actorModel,param1.dataID,param1.funcID);
         }
      }
      
      public function get isTextFieldFocus() : Boolean
      {
         return this._isTextFieldFocus;
      }
      
      public function actionEndCheckKey() : void
      {
         if(this._downSet.length == 0)
         {
            MainManager.actorModel.execStandAction();
         }
      }
      
      private function setTollgateAtk(param1:int) : void
      {
         if(MapManager.currentMap == null || MapManager.currentMap.info.mapType == MapType.STAND)
         {
            return;
         }
         var _loc2_:String = "";
         if(param1 == 187)
         {
            _loc2_ = "1";
            SocketConnection.send(9901,_loc2_);
         }
         if(param1 == 189)
         {
            _loc2_ = "2";
            SocketConnection.send(9901,_loc2_);
         }
         if(_loc2_ == "2")
         {
            SightManager.show(SpriteType.TELEPORTER);
         }
      }
      
      private function onPublicCDed(param1:CDEvent) : void
      {
         var _loc2_:uint = param1.targetID;
         var _loc3_:KeyInfo = KeySkillProcess.ignoredKey;
         if(MapManager.isFightMap && Boolean(_loc3_))
         {
            this.singleKeyDownExec(_loc3_);
         }
      }
   }
}

