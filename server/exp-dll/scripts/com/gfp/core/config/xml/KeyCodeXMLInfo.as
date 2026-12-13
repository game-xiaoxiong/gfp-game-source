package com.gfp.core.config.xml
{
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.info.KeyInfo;
   import com.gfp.core.info.MulitKeyInfo;
   import com.gfp.core.utils.KeyOutType;
   import org.taomee.ds.HashMap;
   
   public class KeyCodeXMLInfo
   {
      
      private static var xmlClass:Class = KeyCodeXMLInfo_xmlClass;
      
      private static var xmlClassKey2:Class = KeyCodeXMLInfo_xmlClassKey2;
      
      private static var NODE_NAME:String = "key";
      
      private static var _singleHash:HashMap = new HashMap();
      
      private static var _mixHash:HashMap = new HashMap();
      
      private static var _orderHash:HashMap = new HashMap();
      
      setup();
      
      public function KeyCodeXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc1_:XML = XML(new xmlClassKey2());
         setupXml(_loc1_);
      }
      
      private static function setupXml(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc4_:KeyInfo = null;
         var _loc5_:Array = null;
         var _loc6_:MulitKeyInfo = null;
         var _loc7_:uint = 0;
         _singleHash = new HashMap();
         _mixHash = new HashMap();
         _orderHash = new HashMap();
         var _loc2_:XMLList = param1.elements(KeyOutType.SINGLE);
         _loc2_ = _loc2_.elements(NODE_NAME);
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new KeyInfo();
            _loc4_.type = int(_loc3_.@type);
            _loc4_.code = uint(_loc3_.@code);
            _loc4_.funcID = uint(_loc3_.@funcID);
            _loc4_.dataID = uint(_loc3_.@dataID);
            _loc4_.name = String(_loc3_.@name);
            _singleHash.add(_loc4_.code,_loc4_);
         }
         _loc2_ = param1.elements(KeyOutType.MIX);
         _loc2_ = _loc2_.elements(NODE_NAME);
         for each(_loc3_ in _loc2_)
         {
            _loc6_ = new MulitKeyInfo();
            _loc6_.funcs = String(_loc3_.@func).split(",");
            _loc6_.funcs.sort(Array.NUMERIC);
            _loc6_.dataID = uint(_loc3_.@dataID);
            _loc6_.type = int(_loc3_.@type);
            for each(_loc7_ in _loc6_.funcs)
            {
               _loc4_ = getSingleInfoForFuncID(_loc7_);
               if(_loc4_)
               {
                  _loc6_.codes.push(_loc4_.code);
               }
            }
            _mixHash.add(_loc6_.funcID,_loc6_);
         }
         _loc2_ = param1.elements(KeyOutType.ORDER);
         _loc2_ = _loc2_.elements(NODE_NAME);
         for each(_loc3_ in _loc2_)
         {
            _loc6_ = new MulitKeyInfo();
            _loc6_.funcs = String(_loc3_.@func).split(",");
            _loc6_.dataID = uint(_loc3_.@dataID);
            _loc6_.type = int(_loc3_.@type);
            for each(_loc7_ in _loc6_.funcs)
            {
               _loc4_ = getSingleInfoForFuncID(_loc7_);
               if(_loc4_)
               {
                  _loc6_.codes.push(_loc4_.code);
               }
            }
            _orderHash.add(_loc6_.funcID,_loc6_);
         }
      }
      
      public static function getSingleInfo(param1:uint) : KeyInfo
      {
         return _singleHash.getValue(param1);
      }
      
      public static function getMixInfo(param1:Array) : MulitKeyInfo
      {
         var funcs:Array = null;
         var kInfo:KeyInfo = null;
         var keyList:Array = param1;
         funcs = [];
         keyList.forEach(function(param1:uint, param2:int, param3:Array):void
         {
            kInfo = _singleHash.getValue(param1);
            if(kInfo)
            {
               funcs.push(kInfo.funcID);
            }
         });
         funcs.sort(Array.NUMERIC);
         return _mixHash.getValue(funcs.toString());
      }
      
      public static function getOrderInfo(param1:Array) : MulitKeyInfo
      {
         var funcs:Array = null;
         var kInfo:KeyInfo = null;
         var keyList:Array = param1;
         funcs = [];
         keyList.forEach(function(param1:uint, param2:int, param3:Array):void
         {
            kInfo = _singleHash.getValue(param1);
            if(kInfo)
            {
               funcs.push(kInfo.funcID);
            }
         });
         return _orderHash.getValue(funcs.toString());
      }
      
      public static function isLegal(param1:uint) : Boolean
      {
         return _singleHash.containsKey(param1);
      }
      
      public static function cloneSingleHash() : HashMap
      {
         var temp:HashMap = null;
         temp = new HashMap(_singleHash.weakKeys);
         _singleHash.forEach(function(param1:uint, param2:KeyInfo):void
         {
            temp.add(param1,param2.clone());
         });
         return temp;
      }
      
      public static function cloneMixHash() : HashMap
      {
         var temp:HashMap = null;
         temp = new HashMap(_mixHash.weakKeys);
         _mixHash.forEach(function(param1:String, param2:MulitKeyInfo):void
         {
            temp.add(param1,param2.clone());
         });
         return temp;
      }
      
      public static function cloneOrderHash() : HashMap
      {
         var temp:HashMap = null;
         temp = new HashMap(_orderHash.weakKeys);
         _orderHash.forEach(function(param1:String, param2:MulitKeyInfo):void
         {
            temp.add(param1,param2.clone());
         });
         return temp;
      }
      
      public static function getSingleInfoForFuncID(param1:uint) : KeyInfo
      {
         var info:KeyInfo = null;
         var funcID:uint = param1;
         _singleHash.some(function(param1:uint, param2:KeyInfo):Boolean
         {
            if(param2.funcID == funcID)
            {
               info = param2;
               return true;
            }
            return false;
         });
         return info;
      }
      
      public static function changeControl(param1:int) : void
      {
         if(param1 == KeyController.CONTROL_UP_DOWN)
         {
            setupXml(XML(new xmlClass()));
         }
         else if(param1 == KeyController.CONTROL_WASD)
         {
            setupXml(XML(new xmlClassKey2()));
         }
      }
   }
}

