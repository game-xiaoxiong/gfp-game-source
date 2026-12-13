package com.gfp.core.manager
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.MapEvent;
   import com.gfp.core.events.UILoadEvent;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.model.MapModel;
   import com.gfp.core.ui.UILoader;
   import com.gfp.core.ui.loading.LoadingType;
   import flash.display.DisplayObject;
   import flash.events.IOErrorEvent;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import org.taomee.ds.HashMap;
   import org.taomee.utils.AlignType;
   import org.taomee.utils.DisplayUtil;
   
   public class WeatherManager
   {
      
      private static var _loader:UILoader;
      
      private static var _wetherMap:HashMap = new HashMap();
      
      private static var _timeMap:HashMap = new HashMap();
      
      private static var _currentWeathers:Array = [];
      
      setup();
      
      public function WeatherManager()
      {
         super();
      }
      
      public static function setup() : void
      {
         MapManager.addEventListener(MapEvent.MAP_SWITCH_COMPLETE,onMapSwitchComplete);
         MapManager.addEventListener(MapEvent.MAP_DESTROY,onMapDestroy);
      }
      
      public static function open(param1:String, param2:uint = 0) : void
      {
         var id:int = 0;
         var name:String = param1;
         var time:uint = param2;
         var url:String = ClientConfig.getWeather(name);
         if(_wetherMap.getValue(url) != null)
         {
            showItem(_wetherMap.getValue(url),url);
            return;
         }
         _loader = new UILoader(url,LayerManager.stage,LoadingType.TITLE_AND_PERCENT,"正在初始化...");
         _loader.closeEnabled = false;
         _loader.addEventListener(UILoadEvent.COMPLETE,onLoadComplete);
         _loader.addEventListener(IOErrorEvent.IO_ERROR,onIOErrorHandler);
         _loader.load();
         if(time != 0)
         {
            id = int(setTimeout(function():void
            {
               clearTimeout(int(_timeMap.remove(name)));
               destroy(name);
            },time * 1000));
            _timeMap.add(name,id);
         }
      }
      
      public static function hide(param1:String) : void
      {
         var _loc2_:String = ClientConfig.getWeather(param1);
         var _loc3_:DisplayObject = _wetherMap.getValue(_loc2_);
         if(_loc3_)
         {
            DisplayUtil.removeForParent(_loc3_);
         }
      }
      
      public static function destroy(param1:String) : void
      {
         var _loc2_:String = ClientConfig.getWeather(param1);
         var _loc3_:DisplayObject = _wetherMap.remove(_loc2_);
         if(_loc3_)
         {
            DisplayUtil.removeForParent(_loc3_);
            _loc3_ = null;
         }
         var _loc4_:int = _currentWeathers.indexOf(_loc2_);
         if(_loc4_ != -1)
         {
            _currentWeathers.splice(_loc4_,1);
         }
      }
      
      public static function hasWeatherOpen() : Boolean
      {
         var result:Boolean = false;
         _wetherMap.eachValue(function(param1:DisplayObject):void
         {
            if(DisplayUtil.hasParent(param1))
            {
               result = true;
            }
         });
         return result;
      }
      
      public static function HideAllWeather() : void
      {
         _wetherMap.eachValue(function(param1:DisplayObject):void
         {
            if(DisplayUtil.hasParent(param1))
            {
               DisplayUtil.removeForParent(param1);
            }
         });
      }
      
      public static function openAllWeather() : void
      {
         var _loc1_:String = null;
         var _loc2_:DisplayObject = null;
         for each(_loc1_ in _currentWeathers)
         {
            _loc2_ = _wetherMap.getValue(_loc1_) as DisplayObject;
            if(_loc2_)
            {
               LayerManager.topLevel.addChild(_loc2_);
               DisplayUtil.align(_loc2_,null,AlignType.MIDDLE_CENTER);
            }
         }
      }
      
      public static function destroyAllWeather() : void
      {
         _wetherMap.eachValue(function(param1:DisplayObject):void
         {
            DisplayUtil.removeForParent(param1);
            param1 = null;
         });
         _wetherMap.clear();
         _currentWeathers = [];
      }
      
      private static function onLoadComplete(param1:UILoadEvent) : void
      {
         var _loc2_:DisplayObject = param1.uiloader.content as DisplayObject;
         _wetherMap.add(param1.uiloader.url,_loc2_);
         showItem(_loc2_,param1.uiloader.url);
      }
      
      private static function showItem(param1:DisplayObject, param2:String = "") : void
      {
         if(param1)
         {
            LayerManager.topLevel.addChild(param1);
            DisplayUtil.align(param1,null,AlignType.MIDDLE_CENTER);
            if(_currentWeathers.indexOf(param2) == -1)
            {
               _currentWeathers.push(param2);
            }
         }
      }
      
      private static function onMapSwitchComplete(param1:MapEvent) : void
      {
         if(MapManager.curMapIsFightMap() || MapManager.curMapIsTradMap())
         {
            HideAllWeather();
         }
      }
      
      private static function onMapDestroy(param1:MapEvent) : void
      {
         var _loc2_:MapModel = param1.mapModel;
         var _loc3_:uint = _loc2_.info.id;
         var _loc4_:uint = uint(_loc2_.info.mapType);
         if(_loc4_ == MapType.PVE || _loc4_ == MapType.PVP || _loc4_ == MapType.TRADE)
         {
            openAllWeather();
         }
      }
      
      private static function onIOErrorHandler(param1:IOErrorEvent) : void
      {
         _loader.loading.hide();
      }
      
      public static function clearCurrentWeatherList() : void
      {
         _currentWeathers = [];
      }
   }
}

