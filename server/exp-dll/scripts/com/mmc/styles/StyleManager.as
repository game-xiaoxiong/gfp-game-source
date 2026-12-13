package com.mmc.styles
{
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getQualifiedSuperclassName;
   
   public class StyleManager
   {
      
      private static var _instance:StyleManager;
      
      private static const topClassName:String = "com.mmc.Component";
      
      private var _defaultSelectors:Object;
      
      private var _moduleSelectors:Object;
      
      private var _userSelectors:Object;
      
      private var _selectorsMap:Dictionary;
      
      public function StyleManager()
      {
         super();
         this._defaultSelectors = new Object();
         this._moduleSelectors = new Object();
         this._userSelectors = new Object();
         this._selectorsMap = new Dictionary(true);
      }
      
      private static function get instance() : StyleManager
      {
         if(_instance == null)
         {
            _instance = new StyleManager();
         }
         return _instance;
      }
      
      public static function registerInstance(param1:IStyleClient) : void
      {
         instance.registerInstance(param1);
      }
      
      public static function registerInstanceForSelector(param1:String, param2:IStyleClient) : void
      {
         instance.registerInstanceForSelector(param1,param2);
      }
      
      public static function unregisterInstance(param1:IStyleClient) : void
      {
         instance.unregisterInstance(param1);
      }
      
      public static function addStyleDeclaration(param1:String, param2:CSSStyleDeclaration) : Boolean
      {
         return instance.addStyleDeclaration(param1,param2);
      }
      
      public static function setStyleDeclaration(param1:String, param2:CSSStyleDeclaration, param3:Boolean = true) : void
      {
         instance.setStyleDeclaration(param1,param2,param3);
      }
      
      public static function setStyle(param1:String, param2:String, param3:*, param4:Boolean = true) : void
      {
         instance.setStyle(param1,param2,param3,param4);
      }
      
      public static function getStyleDeclaration(param1:String) : CSSStyleDeclaration
      {
         return instance.getStyleDeclaration(param1);
      }
      
      public static function getStyle(param1:String, param2:String) : *
      {
         return instance.getStyle(param1,param2);
      }
      
      public static function getDefaultStyle(param1:String, param2:String) : *
      {
         return instance.getDefaultStyle(param1,param2);
      }
      
      public static function hasStyle(param1:String, param2:String) : Boolean
      {
         return instance.hasStyle(param1,param2);
      }
      
      public static function hasSelector(param1:String) : Boolean
      {
         return instance.hasSelector(param1);
      }
      
      public static function clearSelector(param1:String, param2:Boolean = true) : void
      {
         instance.clearSelector(param1,param2);
      }
      
      public static function clearStyle(param1:String, param2:String, param3:Boolean = true) : void
      {
         instance.clearStyle(param1,param2,param3);
      }
      
      public static function isValidityStyle(param1:String, param2:String) : Boolean
      {
         return instance.isValidityStyle(param1,param2);
      }
      
      public static function filterNullityStyle(param1:String, param2:CSSStyleDeclaration) : CSSStyleDeclaration
      {
         return instance.filterNullityStyle(param1,param2);
      }
      
      public static function mergeStyleDeclarations(... rest) : CSSStyleDeclaration
      {
         var styleDeclaration:CSSStyleDeclaration = null;
         var list:Array = rest;
         styleDeclaration = new CSSStyleDeclaration();
         list.forEach(function(param1:CSSStyleDeclaration, param2:int, param3:Array):void
         {
            var item:CSSStyleDeclaration = param1;
            var index:int = param2;
            var array:Array = param3;
            if(item)
            {
               item.forEach(function(param1:String, param2:*):void
               {
                  if(!styleDeclaration.hasStyle(param1))
                  {
                     styleDeclaration.setStyle(param1,param2);
                  }
               });
            }
         });
         return styleDeclaration;
      }
      
      private function registerInstance(param1:IStyleClient) : void
      {
         var className:String;
         var superSelector:String = null;
         var index:int = 0;
         var sc:IStyleClient = param1;
         var selector:String = sc.className;
         if(selector == null && selector == "")
         {
            return;
         }
         if(this._selectorsMap[selector] == null)
         {
            this._selectorsMap[selector] = new Dictionary(true);
         }
         this._selectorsMap[selector][sc] = true;
         if(selector in this._defaultSelectors)
         {
            sc.styleChanged();
            return;
         }
         className = getQualifiedClassName(sc);
         while(className != null && className != "" && className != topClassName)
         {
            try
            {
               className = getQualifiedSuperclassName(getDefinitionByName(className));
               index = className.indexOf("::");
               if(index != -1)
               {
                  superSelector = className.substr(index + 2);
               }
               else
               {
                  superSelector = className;
               }
               if(superSelector in this._defaultSelectors)
               {
                  this._defaultSelectors[selector] = this._defaultSelectors[superSelector];
                  className = null;
                  break;
               }
            }
            catch(e:ReferenceError)
            {
               className = null;
               break;
            }
         }
         sc.styleChanged();
      }
      
      private function registerInstanceForSelector(param1:String, param2:IStyleClient) : void
      {
         if(param1 == null && param1 == "")
         {
            return;
         }
         if(!(param1 in this._defaultSelectors))
         {
            this.registerInstance(param2);
            return;
         }
         if(this._selectorsMap[param1] == null)
         {
            this._selectorsMap[param1] = new Dictionary(true);
         }
         this._selectorsMap[param1][param2] = true;
         param2.styleChanged();
      }
      
      private function unregisterInstance(param1:IStyleClient) : void
      {
         var _loc2_:String = param1.className;
         if(_loc2_ == null && _loc2_ == "")
         {
            return;
         }
         var _loc3_:Dictionary = this._selectorsMap[_loc2_];
         if(_loc3_)
         {
            if(param1 in _loc3_)
            {
               delete _loc3_[param1];
            }
         }
      }
      
      private function addStyleDeclaration(param1:String, param2:CSSStyleDeclaration) : Boolean
      {
         if(!(param1 in this._defaultSelectors))
         {
            this._defaultSelectors[param1] = param2;
            return true;
         }
         return false;
      }
      
      private function setStyleDeclaration(param1:String, param2:CSSStyleDeclaration, param3:Boolean = true) : void
      {
         if(param1 == null && param1 == "")
         {
            return;
         }
         param2 = this.filterNullityStyle(param1,param2);
         this._userSelectors[param1] = param2;
         if(param1 == SelectorConstraints.global)
         {
            this.invalidateGlobalStyleClient(param2.styleNames,param3);
         }
         else if(param3)
         {
            this.invalidateSelectorStyleClient(param1);
         }
      }
      
      private function setStyle(param1:String, param2:String, param3:*, param4:Boolean = true) : void
      {
         var _loc5_:CSSStyleDeclaration = null;
         if(!this.hasSelector(param1))
         {
            return;
         }
         if(!this.isValidityStyle(param1,param2))
         {
            return;
         }
         if(param1 in this._userSelectors)
         {
            _loc5_ = this._userSelectors[param1];
         }
         else
         {
            _loc5_ = new CSSStyleDeclaration();
         }
         _loc5_.setStyle(param2,param3);
         this._userSelectors[param1] = _loc5_;
         if(param1 == SelectorConstraints.global)
         {
            this.invalidateGlobalStyleClient([param2],param4);
         }
         else if(param4)
         {
            this.invalidateSelectorStyleClient(param1,param2);
         }
      }
      
      private function getStyleDeclaration(param1:String) : CSSStyleDeclaration
      {
         if(!this.hasSelector(param1))
         {
            return null;
         }
         var _loc2_:CSSStyleDeclaration = new CSSStyleDeclaration();
         var _loc3_:CSSStyleDeclaration = new CSSStyleDeclaration();
         if(SelectorConstraints.global in this._userSelectors)
         {
            _loc2_ = this.filterNullityStyle(param1,this._userSelectors[SelectorConstraints.global]);
         }
         if(SelectorConstraints.global in this._moduleSelectors)
         {
            _loc3_ = this.filterNullityStyle(param1,this._moduleSelectors[SelectorConstraints.global]);
         }
         return StyleManager.mergeStyleDeclarations(this._userSelectors[param1],_loc2_,this._moduleSelectors[param1],_loc3_,this._defaultSelectors[param1]);
      }
      
      private function getStyle(param1:String, param2:String) : *
      {
         var _loc3_:CSSStyleDeclaration = null;
         if(param1 == null && param1 == "")
         {
            return null;
         }
         if(param1 in this._userSelectors)
         {
            _loc3_ = this._userSelectors[param1];
            if(_loc3_)
            {
               if(_loc3_.hasStyle(param2))
               {
                  return _loc3_.getStyle(param2);
               }
            }
         }
         if(SelectorConstraints.global in this._userSelectors)
         {
            _loc3_ = this._userSelectors[SelectorConstraints.global];
            if(_loc3_)
            {
               if(_loc3_.hasStyle(param2))
               {
                  return _loc3_.getStyle(param2);
               }
            }
         }
         if(param1 in this._moduleSelectors)
         {
            _loc3_ = this._moduleSelectors[param1];
            if(_loc3_)
            {
               if(_loc3_.hasStyle(param2))
               {
                  return _loc3_.getStyle(param2);
               }
            }
         }
         if(SelectorConstraints.global in this._moduleSelectors)
         {
            _loc3_ = this._moduleSelectors[SelectorConstraints.global];
            if(_loc3_)
            {
               if(_loc3_.hasStyle(param2))
               {
                  return _loc3_.getStyle(param2);
               }
            }
         }
         if(param1 in this._defaultSelectors)
         {
            _loc3_ = this._defaultSelectors[param1];
            if(_loc3_)
            {
               if(_loc3_.hasStyle(param2))
               {
                  return _loc3_.getStyle(param2);
               }
            }
         }
         return null;
      }
      
      private function getDefaultStyle(param1:String, param2:String) : *
      {
         var _loc3_:CSSStyleDeclaration = null;
         if(param1 == null && param1 == "")
         {
            return null;
         }
         if(param1 in this._defaultSelectors)
         {
            _loc3_ = this._defaultSelectors[param1];
            if(_loc3_)
            {
               if(_loc3_.hasStyle(param2))
               {
                  return _loc3_.getStyle(param2);
               }
            }
         }
         return null;
      }
      
      private function hasStyle(param1:String, param2:String) : Boolean
      {
         var _loc3_:CSSStyleDeclaration = null;
         if(param1 == null && param1 == "")
         {
            return false;
         }
         if(param2 == null && param2 == "")
         {
            return false;
         }
         if(param1 in this._defaultSelectors)
         {
            _loc3_ = this._defaultSelectors[param1];
         }
         else if(param1 in this._moduleSelectors)
         {
            _loc3_ = this._moduleSelectors[param1];
         }
         else if(param1 in this._userSelectors)
         {
            _loc3_ = this._userSelectors[param1];
         }
         if(_loc3_)
         {
            return _loc3_.hasStyle(param2);
         }
         return false;
      }
      
      private function hasSelector(param1:String) : Boolean
      {
         if(param1 == null && param1 == "")
         {
            return false;
         }
         if(param1 in this._defaultSelectors)
         {
            return true;
         }
         if(param1 in this._moduleSelectors)
         {
            return true;
         }
         if(param1 in this._userSelectors)
         {
            return true;
         }
         return false;
      }
      
      private function clearSelector(param1:String, param2:Boolean = true) : void
      {
         var _loc3_:CSSStyleDeclaration = null;
         if(param1 in this._userSelectors)
         {
            _loc3_ = this._userSelectors[param1];
            delete this._userSelectors[param1];
            if(param1 == SelectorConstraints.global)
            {
               this.invalidateGlobalStyleClient(_loc3_.styleNames,param2);
            }
            else if(param2)
            {
               this.invalidateSelectorStyleClient(param1);
            }
         }
      }
      
      private function clearStyle(param1:String, param2:String, param3:Boolean = true) : void
      {
         var _loc4_:CSSStyleDeclaration = null;
         if(param1 in this._userSelectors)
         {
            _loc4_ = this._userSelectors[param1];
            _loc4_.clearStyle(param2);
            if(_loc4_.length == 0)
            {
               delete this._userSelectors[param1];
            }
            if(param1 == SelectorConstraints.global)
            {
               this.invalidateGlobalStyleClient([param2],param3);
            }
            else if(param3)
            {
               this.invalidateSelectorStyleClient(param1,param2);
            }
         }
      }
      
      private function isValidityStyle(param1:String, param2:String) : Boolean
      {
         var _loc3_:CSSStyleDeclaration = null;
         if(param1 == null && param1 == "")
         {
            return false;
         }
         if(param2 == null && param2 == "")
         {
            return false;
         }
         if(param1 in this._defaultSelectors)
         {
            _loc3_ = this._defaultSelectors[param1];
            if(_loc3_)
            {
               return _loc3_.hasStyle(param2);
            }
            return false;
         }
         return true;
      }
      
      private function filterNullityStyle(param1:String, param2:CSSStyleDeclaration) : CSSStyleDeclaration
      {
         var nsd:CSSStyleDeclaration = null;
         var vsd:CSSStyleDeclaration = null;
         var selector:String = param1;
         var styleDeclaration:CSSStyleDeclaration = param2;
         nsd = new CSSStyleDeclaration();
         if(selector == null && selector == "")
         {
            return nsd;
         }
         if(!(selector in this._defaultSelectors))
         {
            return styleDeclaration;
         }
         vsd = this._defaultSelectors[selector];
         if(vsd == null)
         {
            return styleDeclaration;
         }
         styleDeclaration.forEach(function(param1:String, param2:*):void
         {
            if(vsd.hasStyle(param1))
            {
               nsd.setStyle(param1,param2);
            }
         });
         return nsd;
      }
      
      private function invalidateGlobalStyleClient(param1:Array, param2:Boolean) : void
      {
         var slist:Object = null;
         var selector:String = null;
         var styleDeclaration:CSSStyleDeclaration = null;
         var names:Array = param1;
         var update:Boolean = param2;
         slist = new Object();
         for(selector in this._selectorsMap)
         {
            names.some(function(param1:String, param2:int, param3:Array):Boolean
            {
               if(hasStyle(selector,param1))
               {
                  if(!(selector in slist))
                  {
                     slist[selector] = true;
                  }
                  return true;
               }
               return false;
            });
         }
         if(update)
         {
            delete slist[SelectorConstraints.global];
            for(selector in slist)
            {
               if(selector in this._userSelectors)
               {
                  styleDeclaration = this._userSelectors[selector];
                  if(styleDeclaration)
                  {
                     if(names.every(function(param1:String, param2:int, param3:Array):Boolean
                     {
                        if(styleDeclaration.hasStyle(param1))
                        {
                           return true;
                        }
                        return false;
                     }))
                     {
                        continue;
                     }
                  }
               }
               this.invalidateSelectorStyleClient(selector);
            }
         }
      }
      
      private function invalidateSelectorStyleClient(param1:String, param2:String = null) : void
      {
         var _loc4_:Object = null;
         var _loc5_:IStyleClient = null;
         if(!(param1 in this._selectorsMap))
         {
            return;
         }
         var _loc3_:Dictionary = this._selectorsMap[param1];
         if(_loc3_)
         {
            for(_loc4_ in _loc3_)
            {
               _loc5_ = _loc4_ as IStyleClient;
               if(_loc5_)
               {
                  _loc5_.styleChanged(param2);
               }
            }
         }
      }
   }
}

