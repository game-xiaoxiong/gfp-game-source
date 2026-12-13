package com.gfp.core.cache
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.constants.ActionType;
   import com.gfp.core.config.xml.ActionXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.info.item.SingleEquipInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.utils.ByteArrayUtil;
   import com.gfp.core.utils.EquipPart;
   import com.gfp.core.utils.NumberUtil;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.utils.ByteArray;
   import org.taomee.cache.QueueLoader;
   import org.taomee.ds.HashMap;
   import org.taomee.ds.HashSet;
   import org.taomee.player.utils.SheetUtil;
   import org.taomee.utils.Delegate;
   
   public class CommonCache
   {
      
      public static var MAX:int = 700;
      
      private static var _instance:CommonCache = new CommonCache();
      
      private var defResItems:Array;
      
      private var _cacheList:Array = [];
      
      private var _waitList:Array = [];
      
      private var _loaderSet:HashSet = new HashSet();
      
      private var _funcHash:HashMap = new HashMap();
      
      private var _errorHash:HashMap = new HashMap();
      
      private var _isLoading:Boolean = false;
      
      public function CommonCache()
      {
         var _loc3_:uint = 0;
         var _loc4_:HashMap = null;
         super();
         var _loc1_:Array = RoleXMLInfo.peoples;
         var _loc2_:Array = new Array();
         for each(_loc3_ in _loc1_)
         {
            _loc4_ = EquipPart.getAllDefItems(_loc3_);
            if(_loc4_)
            {
               _loc2_ = _loc2_.concat(_loc4_.getValues());
            }
         }
         this.defResItems = this.getResIdArr(_loc2_);
      }
      
      public static function getSpngInfoByUrl(param1:String, param2:Function, param3:Function = null) : void
      {
         _instance.getSpngInfoByUrl(param1,param2,param3);
      }
      
      public static function getCacheByUrl(param1:String) : ActionSpngInfo
      {
         return _instance.getCacheByUrl(param1);
      }
      
      public static function cancelByUrl(param1:String, param2:Function) : void
      {
         _instance.cancelByUrl(param1,param2);
      }
      
      public static function clearAllCache() : void
      {
         _instance.clearAllCache();
      }
      
      public static function clearCityCache() : void
      {
         _instance.clearCityCache();
      }
      
      public static function clearFightCache() : void
      {
         _instance.clearFightCache();
      }
      
      public static function hasUrlCache(param1:String) : Boolean
      {
         return _instance.hasUrlCache(param1);
      }
      
      public static function addBytesByUrl(param1:String, param2:Function, param3:Function, param4:ByteArray) : void
      {
         _instance.addBytesByUrl(param1,param2,param3,param4);
      }
      
      public static function clearNpcWithIds(param1:Array) : void
      {
         _instance.clearNpcWithIds(param1);
      }
      
      public static function getCacheSize() : Number
      {
         var _loc2_:ActionSpngInfo = null;
         var _loc1_:Number = 0;
         for each(_loc2_ in _instance._cacheList)
         {
            _loc1_ += _loc2_.getBitMapSize();
         }
         return NumberUtil.tranBitToMB(_loc1_);
      }
      
      public static function getCacheNum() : int
      {
         return _instance._cacheList.length;
      }
      
      public static function isCacheFull() : Boolean
      {
         return getCacheNum() >= MAX;
      }
      
      public static function traceDebug() : void
      {
      }
      
      private function isCityRes(param1:String) : Boolean
      {
         return param1.indexOf("role") != -1 || param1.indexOf("buff") != -1;
      }
      
      public function getSpngInfoByUrl(param1:String, param2:Function, param3:Function = null) : void
      {
         var _loc4_:ActionSpngInfo = null;
         for each(_loc4_ in this._cacheList)
         {
            if(_loc4_.url == param1)
            {
               param2(_loc4_);
               return;
            }
         }
         this.addUrlLoad(param1,param2,param3);
      }
      
      public function getCacheByUrl(param1:String) : ActionSpngInfo
      {
         var _loc2_:ActionSpngInfo = null;
         for each(_loc2_ in this._cacheList)
         {
            if(_loc2_.url == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function addUrlLoad(param1:String, param2:Function, param3:Function) : void
      {
         if(this.isInWaiting(param1,param2,param3))
         {
            return;
         }
         var _loc4_:ActionSpngLoaderInfo = new ActionSpngLoaderInfo();
         _loc4_.events.push(param2);
         _loc4_.errors.push(param3);
         _loc4_.url = param1;
         _loc4_.id = this.getUrlItemID(param1);
         _loc4_.actionArr = [this.getUrlActionID(param1)];
         this._waitList.push(_loc4_);
         if(!this._isLoading)
         {
            this._isLoading = true;
            this.nextLoad();
         }
      }
      
      public function addBytesByUrl(param1:String, param2:Function, param3:Function, param4:ByteArray) : void
      {
         if(this.isInWaiting(param1,param2,param3))
         {
            return;
         }
         this.onLoadComplete(param1,param4);
      }
      
      private function isInWaiting(param1:String, param2:Function, param3:Function) : Boolean
      {
         var _loc4_:ActionSpngLoaderInfo = null;
         if(this._waitList.length == 0)
         {
            this._isLoading = false;
            return false;
         }
         for each(_loc4_ in this._waitList)
         {
            if(_loc4_.url == param1)
            {
               if(_loc4_.events.indexOf(param2) == -1)
               {
                  _loc4_.events.push(param2);
                  _loc4_.errors.push(param3);
               }
               return true;
            }
         }
         return false;
      }
      
      private function nextLoad() : void
      {
         var _loc1_:ActionSpngLoaderInfo = null;
         var _loc2_:String = null;
         var _loc3_:SharedObjectCacheObj = null;
         if(this._waitList.length > 0)
         {
            _loc1_ = this._waitList[0];
            _loc2_ = _loc1_.url;
            _loc3_ = ShareObjectByteCache.getCacheByteArry(_loc2_);
            if(_loc3_)
            {
               this.onComplete(_loc2_,_loc3_.nativeObj as ByteArray);
            }
            else
            {
               ByteArrayLoader.load(_loc2_,this.onLoadComplete,this.onIOError,QueueLoader.STANDARD);
            }
         }
         else
         {
            this._isLoading = false;
         }
      }
      
      private function onLoadComplete(param1:String, param2:ByteArray) : void
      {
         ShareObjectByteCache.refreshSoCache(param1,ByteArrayUtil.clone(param2));
         this.onComplete(param1,param2);
      }
      
      private function onComplete(param1:String, param2:ByteArray) : void
      {
         param2.position = 0;
         var _loc3_:Loader = new Loader();
         this._loaderSet.add(_loc3_);
         var _loc4_:Function = Delegate.create(this.onExportResLoader,param1);
         this._funcHash.add(param1,_loc4_);
         _loc3_.contentLoaderInfo.addEventListener(Event.COMPLETE,_loc4_);
         this._errorHash.add(param1,Delegate.create(this.onLoadResIOError,param1,param2));
         _loc3_.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this._errorHash.getValue(param1));
         _loc3_.loadBytes(param2);
      }
      
      private function onLoadResIOError(param1:IOErrorEvent, param2:String, param3:ByteArray) : void
      {
         var _loc6_:ActionSpngLoaderInfo = null;
         var _loc7_:Function = null;
         var _loc4_:int = int(this._waitList.length);
         var _loc5_:* = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = this._waitList[_loc5_];
            if(_loc6_ != null && _loc6_.url == param2)
            {
               this._waitList.splice(_loc5_,1);
               _loc5_--;
               for each(_loc7_ in _loc6_.errors)
               {
                  if(_loc7_ != null)
                  {
                     _loc7_(param2);
                  }
               }
               _loc6_.events = null;
               _loc6_.errors = null;
               break;
            }
            _loc5_++;
         }
         this.nextLoad();
      }
      
      private function onExportResLoader(param1:Event, param2:String) : void
      {
         var _loc8_:ActionSpngLoaderInfo = null;
         var _loc9_:ActionSpngInfo = null;
         var _loc10_:Function = null;
         var _loc3_:LoaderInfo = param1.target as LoaderInfo;
         this._loaderSet.remove(_loc3_.loader);
         var _loc4_:Function = this._funcHash.remove(param2);
         if(_loc4_ != null)
         {
            _loc3_.removeEventListener(Event.COMPLETE,_loc4_);
            _loc3_.removeEventListener(IOErrorEvent.IO_ERROR,this._errorHash.remove(param2));
         }
         var _loc5_:int = int(this._waitList.length);
         var _loc6_:* = 0;
         while(_loc6_ < _loc5_)
         {
            _loc8_ = this._waitList[_loc6_];
            if(_loc8_ != null && _loc8_.url == param2)
            {
               this._waitList.splice(_loc6_,1);
               _loc6_--;
               _loc9_ = this.getCacheByUrl(param2);
               if(_loc9_ == null)
               {
                  _loc9_ = new ActionSpngInfo();
                  _loc9_.url = param2;
                  _loc9_.itemID = _loc8_.id;
                  _loc9_.actionArr = _loc8_.actionArr;
                  this.addCache(_loc9_);
                  _loc9_.bmpMap = SheetUtil.makeSheetMap(_loc3_.applicationDomain);
               }
               for each(_loc10_ in _loc8_.events)
               {
                  if(_loc10_ != null)
                  {
                     _loc10_(_loc9_);
                  }
               }
               _loc8_.events = null;
               _loc8_.errors = null;
               break;
            }
            _loc6_++;
         }
         var _loc7_:Loader = _loc3_.loader;
         _loc7_.unload();
         _loc7_ = null;
         _loc3_ = null;
         param1 = null;
         this.nextLoad();
      }
      
      private function addCache(param1:ActionSpngInfo) : void
      {
         var _loc3_:int = 0;
         var _loc4_:SpngInfo = null;
         var _loc2_:int = int(this._cacheList.length);
         if(_loc2_ > MAX)
         {
            _loc3_ = 0;
            while(_loc3_ < this._cacheList.length)
            {
               _loc4_ = this._cacheList[_loc3_];
               if((Boolean(_loc4_)) && _loc4_.count == 0)
               {
                  this._cacheList.splice(_loc3_,1);
                  _loc4_.dispose();
                  _loc4_ = null;
                  break;
               }
               _loc3_++;
            }
         }
         this._cacheList.push(param1);
      }
      
      private function onIOError(param1:String) : void
      {
         var _loc4_:CacheLoaderInfo = null;
         var _loc5_:Function = null;
         var _loc2_:int = int(this._waitList.length);
         var _loc3_:* = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._waitList[_loc3_];
            if(_loc4_)
            {
               if(_loc4_.url == param1)
               {
                  this._waitList.splice(_loc3_,1);
                  _loc3_--;
                  for each(_loc5_ in _loc4_.errors)
                  {
                     if(_loc5_ != null)
                     {
                        _loc5_(param1);
                     }
                  }
                  _loc4_.events = null;
                  _loc4_.errors = null;
               }
            }
            _loc3_++;
         }
         this.nextLoad();
      }
      
      private function hasUrlCache(param1:String) : Boolean
      {
         var _loc2_:ActionSpngInfo = null;
         for each(_loc2_ in this._cacheList)
         {
            if(_loc2_.url == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function cancelByUrl(param1:String, param2:Function) : void
      {
         var _loc4_:CacheLoaderInfo = null;
         var _loc6_:int = 0;
         var _loc3_:int = int(this._waitList.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc4_ = this._waitList[_loc5_];
            if(_loc4_.url == param1)
            {
               _loc6_ = 0;
               while(_loc6_ < _loc4_.events.length)
               {
                  if(_loc4_.events[_loc6_] == param2)
                  {
                     _loc4_.events.splice(_loc6_,1);
                     break;
                  }
                  _loc6_++;
               }
               if(_loc4_.events.length <= 0)
               {
                  this._waitList.splice(_loc5_,1);
               }
               break;
            }
            _loc5_++;
         }
         if(this._waitList.length <= 0)
         {
            this._isLoading = false;
         }
      }
      
      public function clearAllCache() : void
      {
         var _loc3_:SpngInfo = null;
         this.clearWaitList();
         var _loc1_:int = int(this._cacheList.length);
         var _loc2_:* = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this._cacheList[_loc2_];
            if(Boolean(_loc3_) && _loc3_.count == 0)
            {
               this._cacheList.splice(_loc2_,1);
               _loc2_--;
               _loc3_.dispose();
               _loc3_ = null;
            }
            _loc2_++;
         }
      }
      
      public function clearNpcWithIds(param1:Array) : void
      {
         var _loc5_:ActionSpngInfo = null;
         this.clearWaitList();
         var _loc2_:int = int(this._cacheList.length);
         var _loc3_:Array = this.getResIdArr(param1);
         var _loc4_:* = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = this._cacheList[_loc4_];
            if(_loc5_)
            {
               if(_loc5_.count == 0)
               {
                  if(_loc3_.indexOf(_loc5_.itemID) != -1)
                  {
                     this._cacheList.splice(_loc4_,1);
                     _loc4_--;
                     _loc5_.dispose();
                     _loc5_ = null;
                  }
               }
            }
            _loc4_++;
         }
      }
      
      public function clearFightCache() : void
      {
         var _loc5_:SingleEquipInfo = null;
         var _loc7_:Array = null;
         var _loc8_:ActionSpngInfo = null;
         var _loc9_:ActionInfo = null;
         var _loc10_:uint = 0;
         this.clearWaitList();
         var _loc1_:int = int(this._cacheList.length);
         if(_loc1_ == 0)
         {
            return;
         }
         var _loc2_:Vector.<SingleEquipInfo> = MainManager.actorInfo.fashionClothes;
         var _loc3_:HashMap = EquipPart.getDefFashionItems(MainManager.roleType,MainManager.actorInfo.defEquipType);
         var _loc4_:Array = [];
         for each(_loc5_ in _loc2_)
         {
            _loc4_.push(ItemXMLInfo.getResID(_loc5_.itemID));
         }
         if(_loc3_)
         {
            _loc7_ = this.getResIdArr(_loc3_.getValues());
            _loc4_ = _loc4_.concat(_loc7_);
         }
         var _loc6_:* = 0;
         while(_loc6_ < this._cacheList.length)
         {
            _loc8_ = this._cacheList[_loc6_];
            if(_loc8_ == null)
            {
               this._cacheList.splice(_loc6_,1);
               _loc6_--;
            }
            else if(_loc8_.url.indexOf("item") != -1)
            {
               if(_loc8_.count == 0)
               {
                  if(_loc4_.indexOf(_loc8_.itemID) == -1 || this.defResItems.indexOf(_loc8_.itemID) == -1)
                  {
                     this._cacheList.splice(_loc6_,1);
                     _loc6_--;
                     _loc8_.dispose();
                     _loc8_ = null;
                  }
                  else if(Boolean(_loc8_.actionArr) && _loc8_.actionArr.length > 0)
                  {
                     _loc9_ = ActionXMLInfo.getInfo(_loc8_.actionArr[0]);
                     if(_loc9_)
                     {
                        _loc10_ = _loc9_.type;
                        if(_loc10_ == ActionType.SPECIAL || _loc10_ == ActionType.NONE)
                        {
                           this._cacheList.splice(_loc6_,1);
                           _loc6_--;
                           _loc8_.dispose();
                           _loc8_ = null;
                        }
                     }
                     else
                     {
                        this._cacheList.splice(_loc6_,1);
                        _loc6_--;
                        _loc8_.dispose();
                        _loc8_ = null;
                     }
                  }
               }
            }
            else if(_loc8_.url.indexOf("role") != -1 || _loc8_.url.indexOf("buff") != -1)
            {
               this._cacheList.splice(_loc6_,1);
               _loc6_--;
               _loc8_.dispose();
               _loc8_ = null;
            }
            _loc6_++;
         }
      }
      
      public function clearCityCache() : void
      {
         this.clearWaitList();
         this.outClear(this.getKeepItems());
      }
      
      private function outClear(param1:Array) : void
      {
         var _loc5_:ActionSpngInfo = null;
         var _loc2_:Array = param1;
         var _loc3_:int = int(this._cacheList.length);
         if(_loc3_ == 0)
         {
            return;
         }
         var _loc4_:* = 0;
         while(_loc4_ < this._cacheList.length)
         {
            _loc5_ = this._cacheList[_loc4_];
            if((Boolean(_loc5_)) && _loc5_.count == 0)
            {
               if(_loc5_.url.indexOf("item") != -1)
               {
                  if(_loc2_.indexOf(_loc5_.itemID) == -1)
                  {
                     this._cacheList.splice(_loc4_,1);
                     _loc4_--;
                     _loc5_.dispose();
                     _loc5_ = null;
                  }
               }
               else
               {
                  this._cacheList.splice(_loc4_,1);
                  _loc4_--;
                  _loc5_.dispose();
                  _loc5_ = null;
               }
            }
            _loc4_++;
         }
      }
      
      private function getResIdArr(param1:Array) : Array
      {
         var _loc5_:* = undefined;
         var _loc6_:uint = 0;
         var _loc2_:Array = new Array();
         var _loc3_:uint = param1.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1[_loc4_];
            if(_loc5_ is uint && _loc5_ > 0)
            {
               _loc2_.push(ItemXMLInfo.getResID(_loc5_));
            }
            else if(_loc5_ is Array)
            {
               for each(_loc6_ in _loc5_)
               {
                  if(_loc6_ != 0)
                  {
                     _loc2_.push(ItemXMLInfo.getResID(_loc6_));
                  }
               }
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      private function clearWaitList() : void
      {
         var _loc3_:CacheLoaderInfo = null;
         var _loc1_:Array = this.getKeepItems();
         var _loc2_:* = 0;
         while(_loc2_ < this._waitList.length)
         {
            _loc3_ = this._waitList[_loc2_];
            if(_loc3_ == null || _loc1_.indexOf(_loc3_.id) == -1)
            {
               if(_loc3_)
               {
                  ByteArrayLoader.cancel(_loc3_.url,this.onLoadComplete);
                  _loc3_ = null;
               }
               this._waitList.splice(_loc2_,1);
               _loc2_--;
            }
            _loc2_++;
         }
         if(this._waitList.length == 0)
         {
            this._isLoading = false;
         }
      }
      
      private function getUrlItemID(param1:String) : uint
      {
         var _loc2_:String = param1.split("?")[0];
         var _loc3_:Array = _loc2_.split("/");
         var _loc4_:uint = _loc3_.length;
         var _loc5_:String = _loc3_[_loc4_ - 1];
         var _loc6_:String = _loc5_.split(".")[0];
         var _loc7_:RegExp = /\D/g;
         if(_loc7_.test(_loc6_))
         {
            return 0;
         }
         return uint(_loc6_);
      }
      
      private function getUrlActionID(param1:String) : uint
      {
         var _loc2_:String = param1.split("?")[0];
         var _loc3_:Array = _loc2_.split("/");
         var _loc4_:uint = _loc3_.length;
         var _loc5_:String = _loc3_[_loc4_ - 2];
         var _loc6_:RegExp = /\D/g;
         if(_loc6_.test(_loc5_))
         {
            return 0;
         }
         return uint(_loc5_);
      }
      
      private function getKeepItems() : Array
      {
         var _loc3_:SingleEquipInfo = null;
         var _loc1_:Vector.<SingleEquipInfo> = MainManager.actorInfo.fashionClothes;
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            _loc2_.push(ItemXMLInfo.getResID(_loc3_.itemID));
         }
         return _loc2_.concat(this.defResItems);
      }
   }
}

