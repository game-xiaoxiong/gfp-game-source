package com.gfp.core.player
{
   import com.gfp.core.Constant;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.PlayerOrgeXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.DeffEquiptManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.model.IPlayer;
   import com.gfp.core.utils.EquipPart;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import org.taomee.ds.HashMap;
   import org.taomee.manager.DepthManager;
   import org.taomee.player.TimePlayer;
   import org.taomee.utils.DisplayUtil;
   
   public class MultiEquipPlayer extends Sprite implements IPlayer
   {
      
      private static var strengthFilter:Array = [new GlowFilter(10559205,1,10,10)];
      
      private const PLAYER_MAX_NUM:uint = 16;
      
      protected var _roleType:uint;
      
      protected var _defType:uint = 0;
      
      protected var _actionID:uint;
      
      private var _repeatCount:uint;
      
      private var _totalTime:uint;
      
      protected var _equipMap:HashMap;
      
      protected var _players:Vector.<SinEquipPlayer>;
      
      protected var _ridePlayer:SinNpcPlayer;
      
      protected var _ridePlayer2:SinNpcPlayer;
      
      protected var _heroSoulPlayer0:SinLayerPlayer;
      
      protected var _heroSoulPlayer1:SinLayerPlayer;
      
      protected var _playerNum:uint;
      
      private var _isPlaying:Boolean = false;
      
      private var _target:IActionSprite;
      
      protected var _equiptPlayerContiner:Sprite;
      
      private var _defaultSpngPlayer:TimePlayer;
      
      protected var _soulType:int;
      
      public function MultiEquipPlayer(param1:UserInfo, param2:IActionSprite)
      {
         var _loc3_:SinEquipPlayer = null;
         super();
         mouseChildren = false;
         mouseEnabled = false;
         this._target = param2;
         this._roleType = uint(PlayerOrgeXMLInfo.getRoleIDByOgreID(param1.roleType)) || RoleXMLInfo.getResID(param1.roleType);
         this._equiptPlayerContiner = new Sprite();
         this._defaultSpngPlayer = new TimePlayer(MainManager.timeRate);
         this._defaultSpngPlayer.setSheets(DeffEquiptManager.getPeopleDefaultSpngInfo().bmpMap[0]);
         this._defaultSpngPlayer.repeatCount = 0;
         this._defaultSpngPlayer.duration = 0;
         this.creatPlayers();
         for each(_loc3_ in this._players)
         {
            this._equiptPlayerContiner.addChild(_loc3_);
         }
      }
      
      protected function creatPlayers() : void
      {
      }
      
      public function get isPlaying() : Boolean
      {
         return this._isPlaying;
      }
      
      public function set position(param1:Number) : void
      {
         var _loc2_:SinEquipPlayer = null;
         for each(_loc2_ in this._players)
         {
            _loc2_.time = param1;
         }
      }
      
      public function get position() : Number
      {
         return 0;
      }
      
      public function init(param1:uint, param2:uint = 0, param3:uint = 0) : void
      {
         var _loc4_:SinEquipPlayer = null;
         this._repeatCount = param2;
         this._totalTime = param3;
         for each(_loc4_ in this._players)
         {
            _loc4_.repeatCount = param2;
            _loc4_.duration = param3;
         }
         this.setAction(param1);
         if(param3 > 0 && param3 < MainManager.timeRate)
         {
            this.position = 1;
         }
      }
      
      public function play() : void
      {
         var _loc1_:SinEquipPlayer = null;
         if(this._isPlaying)
         {
            return;
         }
         if(this._target == null)
         {
            return;
         }
         this._isPlaying = true;
         this._target.tick.addCallback(this.onTick);
         for each(_loc1_ in this._players)
         {
            _loc1_.currentFrame = 0;
         }
      }
      
      public function stop() : void
      {
         if(!this._isPlaying)
         {
            return;
         }
         this._isPlaying = false;
         this._target.tick.removeCallback(this.onTick);
      }
      
      public function get totalFrames() : uint
      {
         return 0;
      }
      
      public function set currentFrame(param1:uint) : void
      {
      }
      
      public function get currentFrame() : uint
      {
         return 0;
      }
      
      public function gotoAndPlay(param1:uint) : void
      {
      }
      
      public function gotoAndStop(param1:uint) : void
      {
      }
      
      public function nextFrame() : void
      {
      }
      
      public function prevFrame() : void
      {
      }
      
      public function setEquipList(param1:Vector.<SingleEquipInfo>, param2:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc4_:SingleEquipInfo = null;
         var _loc5_:uint = 0;
         if(this._roleType > Constant.MAX_ROLE_TYPE)
         {
            _loc5_ = PlayerOrgeXMLInfo.getPlayerType(this._roleType);
            this._equipMap = EquipPart.getDefItems(_loc5_,this._defType);
         }
         else
         {
            this._equipMap = EquipPart.getDefItems(this._roleType,this._defType);
         }
         if(!this._equipMap)
         {
            this._equipMap = new HashMap();
         }
         for each(_loc4_ in param1)
         {
            _loc3_ = int(ItemXMLInfo.getEquipPart(_loc4_.itemID));
            if(EquipPart.isView(_loc3_))
            {
               this._equipMap.add(_loc3_,_loc4_.itemID);
            }
         }
         this.setAction(this._actionID);
      }
      
      protected function clearStrengthenFilter() : void
      {
      }
      
      protected function addStrengthenFilter() : void
      {
      }
      
      public function setAction(param1:uint) : void
      {
         var _loc2_:SinEquipPlayer = null;
         if(param1 == 0)
         {
            return;
         }
         if(Boolean(this._ridePlayer) && Boolean(this._ridePlayer.parent))
         {
            if(param1 == 10001)
            {
               param1 = 90002;
               this._ridePlayer.init(10001,this._repeatCount,this._totalTime);
               if(Boolean(this._ridePlayer2) && Boolean(this._ridePlayer2.parent))
               {
                  this._ridePlayer2.init(10001,this._repeatCount,this._totalTime);
               }
            }
            else if(RoleXMLInfo.getActorRun(this._ridePlayer.roleID) > 0)
            {
               this._ridePlayer.init(10002,this._repeatCount,this._totalTime);
               if(Boolean(this._ridePlayer2) && Boolean(this._ridePlayer2.parent))
               {
                  this._ridePlayer2.init(10002,this._repeatCount,this._totalTime);
               }
            }
            else
            {
               this._ridePlayer.init(10001,this._repeatCount,this._totalTime);
               if(Boolean(this._ridePlayer2) && Boolean(this._ridePlayer2.parent))
               {
                  this._ridePlayer2.init(10001,this._repeatCount,this._totalTime);
               }
            }
            if(param1 == 10002 || param1 == 10003)
            {
               param1 = 90003;
            }
            if(this._ridePlayer.roleID == 2017)
            {
               param1 = 90002;
            }
         }
         this._actionID = param1;
         for each(_loc2_ in this._players)
         {
            if(this._equipMap.containsKey(_loc2_.equipPart))
            {
               _loc2_.setView(this._equipMap.getValue(_loc2_.equipPart),this._actionID);
            }
            else
            {
               _loc2_.setDefault();
            }
         }
      }
      
      private function onTick(param1:int) : void
      {
         var _loc3_:SinEquipPlayer = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Boolean = this.isAllResLoadReady();
         if(_loc2_)
         {
            if(!this._equiptPlayerContiner.parent)
            {
               addChild(this._equiptPlayerContiner);
               if(Boolean(this._ridePlayer) && Boolean(this._ridePlayer.parent))
               {
                  _loc4_ = int(this._ridePlayer.roleID);
                  _loc5_ = RoleXMLInfo.getLayer(_loc4_);
                  if(_loc5_ > 0)
                  {
                     DepthManager.bringToBottom(this._ridePlayer);
                  }
                  else
                  {
                     DepthManager.bringToTop(this._ridePlayer);
                  }
               }
               this.addHeroSoul(this._soulType);
            }
            DisplayUtil.removeForParent(this._defaultSpngPlayer);
         }
         else
         {
            if(!this._defaultSpngPlayer.parent)
            {
               addChild(this._defaultSpngPlayer);
            }
            DisplayUtil.removeForParent(this._equiptPlayerContiner);
         }
         if(!this._isPlaying)
         {
            return;
         }
         for each(_loc3_ in this._players)
         {
            _loc3_.render(param1);
         }
         if(this._ridePlayer)
         {
            this._ridePlayer.render(param1);
         }
         if(this._ridePlayer2)
         {
            this._ridePlayer2.render(param1);
         }
         if(this._heroSoulPlayer0)
         {
            this._heroSoulPlayer0.render(param1);
         }
         if(this._heroSoulPlayer1)
         {
            this._heroSoulPlayer1.render(param1);
         }
      }
      
      public function addHeroSoul(param1:int) : void
      {
         this._soulType = param1;
         if(this._heroSoulPlayer0 == null)
         {
            this._heroSoulPlayer0 = new SinLayerPlayer(1);
         }
         if(this._heroSoulPlayer1 == null)
         {
            this._heroSoulPlayer1 = new SinLayerPlayer(2);
         }
         this._heroSoulPlayer0.setView(ClientConfig.getHeroSoulScene(param1),10001);
         this._heroSoulPlayer1.setView(ClientConfig.getHeroSoulScene(param1),10001);
         addChildAt(this._heroSoulPlayer1,0);
         addChild(this._heroSoulPlayer0);
      }
      
      public function removeSoul() : void
      {
         this._soulType = 0;
         if(this._heroSoulPlayer0)
         {
            DisplayUtil.removeForParent(this._heroSoulPlayer0);
            this._heroSoulPlayer0.destroy();
            this._heroSoulPlayer0 = null;
         }
         if(this._heroSoulPlayer1)
         {
            DisplayUtil.removeForParent(this._heroSoulPlayer1);
            this._heroSoulPlayer1.destroy();
            this._heroSoulPlayer1 = null;
         }
      }
      
      public function addRide(param1:uint) : void
      {
         var _loc2_:uint = RoleXMLInfo.getInfo(param1).nextRide;
         if(_loc2_ == 0 && this._ridePlayer2 != null)
         {
            DisplayUtil.removeForParent(this._ridePlayer2);
            this._ridePlayer2.dispose();
            this._ridePlayer2 = null;
         }
         if(_loc2_ > 0 && this._ridePlayer2 == null)
         {
            this._ridePlayer2 = new SinNpcPlayer(MainManager.frameRate,_loc2_);
            addChild(this._ridePlayer2);
         }
         if(this._ridePlayer == null)
         {
            this._ridePlayer = new SinNpcPlayer(MainManager.frameRate,param1);
            addChild(this._ridePlayer);
         }
         else
         {
            this._ridePlayer.changeRoleID(param1);
            if(this._ridePlayer2 != null && _loc2_ > 0)
            {
               this._ridePlayer2.changeRoleID(_loc2_);
            }
         }
         var _loc3_:uint = uint(RoleXMLInfo.getLength(param1));
         if(_loc3_ > 0)
         {
            this._equiptPlayerContiner.y = -_loc3_;
         }
         else
         {
            this._equiptPlayerContiner.y = -this._ridePlayer.height;
         }
         var _loc4_:int = RoleXMLInfo.getLayer(param1);
         if(_loc4_ > 0)
         {
            DepthManager.bringToBottom(this._ridePlayer);
         }
         else
         {
            DepthManager.bringToTop(this._ridePlayer);
         }
         if(this._ridePlayer2 != null && _loc2_ > 0)
         {
            _loc4_ = RoleXMLInfo.getLayer(_loc2_);
            if(_loc4_ > 0)
            {
               DepthManager.bringToBottom(this._ridePlayer2);
            }
            else
            {
               DepthManager.bringToTop(this._ridePlayer2);
            }
         }
      }
      
      public function removeRide() : void
      {
         if(this._ridePlayer)
         {
            DisplayUtil.removeForParent(this._ridePlayer);
            this._ridePlayer.destroy();
            this._ridePlayer = null;
         }
         if(this._ridePlayer2)
         {
            DisplayUtil.removeForParent(this._ridePlayer2);
            this._ridePlayer2.destroy();
            this._ridePlayer2 = null;
         }
         this._equiptPlayerContiner.y = 0;
      }
      
      public function isAllResLoadReady() : Boolean
      {
         var _loc1_:SinEquipPlayer = null;
         for each(_loc1_ in this._players)
         {
            if(_loc1_.equipPart != EquipPart.FASHION_WING && !_loc1_.isResLoadReady)
            {
               return false;
            }
         }
         if(Boolean(this._ridePlayer) && !this._ridePlayer.isResLoadReady)
         {
            return false;
         }
         return true;
      }
      
      public function get ridePlayer() : SinNpcPlayer
      {
         return this._ridePlayer;
      }
      
      public function destroy() : void
      {
         var _loc1_:SinEquipPlayer = null;
         this.stop();
         for each(_loc1_ in this._players)
         {
            _loc1_.destroy();
         }
         this._equipMap.clear();
         this.removeRide();
         this.removeSoul();
         this._players = null;
         this._equipMap = null;
         this._target = null;
      }
   }
}

