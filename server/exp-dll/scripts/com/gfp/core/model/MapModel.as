package com.gfp.core.model
{
   import com.gfp.core.cache.ShareObjectByteCache;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.MapXMLInfo;
   import com.gfp.core.controller.CameraController;
   import com.gfp.core.controller.StageResizeController;
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.events.UserItemEvent;
   import com.gfp.core.events.XMLEvent;
   import com.gfp.core.info.MapInfo;
   import com.gfp.core.info.ZhengGuInfo;
   import com.gfp.core.language.CoreLanguageDefine;
   import com.gfp.core.manager.DeffEquiptManager;
   import com.gfp.core.manager.HiddenManager;
   import com.gfp.core.manager.ItemManager;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.MiniRoomManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.MapConfigUtil;
   import com.gfp.core.map.MapInfoConfig;
   import com.gfp.core.map.MapLibManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapProcessConfig;
   import com.gfp.core.map.MapType;
   import com.gfp.core.map.TitleName;
   import com.gfp.core.net.XMLLoader;
   import com.gfp.core.player.SinEffectPlayer;
   import com.gfp.core.ui.UICacheLoader;
   import com.gfp.core.utils.Logger;
   import com.gfp.core.utils.Shock;
   import com.gfp.core.utils.TimeUtil;
   import com.greensock.TweenLite;
   import com.greensock.easing.Bounce;
   import com.greensock.easing.Circ;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.ErrorEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import org.taomee.algo.AStar;
   import org.taomee.algo.IMapModel;
   import org.taomee.manager.DepthManager;
   import org.taomee.utils.DisplayUtil;
   
   public class MapModel extends EventDispatcher implements IMapModel
   {
      
      private static var _backgroud:Shape;
      
      public static const GRID_SIZE:uint = 10;
      
      private static const MINIMAP_HEIGHT:int = 320;
      
      private static const MINIMAP_CENTERY:int = 55;
      
      private static const MINIMAP_CENTERX:int = 60;
      
      private static const MINIMAP_WIDTH:int = 540;
      
      private var _width:int;
      
      private var _height:int;
      
      private var _gridX:uint;
      
      private var _gridY:uint;
      
      private var _gridTotal:uint;
      
      private var _data:Array;
      
      private var _root:DisplayObjectContainer;
      
      private var _nearLevel:DisplayObjectContainer;
      
      private var _upLevel:DisplayObjectContainer;
      
      private var _contentLevel:DisplayObjectContainer;
      
      private var _downLevel:DisplayObjectContainer;
      
      private var _groundLevel:DisplayObjectContainer;
      
      private var _farNearLevel:DisplayObjectContainer;
      
      private var _farLevel:DisplayObjectContainer;
      
      private var _pathLevel:DisplayObjectContainer;
      
      private var _groundBtimap:Bitmap;
      
      private var _configXML:XML;
      
      private var _info:MapInfo;
      
      private var _loader:UICacheLoader;
      
      private var _isCanClose:Boolean = true;
      
      private var _isShowTitle:Boolean = true;
      
      private var _allowData:Array = new Array();
      
      private var _mapInfoConfig:MapInfoConfig;
      
      private var _mapProcessConfig:MapProcessConfig;
      
      private var _libManager:MapLibManager = new MapLibManager();
      
      private var _parentContainer:DisplayObjectContainer;
      
      private var _camera:CameraController;
      
      private var _shock:Shock;
      
      private var _mapPlayers:Vector.<SinEffectPlayer>;
      
      private var _blockData:Dictionary = new Dictionary();
      
      private var _miniMapScaleX:Number;
      
      private var _miniMapScaleY:Number;
      
      public var imgMiniMap:Bitmap;
      
      public var modelsScale:Number;
      
      public function MapModel(param1:MapInfo, param2:Boolean = true, param3:Boolean = true)
      {
         super();
         this._isCanClose = param2;
         this._isShowTitle = param3;
         this._info = param1;
         this._camera = new CameraController();
         if(!_backgroud)
         {
            _backgroud = new Shape();
            _backgroud.graphics.beginFill(0);
            _backgroud.graphics.drawRect(0,0,LayerManager.MAX_WIDTH,LayerManager.MAX_HEIGHT);
            _backgroud.graphics.endFill();
         }
         AStar.instance.maxTry = 5000;
         this.modelsScale = 1;
      }
      
      public function addBlock(param1:int, param2:Rectangle) : void
      {
         var _loc3_:Vector.<Rectangle> = this._blockData[param1];
         if(!_loc3_)
         {
            _loc3_ = new Vector.<Rectangle>();
            this._blockData[param1] = _loc3_;
         }
         _loc3_.push(param2);
      }
      
      public function removeBlock(param1:int) : void
      {
         var _loc2_:Vector.<Rectangle> = this._blockData[param1];
         if(_loc2_)
         {
            if(_loc2_.length == 1)
            {
               delete this._blockData[param1];
            }
            else if(_loc2_.length > 1)
            {
               _loc2_.splice(0,1);
            }
         }
      }
      
      public function hasBlock(param1:String) : Boolean
      {
         if(this._blockData[param1])
         {
            return true;
         }
         return false;
      }
      
      public function checkPointBlock(param1:int, param2:int) : Boolean
      {
         var _loc3_:Vector.<Rectangle> = null;
         var _loc4_:Rectangle = null;
         if(this.data[param1] == null || !this.data[param1][param2])
         {
            return true;
         }
         loop0:
         for each(_loc3_ in this._blockData)
         {
            var _loc7_:int = 0;
            var _loc8_:* = _loc3_;
            do
            {
               for each(_loc4_ in _loc8_)
               {
               }
               continue loop0;
            }
            while(!_loc4_.contains(param1,param2));
            return true;
         }
         return false;
      }
      
      public function get mapProcessConfig() : MapProcessConfig
      {
         return this._mapProcessConfig;
      }
      
      public function destroy() : void
      {
         var _loc1_:SinEffectPlayer = null;
         if(this._mapInfoConfig)
         {
            this._mapInfoConfig.destroy();
         }
         if(this._mapProcessConfig)
         {
            this._mapProcessConfig.destroy();
         }
         this._libManager.destroy();
         if(this._contentLevel)
         {
            DepthManager.clear(this._contentLevel);
         }
         UserManager.destroy();
         ItemManager.clearDrops();
         HiddenManager.destroy();
         MiniRoomManager.clear();
         if(this._loader)
         {
            this._loader.destroy();
         }
         this._camera.destroy();
         DisplayUtil.removeForParent(MainManager.actorModel);
         this.hide();
         this._configXML = null;
         this._info = null;
         this._data = null;
         this._loader = null;
         if(this._groundBtimap)
         {
            this._groundBtimap.bitmapData.dispose();
         }
         if(this._shock)
         {
            this._shock.destroy();
         }
         if(this._mapPlayers)
         {
            for each(_loc1_ in this._mapPlayers)
            {
               _loc1_.destory();
            }
            this._mapPlayers = null;
         }
         this._groundBtimap = null;
         this._nearLevel = null;
         this._upLevel = null;
         this._contentLevel = null;
         this._downLevel = null;
         this._groundLevel = null;
         this._pathLevel = null;
         this._farNearLevel = null;
         this._farLevel = null;
         this._root = null;
         this._blockData = null;
         StageResizeController.instance.unregister(this.onStageResize);
      }
      
      public function loadMap(param1:int = 1) : void
      {
         if(this._loader == null)
         {
            this._loader = new UICacheLoader(LayerManager.topLevel,param1,CoreLanguageDefine.LOAD_MATTER_COLLECTION[5],false);
         }
         this._loader.addEventListener(Event.COMPLETE,this.onMapComplete);
         this._loader.addEventListener(IOErrorEvent.IO_ERROR,this.onMapError);
         this._loader.addEventListener(Event.CLOSE,this.onMapClose);
         var _loc2_:uint = this._info.styleID;
         if(this._info.mapType == MapType.STAND)
         {
            _loc2_ = MapXMLInfo.getResID(this._info.styleID);
         }
         this._loader.load(ClientConfig.getMap(_loc2_));
         // OFFLINE-PATCH(里程碑6 战斗)：地图加载 diag
         try
         {
            flash.external.ExternalInterface.call("__diag","MAPLOAD id=" + _loc2_ + " type=" + this._info.mapType + " url=" + ClientConfig.getMap(_loc2_));
         }
         catch(e:*)
         {
         }
         MapManager.dispatchEvent(new MapEvent(MapEvent.MAP_LOADER_OPEN,this));
      }
      
      public function updatePathData(param1:Number, param2:Number, param3:Number, param4:Number, param5:Boolean) : void
      {
         var _loc11_:int = 0;
         var _loc6_:int = int(param1 / GRID_SIZE);
         var _loc7_:int = int(param2 / GRID_SIZE);
         var _loc8_:int = int(param3 / GRID_SIZE);
         var _loc9_:int = int(param4 / GRID_SIZE);
         var _loc10_:int = 0;
         while(_loc10_ < _loc8_)
         {
            _loc11_ = 0;
            while(_loc11_ < _loc9_)
            {
               this.data[_loc6_ + _loc10_][_loc7_ + _loc11_] = param5;
               if(param5)
               {
                  this._allowData.push(new Point((_loc6_ + _loc10_) * GRID_SIZE,(_loc7_ + _loc11_) * GRID_SIZE));
               }
               _loc11_++;
            }
            _loc10_++;
         }
      }
      
      public function recoverPathData(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         var _loc12_:int = 0;
         var _loc5_:int = int(param1 / GRID_SIZE);
         var _loc6_:int = int(param2 / GRID_SIZE);
         var _loc7_:int = int(param3 / GRID_SIZE);
         var _loc8_:int = int(param4 / GRID_SIZE);
         var _loc9_:BitmapData = new BitmapData(Math.min(this._width,4500),Math.min(this._height,4500),true,0);
         _loc9_.draw(this._pathLevel);
         var _loc10_:int = int(GRID_SIZE / 2);
         var _loc11_:int = 0;
         while(_loc11_ < _loc7_)
         {
            _loc12_ = 0;
            while(_loc12_ < _loc8_)
            {
               if(_loc9_.getPixel32((_loc5_ + _loc11_) * GRID_SIZE + _loc10_,(_loc6_ + _loc12_) * GRID_SIZE + _loc10_))
               {
                  this.data[_loc5_ + _loc11_][_loc6_ + _loc12_] = false;
               }
               else
               {
                  this.data[_loc5_ + _loc11_][_loc6_ + _loc12_] = true;
                  this._allowData.push(new Point((_loc5_ + _loc11_) * GRID_SIZE,(_loc6_ + _loc12_) * GRID_SIZE));
               }
               _loc12_++;
            }
            _loc11_++;
         }
         _loc9_.dispose();
         _loc9_ = null;
      }
      
      public function get root() : DisplayObjectContainer
      {
         return this._root;
      }
      
      public function get nearLevel() : DisplayObjectContainer
      {
         return this._nearLevel;
      }
      
      public function get upLevel() : DisplayObjectContainer
      {
         return this._upLevel;
      }
      
      public function get contentLevel() : DisplayObjectContainer
      {
         return this._contentLevel;
      }
      
      public function get downLevel() : DisplayObjectContainer
      {
         return this._downLevel;
      }
      
      public function get groundLevel() : DisplayObjectContainer
      {
         return this._groundLevel;
      }
      
      public function get farNearLevel() : DisplayObjectContainer
      {
         return this._farNearLevel;
      }
      
      public function get farLevel() : DisplayObjectContainer
      {
         return this._farLevel;
      }
      
      public function get pathLevel() : DisplayObjectContainer
      {
         return this._pathLevel;
      }
      
      public function get info() : MapInfo
      {
         return this._info;
      }
      
      public function get mapInfoConfig() : MapInfoConfig
      {
         return this._mapInfoConfig;
      }
      
      public function get configXML() : XML
      {
         return this._configXML;
      }
      
      public function get width() : int
      {
         return this._width;
      }
      
      public function get height() : int
      {
         return this._height;
      }
      
      public function get gridSize() : uint
      {
         return GRID_SIZE;
      }
      
      public function get gridX() : uint
      {
         return this._gridX;
      }
      
      public function get gridY() : uint
      {
         return this._gridY;
      }
      
      public function get gridTotal() : uint
      {
         return this._gridTotal;
      }
      
      public function get data() : Array
      {
         return this._data;
      }
      
      public function get allowData() : Array
      {
         return this._allowData;
      }
      
      public function get libManager() : MapLibManager
      {
         return this._libManager;
      }
      
      public function get camera() : CameraController
      {
         return this._camera;
      }
      
      public function addUser(param1:uint, param2:UserModel) : void
      {
         var _loc3_:PeopleModel = null;
         if(this.modelsScale != 1)
         {
            param2.changeScale(this.modelsScale);
         }
         UserManager.add(param1,param2);
         if(param2.info.roleType >= 30018 && param2.info.roleType <= 30023)
         {
            this.downLevel.addChild(param2);
         }
         UserManager.addDispatcher(new UserEvent(UserEvent.BORN,param2));
         if(this.info.mapType == MapType.STAND || this.info.mapType == MapType.TRADE)
         {
            if(param2 is PeopleModel)
            {
               _loc3_ = param2 as PeopleModel;
               if(!DeffEquiptManager.isHideAllPlayer)
               {
                  this._contentLevel.addChild(param2);
               }
               if(DeffEquiptManager.isDisplayDeffEquipt && param2.info.ridedID == 0)
               {
                  _loc3_.displayDeffEquipt();
               }
               if(TimeUtil.severDate.time - param2.info.zhengGuTM * 1000 < 100 * 1000)
               {
                  param2.changeRoleView(ZhengGuInfo.monster_Map[param2.info.zhengGuType]);
               }
            }
            else
            {
               this._contentLevel.addChild(param2);
            }
         }
         else
         {
            this._contentLevel.addChild(param2);
         }
         if(param2 as HiddenModel != null)
         {
            if(!HiddenModel(param2).ableFlag)
            {
               DisplayUtil.removeForParent(param2);
            }
         }
      }
      
      public function addItem(param1:ItemDropModel, param2:Point = null) : void
      {
         if(!ItemManager.containsDrop(param1.onlyID))
         {
            ItemManager.monsterDrop(param1);
            this._contentLevel.addChild(param1);
            if(param2)
            {
               arguments = new Array();
               arguments.push(param1);
               param1.x = param2.x;
               param1.y = param2.y;
               TweenLite.to(param1,0.5,{
                  "y":param2.y - 200,
                  "ease":Circ.easeOut,
                  "onComplete":this.onFinishThrow,
                  "onCompleteParams":arguments
               });
            }
            else
            {
               param1.y = param1.info.posY - 200;
               TweenLite.to(param1,1,{
                  "x":param1.info.posX,
                  "y":param1.info.posY,
                  "ease":Bounce.easeOut
               });
            }
         }
      }
      
      private function onFinishThrow() : void
      {
         var item:ItemDropModel = null;
         item = arguments[0] as ItemDropModel;
         var tweenEndFunc:Function = function():void
         {
            MapManager.dispatchEvent(new UserItemEvent(UserItemEvent.ITEM_DROP_COMPLETE,item.info));
         };
         TweenLite.to(item,1,{
            "x":item.info.posX,
            "y":item.info.posY,
            "ease":Bounce.easeOut,
            "onComplete":tweenEndFunc
         });
      }
      
      public function addEffect(param1:PointEffectModel) : void
      {
         this._contentLevel.addChild(param1);
         DepthManager.swapDepthAll(this._contentLevel);
      }
      
      public function show(param1:DisplayObjectContainer) : void
      {
         if(param1)
         {
            this._parentContainer = param1;
         }
         if(this._root)
         {
            if(this._parentContainer)
            {
               this._parentContainer.addChild(_backgroud);
               this._parentContainer.addChild(this._root);
               if(this._width < LayerManager.stageWidth)
               {
                  this._root.x = LayerManager.stageWidth - this._width >> 1;
               }
               if(this._height < LayerManager.stageHeight)
               {
                  this._root.y = LayerManager.stageHeight - this._height >> 1;
               }
               StageResizeController.instance.register(this.onStageResize);
            }
         }
      }
      
      private function onStageResize() : void
      {
         if(this._root)
         {
            if(this._parentContainer)
            {
               if(this._width < LayerManager.stageWidth)
               {
                  this._root.x = LayerManager.stageWidth - this._width >> 1;
               }
               if(this._height < LayerManager.stageHeight)
               {
                  this._root.y = LayerManager.stageHeight - this._height >> 1;
               }
            }
         }
      }
      
      public function hide() : void
      {
         if(this._root)
         {
            if(!(this._root.parent is Loader))
            {
               DisplayUtil.removeForParent(this._root);
            }
            DisplayUtil.removeForParent(_backgroud);
         }
         StageResizeController.instance.unregister(this.onStageResize);
      }
      
      public function isBlock(param1:Point) : Boolean
      {
         return this.isBlockXY(param1.x,param1.y);
      }
      
      public function isBlockXY(param1:Number, param2:Number) : Boolean
      {
         var _loc3_:int = int(param1 / GRID_SIZE);
         var _loc4_:int = int(param2 / GRID_SIZE);
         if(_loc3_ < 0 || _loc3_ >= this._gridX || _loc4_ < 0 || _loc4_ >= this._gridY)
         {
            return true;
         }
         return this.checkPointBlock(_loc3_,_loc4_);
      }
      
      public function closeLoading() : void
      {
         if(this._loader)
         {
            this._loader.close();
         }
      }
      
      public function makeMapPathData(param1:Rectangle = null) : void
      {
         var _loc2_:int = 0;
         var _loc7_:BitmapData = null;
         var _loc8_:Matrix = null;
         if(this._pathLevel == null)
         {
            return;
         }
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         if(Boolean(param1) && !param1.isEmpty())
         {
            param1.width = Math.min(param1.width,this._width,4500);
            param1.height = Math.min(param1.height,this._height,4500);
            _loc8_ = new Matrix();
            _loc8_.tx = -param1.x;
            _loc8_.ty = -param1.y;
            _loc7_ = new BitmapData(param1.width,param1.height,true,0);
            _loc7_.draw(this._pathLevel,_loc8_);
            this._gridX = uint(param1.right / GRID_SIZE);
            this._gridY = uint(param1.bottom / GRID_SIZE);
            this._data = new Array(this._gridX);
            _loc5_ = uint(param1.x / GRID_SIZE);
            _loc6_ = uint(param1.y / GRID_SIZE);
            _loc3_ = 0;
            while(_loc3_ < _loc5_)
            {
               this._data[_loc3_] = new Array(this._gridY);
               _loc4_ = 0;
               while(_loc4_ < this._gridY)
               {
                  this._data[_loc3_][_loc4_] = false;
                  _loc4_++;
               }
               _loc3_++;
            }
            _loc4_ = 0;
            while(_loc4_ < _loc6_)
            {
               _loc3_ = 0;
               while(_loc3_ < this._gridX)
               {
                  if(this._data[_loc3_] == null)
                  {
                     this._data[_loc3_] = new Array(this._gridY);
                  }
                  this._data[_loc3_][_loc4_] = false;
                  _loc3_++;
               }
               _loc4_++;
            }
         }
         else
         {
            _loc7_ = new BitmapData(Math.min(this._width,4500),Math.min(this._height,4500),true,0);
            _loc7_.draw(this._pathLevel);
            this._gridX = uint(this._width / GRID_SIZE);
            this._gridY = uint(this._height / GRID_SIZE);
            this._data = new Array(this._gridX);
         }
         this._gridTotal = this._gridX * this._gridY;
         _loc2_ = int(GRID_SIZE / 2);
         _loc3_ = _loc5_;
         while(_loc3_ < this._gridX)
         {
            this._data[_loc3_] = new Array(this._gridY);
            _loc4_ = _loc6_;
            while(_loc4_ < this._gridY)
            {
               if(_loc7_.getPixel32(_loc3_ * GRID_SIZE + _loc2_,_loc4_ * GRID_SIZE + _loc2_))
               {
                  this._data[_loc3_][_loc4_] = false;
               }
               else
               {
                  this._data[_loc3_][_loc4_] = true;
                  this._allowData.push(new Point(_loc3_ * GRID_SIZE,_loc4_ * GRID_SIZE));
               }
               _loc4_++;
            }
            _loc3_++;
         }
         _loc7_.dispose();
         _loc7_ = null;
      }
      
      public function initFunction(param1:IActionSprite) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:TitleName = null;
         this._mapInfoConfig = new MapInfoConfig();
         this._mapInfoConfig.configMap(this);
         this._camera.init(this,param1,new Rectangle(0,0,this._width,this._height));
         this._mapProcessConfig = new MapProcessConfig();
         this._mapProcessConfig.configMap(this._info);
         DisplayUtil.mouseEnabledAll(this._upLevel);
         DisplayUtil.mouseEnabledAll(this._contentLevel);
         DisplayUtil.mouseEnabledAll(this._downLevel);
         if(this._isShowTitle)
         {
            _loc2_ = this._libManager.getMovieClip("Title_mapName");
            if(_loc2_)
            {
               _loc3_ = new TitleName(_loc2_);
               _loc3_.show();
            }
         }
         if(this._shock == null)
         {
            this._shock = new Shock(Shock.MAP);
         }
         this._shock.target = this._root;
      }
      
      public function shock() : void
      {
         this._shock.start();
      }
      
      private function onMapComplete(param1:Event) : void
      {
         var _loc3_:DisplayObject = null;
         var _loc4_:int = 0;
         this._loader.removeEventListener(Event.COMPLETE,this.onMapComplete);
         this._loader.removeEventListener(IOErrorEvent.IO_ERROR,this.onMapError);
         this._loader.removeEventListener(Event.CLOSE,this.onMapClose);
         this._libManager.setup(this._loader.loader);
         this._root = this._loader.content.root as DisplayObjectContainer;
         this._nearLevel = this._root["near_mc"];
         this._upLevel = this._root["up_mc"];
         this._contentLevel = this._root["content_mc"];
         this._downLevel = this._root["down_mc"];
         this._farNearLevel = this._root["farNear_mc"];
         this._farLevel = this._root["far_mc"];
         this._pathLevel = this._root["path_mc"];
         var _loc2_:DisplayObjectContainer = this._root["size_mc"];
         this._width = _loc2_.width;
         this._height = _loc2_.height;
         // OFFLINE-PATCH(里程碑6 战斗)：地图加载完成 diag
         try
         {
            var _cmc:DisplayObjectContainer = this._root["content_mc"];
            flash.external.ExternalInterface.call("__diag","MAPCOMPLETE id=" + this._info.id + " type=" + this._info.mapType + " style=" + this._info.styleID + " rootW=" + this._root.width + " rootH=" + this._root.height + " contentKids=" + (_cmc ? _cmc.numChildren : -1) + " nearKids=" + (this._root["near_mc"] ? this._root["near_mc"].numChildren : -1));
         }
         catch(e:*)
         {
         }
         DisplayUtil.removeForParent(_loc2_);
         this.drawMiniMap();
         if(Boolean(this.info) && this.info.id.toString().indexOf("10105") == 0)
         {
            this._groundLevel = this._root["ground_mc"];
         }
         else
         {
            _loc3_ = this._root["ground_mc"];
            _loc4_ = this._root.getChildIndex(_loc3_);
            this._groundLevel = new Sprite();
            this._groundBtimap = this.creatBitmap(_loc3_);
            DisplayUtil.removeForParent(_loc3_);
            this._groundLevel.addChild(this._groundBtimap);
            this._root.addChildAt(this._groundLevel,_loc4_);
         }
         DisplayUtil.removeForParent(this._pathLevel);
         this._nearLevel.mouseEnabled = false;
         this._nearLevel.mouseChildren = false;
         this._nearLevel.cacheAsBitmap = true;
         this._upLevel.mouseEnabled = false;
         this._contentLevel.mouseEnabled = false;
         this._downLevel.mouseEnabled = false;
         this._groundLevel.mouseChildren = false;
         this._farNearLevel.mouseEnabled = false;
         this._farNearLevel.mouseChildren = false;
         this._farNearLevel.cacheAsBitmap = true;
         this._farLevel.mouseEnabled = false;
         this._farLevel.mouseChildren = false;
         this._farLevel.cacheAsBitmap = true;
         dispatchEvent(new MapEvent(MapEvent.MAP_LOADER_COMPLETE));
         this.checkContentPlayer();
         this.loadConfig();
      }
      
      private function checkContentPlayer() : void
      {
         var _loc3_:DisplayObject = null;
         this._mapPlayers = new Vector.<SinEffectPlayer>();
         var _loc1_:int = this._contentLevel.numChildren;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this._contentLevel.getChildAt(_loc2_);
            this.handleEffectChild(_loc3_ as MovieClip);
            _loc2_++;
         }
         _loc1_ = this._upLevel.numChildren;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this._upLevel.getChildAt(_loc2_);
            this.handleEffectChild(_loc3_ as MovieClip);
            _loc2_++;
         }
         _loc1_ = this._downLevel.numChildren;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this._downLevel.getChildAt(_loc2_);
            this.handleEffectChild(_loc3_ as MovieClip);
            _loc2_++;
         }
      }
      
      private function handleEffectChild(param1:MovieClip) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:SinEffectPlayer = null;
         if(param1)
         {
            _loc2_ = param1.name;
            if(_loc2_.indexOf("effect") == 0)
            {
               _loc3_ = _loc2_.split("_");
               _loc5_ = 0;
               _loc6_ = 0;
               if(_loc3_.length == 2)
               {
                  _loc4_ = _loc3_[1];
               }
               else if(_loc3_.length == 4)
               {
                  _loc4_ = _loc3_[1];
                  _loc5_ = parseFloat(_loc3_[2]) / 100;
                  _loc6_ = parseFloat(_loc3_[3]) / 100;
               }
               if(_loc4_)
               {
                  param1.mouseChildren = false;
                  param1.mouseEnabled = false;
                  param1.stop();
                  _loc7_ = new SinEffectPlayer();
                  _loc7_.repeatCount = 0;
                  _loc7_.duration = 0;
                  _loc7_.scaleX = _loc5_;
                  _loc7_.scaleY = _loc6_;
                  _loc7_.effectId = _loc4_;
                  _loc7_.play();
                  param1.addChild(_loc7_);
                  this._mapPlayers.push(_loc7_);
               }
            }
         }
      }
      
      private function onMapClose(param1:Event) : void
      {
         dispatchEvent(new MapEvent(MapEvent.MAP_LOADER_CLOSE));
      }
      
      private function onMapError(param1:IOErrorEvent) : void
      {
         Logger.error(this,"地图加载失败" + param1.toString());
         this._loader.removeEventListener(Event.COMPLETE,this.onMapComplete);
         this._loader.removeEventListener(IOErrorEvent.IO_ERROR,this.onMapError);
         this._loader.removeEventListener(Event.CLOSE,this.onMapClose);
         this._loader.destroy();
         this._loader = null;
         dispatchEvent(new ErrorEvent(ErrorEvent.ERROR));
      }
      
      private function loadConfig() : void
      {
         var _loc3_:XMLLoader = null;
         var _loc1_:String = ClientConfig.getMapConfig(this._info.styleID);
         var _loc2_:String = ShareObjectByteCache.getCatchString(_loc1_);
         if(_loc2_ != null && _loc2_ != "")
         {
            this._configXML = new XML(_loc2_);
            this.xmlParseComplete();
         }
         else
         {
            _loc3_ = new XMLLoader();
            _loc3_.addEventListener(XMLEvent.COMPLETE,this.onXMLComplete);
            _loc3_.addEventListener(IOErrorEvent.IO_ERROR,this.onXMLError);
            _loc3_.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onXMLError);
            _loc3_.load(_loc1_);
         }
      }
      
      private function onXMLComplete(param1:XMLEvent) : void
      {
         var _loc2_:XMLLoader = param1.target as XMLLoader;
         _loc2_.removeEventListener(XMLEvent.COMPLETE,this.onXMLComplete);
         _loc2_.removeEventListener(IOErrorEvent.IO_ERROR,this.onXMLError);
         _loc2_.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onXMLError);
         this._configXML = param1.data;
         var _loc3_:String = ClientConfig.getMapConfig(this._info.styleID);
         ShareObjectByteCache.refreshSoCache(_loc3_,this._configXML.toString());
         this.xmlParseComplete();
      }
      
      private function xmlParseComplete() : void
      {
         MapInfo.setForConfig(this._info);
         MapInfo.setForXML(this._info,this._configXML);
         this.makeMapPathData();
         dispatchEvent(new MapEvent(MapEvent.MAP_INIT));
      }
      
      private function onXMLError(param1:ErrorEvent) : void
      {
         var _loc2_:XMLLoader = param1.target as XMLLoader;
         _loc2_.removeEventListener(XMLEvent.COMPLETE,this.onXMLComplete);
         _loc2_.removeEventListener(IOErrorEvent.IO_ERROR,this.onXMLError);
         _loc2_.removeEventListener(SecurityErrorEvent.SECURITY_ERROR,this.onXMLError);
         MapInfo.setForConfig(this._info);
         this.makeMapPathData();
         dispatchEvent(new MapEvent(MapEvent.MAP_INIT));
      }
      
      private function creatBitmap(param1:DisplayObject) : Bitmap
      {
         var _loc2_:Bitmap = new Bitmap();
         var _loc3_:BitmapData = new BitmapData(Math.min(this._width,4500),Math.min(this._height,4500),true,0);
         _loc3_.draw(param1);
         _loc2_.bitmapData = _loc3_;
         return _loc2_;
      }
      
      public function swapContentLayerChild(param1:DisplayObject, param2:DisplayObject) : void
      {
         var _loc3_:int = this.contentLevel.getChildIndex(param1);
         param2.x = param1.x;
         param2.y = param1.y;
         this.contentLevel.removeChild(param1);
         this.contentLevel.addChildAt(param2,_loc3_);
      }
      
      public function checkCurMapConnectWithMap(param1:uint) : Boolean
      {
         var _loc2_:XML = null;
         var _loc3_:XMLList = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:XML = null;
         var _loc7_:uint = 0;
         var _loc8_:XML = null;
         if(param1 == this._info.id)
         {
            return true;
         }
         if(MapConfigUtil.TELEPORT in this._configXML)
         {
            _loc2_ = this._configXML.elements(MapConfigUtil.TELEPORT)[0];
            _loc3_ = _loc2_.elements(MapConfigUtil.NODE);
            _loc4_ = _loc3_.length();
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = _loc3_[_loc5_];
               _loc8_ = _loc6_.elements(MapConfigUtil.S_FUNCINFO)[0];
               _loc7_ = uint(String(_loc8_.attribute(MapConfigUtil.A_MAPTO)).split(",")[0]);
               if(_loc7_ == param1)
               {
                  return true;
               }
               _loc5_++;
            }
         }
         return false;
      }
      
      private function drawMiniMap() : void
      {
         var _loc1_:BitmapData = null;
         if(this.imgMiniMap == null)
         {
            this.imgMiniMap = new Bitmap();
         }
         else
         {
            this.imgMiniMap.bitmapData.dispose();
            this.imgMiniMap.bitmapData = null;
         }
         this._miniMapScaleX = MINIMAP_WIDTH / this._width;
         this._miniMapScaleY = this._miniMapScaleX;
         if(this._height * this._miniMapScaleY > MINIMAP_HEIGHT)
         {
            this._miniMapScaleY = MINIMAP_HEIGHT / this._height;
            this._miniMapScaleX = this._miniMapScaleY;
            _loc1_ = new BitmapData(this._width * this._miniMapScaleX,MINIMAP_HEIGHT);
         }
         else
         {
            _loc1_ = new BitmapData(MINIMAP_WIDTH,this._height * this._miniMapScaleY);
         }
         _loc1_.draw(this._root,new Matrix(this._miniMapScaleX,0,0,this._miniMapScaleY));
         this.imgMiniMap.bitmapData = _loc1_;
      }
      
      public function get miniMapScaleY() : Number
      {
         return this._miniMapScaleY;
      }
      
      public function get miniMapScaleX() : Number
      {
         return this._miniMapScaleX;
      }
   }
}

