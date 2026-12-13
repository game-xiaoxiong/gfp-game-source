package com.gfp.core.manager
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.ModuleLevelLimitXMLInfo;
   import com.gfp.core.controller.FocusKeyController;
   import com.gfp.core.events.GfpEvent;
   import com.gfp.core.info.ModuleLevelLimitInfo;
   import com.gfp.core.model.AppModel;
   import com.gfp.core.ui.events.UIEvent;
   import com.gfp.core.utils.PanelType;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import org.taomee.ds.HashMap;
   
   public class ModuleManager
   {
      
      private static var _moduleMap:HashMap = new HashMap();
      
      public static var event:EventDispatcher = new EventDispatcher();
      
      public function ModuleManager()
      {
         super();
      }
      
      public static function initEscKey() : void
      {
         FocusKeyController.addFocusKeyListener(27,onEscExit);
      }
      
      private static function onEscExit(param1:Event) : void
      {
         var model:AppModel = null;
         var app:AppModel = null;
         var e:Event = param1;
         var models:Array = _moduleMap.getValues();
         var i:int = 0;
         while(i < models.length)
         {
            model = models[i];
            if(!model.isEsc)
            {
               models.splice(i,1);
               i--;
            }
            i++;
         }
         models.sort(function(param1:AppModel, param2:AppModel):int
         {
            if(param1.depth < param2.depth)
            {
               return -1;
            }
            if(param1.depth > param2.depth)
            {
               return 1;
            }
            return 0;
         });
         if(models.length > 0)
         {
            app = models[models.length - 1];
            if(app.state == PanelType.SHOW)
            {
               destroy(app.url);
            }
         }
      }
      
      public static function getModule(param1:String, param2:String) : AppModel
      {
         var _loc3_:AppModel = _moduleMap.getValue(param1);
         if(_loc3_)
         {
            return _loc3_;
         }
         _loc3_ = new AppModel(param1,param2);
         _loc3_.depth = _moduleMap.getKeys().length;
         _moduleMap.add(param1,_loc3_);
         return _loc3_;
      }
      
      public static function turnModule(param1:String, param2:String, param3:Object = null) : void
      {
         var _loc4_:ModuleLevelLimitInfo = ModuleLevelLimitXMLInfo.getValue(param1);
         if(_loc4_)
         {
            if(_loc4_.turnValue == 2)
            {
               if(_loc4_.level > MainManager.actorInfo.lv)
               {
                  if(Boolean(_loc4_.alert) && _loc4_.alert.length > 0)
                  {
                     AlertManager.showSimpleAlarm(_loc4_.alert);
                  }
                  return;
               }
            }
            else if(_loc4_.isTurnBack)
            {
               if(MainManager.actorInfo.isTurnBack == false || _loc4_.level > MainManager.actorInfo.lv)
               {
                  if(Boolean(_loc4_.alert) && _loc4_.alert.length > 0)
                  {
                     AlertManager.showSimpleAlarm(_loc4_.alert);
                  }
                  return;
               }
            }
            else if(MainManager.actorInfo.isTurnBack == false && _loc4_.level > MainManager.actorInfo.lv)
            {
               if(Boolean(_loc4_.alert) && _loc4_.alert.length > 0)
               {
                  AlertManager.showSimpleAlarm(_loc4_.alert);
               }
               return;
            }
         }
         if(FunctionManager.checkDisabled(param1))
         {
            return;
         }
         var _loc5_:AppModel = _moduleMap.getValue(param1);
         if(_loc5_)
         {
            if(_loc5_.hasParent && _loc5_.toggle)
            {
               _loc5_.hide();
            }
            else
            {
               if(param3 != null)
               {
                  _loc5_.init(param3);
               }
               _loc5_.show();
            }
            return;
         }
         _loc5_ = new AppModel(param1,param2);
         _loc5_.depth = _moduleMap.getKeys().length;
         _moduleMap.add(param1,_loc5_);
         _loc5_.setup();
         if(param3 != null)
         {
            _loc5_.init(param3);
         }
         _loc5_.show();
         _loc5_.addEventListener(GfpEvent.DESTROY,onModuleDestroy);
         _loc5_.addEventListener(GfpEvent.HIDE,onModuleHide);
         event.dispatchEvent(new UIEvent(UIEvent.OPEN_MODULE,param1));
      }
      
      private static function onModuleDestroy(param1:GfpEvent) : void
      {
         (param1.currentTarget as IEventDispatcher).removeEventListener(GfpEvent.DESTROY,onModuleDestroy);
         (param1.currentTarget as IEventDispatcher).removeEventListener(GfpEvent.HIDE,onModuleHide);
         event.dispatchEvent(new UIEvent(UIEvent.CLOSE_MODULE,(param1.currentTarget as AppModel).url));
      }
      
      private static function onModuleHide(param1:Event) : void
      {
         event.dispatchEvent(new UIEvent(UIEvent.CLOSE_MODULE,(param1.currentTarget as AppModel).url));
      }
      
      public static function turnAppModule(param1:String, param2:String = "正在加载...", param3:Object = null) : void
      {
         // OFFLINE-PATCH(里程碑5)：屏蔽「章节完成」面板（离线环境该真实客户端模块加载即崩溃，任务链无需它）
         if(param1 != null && param1.indexOf("RookieChapterTask") == 0)
         {
            try
            {
               flash.external.ExternalInterface.call("__diag","MODULEBLOCK skip " + param1);
            }
            catch(e:*)
            {
            }
            return;
         }
         turnModule(ClientConfig.getAppModule(param1),param2,param3);
      }
      
      public static function turnGameModule(param1:String, param2:String, param3:Object = null) : void
      {
         turnModule(ClientConfig.getGameModule(param1),param2,param3);
      }
      
      public static function showModule(param1:String, param2:String, param3:Object = null) : void
      {
         var _loc4_:AppModel = _moduleMap.getValue(param1);
         if(_loc4_)
         {
            if(param3)
            {
               _loc4_.init(param3);
            }
            _loc4_.show();
            return;
         }
         _loc4_ = new AppModel(param1,param2);
         _loc4_.depth = _moduleMap.getKeys().length;
         _moduleMap.add(param1,_loc4_);
         _loc4_.setup();
         if(param3 != null)
         {
            _loc4_.init(param3);
         }
         _loc4_.show();
      }
      
      public static function hideModule(param1:String) : void
      {
         var _loc2_:AppModel = _moduleMap.getValue(param1);
         if(_loc2_)
         {
            _loc2_.hide();
         }
      }
      
      public static function hasModule(param1:String) : Boolean
      {
         return _moduleMap.containsKey(param1);
      }
      
      public static function remove(param1:String) : void
      {
         _moduleMap.remove(param1);
      }
      
      public static function destroy(param1:String) : void
      {
         var _loc2_:AppModel = _moduleMap.remove(param1);
         if(_loc2_)
         {
            _loc2_.destroy();
            _loc2_ = null;
         }
      }
      
      public static function closeAllModule() : void
      {
         var _loc2_:AppModel = null;
         var _loc1_:Array = _moduleMap.getValues();
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_)
            {
               if(_loc2_.hasParent)
               {
                  _loc2_.hide();
               }
            }
         }
      }
      
      public static function destoryAllModule() : void
      {
         var _loc2_:AppModel = null;
         var _loc1_:Array = _moduleMap.getValues();
         for each(_loc2_ in _loc1_)
         {
            if(_loc2_)
            {
               if(_loc2_.hasParent)
               {
                  _loc2_.destroy();
               }
            }
         }
      }
      
      public static function getShowModuleCount() : int
      {
         var _loc3_:AppModel = null;
         var _loc1_:int = 0;
         var _loc2_:Array = _moduleMap.getValues();
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_)
            {
               if(_loc3_.hasParent)
               {
                  _loc1_++;
               }
            }
         }
         return _loc1_;
      }
   }
}

