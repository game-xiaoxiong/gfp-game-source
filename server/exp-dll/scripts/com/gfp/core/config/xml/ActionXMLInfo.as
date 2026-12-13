package com.gfp.core.config.xml
{
   import com.gfp.core.action.ActionInfo;
   import com.gfp.core.action.data.EffectInfo;
   import com.gfp.core.action.data.NodeInfo;
   import com.gfp.core.action.data.ViewInfo;
   import com.gfp.core.utils.XMLUitl;
   import org.taomee.ds.HashMap;
   
   public class ActionXMLInfo
   {
      
      private static var _dataMap:HashMap;
      
      public static var defLoads:Vector.<uint>;
      
      public static var peopleLoads:Vector.<uint>;
      
      public static var npcLoads:Vector.<uint>;
      
      public static var solidLoads:Vector.<uint>;
      
      public static var specialLoads:Vector.<uint>;
      
      private static var _info:ActionInfo;
      
      private static const LAB_NODE:String = "node";
      
      private static const LAB_VIEW:String = "view";
      
      private static const LAB_TWEEN:String = "tween";
      
      private static const LAB_EFFECT:String = "effect";
      
      private static var xmlClass:Class = ActionXMLInfo_xmlClass;
      
      private static const FUNC_PATH:String = "org.taomee.motion.easing.";
      
      setup();
      
      public function ActionXMLInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         _dataMap = new HashMap();
         var _loc1_:XML = XML(new xmlClass());
         initParse(_loc1_);
      }
      
      public static function setupXML(param1:XML) : void
      {
         _dataMap.clear();
         initParse(param1);
      }
      
      private static function initParse(param1:XML) : void
      {
         var _loc3_:XML = null;
         var _loc4_:ActionInfo = null;
         var _loc5_:XMLList = null;
         var _loc6_:XML = null;
         var _loc7_:NodeInfo = null;
         defLoads = Vector.<uint>(String(param1.elements("defLoader")).split(","));
         peopleLoads = Vector.<uint>(String(param1.elements("peopleLoader")).split(","));
         npcLoads = Vector.<uint>(String(param1.elements("npcLoader")).split(","));
         solidLoads = Vector.<uint>(String(param1.elements("solidLoader")).split(","));
         specialLoads = Vector.<uint>(String(param1.elements("specialLoader")).split(","));
         var _loc2_:XMLList = param1.elements("item");
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new ActionInfo();
            _loc4_.actionID = uint(_loc3_.@id);
            _loc4_.name = String(_loc3_.@name);
            _loc4_.type = uint(_loc3_.@type);
            _loc4_.space = uint(_loc3_.@space);
            _loc4_.subType = uint(_loc3_.@subType);
            _loc5_ = _loc3_.elements(LAB_NODE);
            for each(_loc6_ in _loc5_)
            {
               _loc7_ = new NodeInfo();
               _loc7_.duration = uint(_loc6_.@duration);
               _loc7_.fixDuration = _loc7_.duration;
               _loc7_.isRigidity = uint(_loc6_.@isRigidity) == 1;
               parseView(_loc7_,_loc6_);
               parseTween(_loc7_,_loc6_);
               _loc4_.nodes.push(_loc7_);
            }
            parseEffect(_loc4_,_loc3_);
            _dataMap.add(_loc4_.actionID,_loc4_);
         }
      }
      
      private static function parseView(param1:NodeInfo, param2:XML) : void
      {
         var _loc4_:XML = null;
         var _loc3_:XMLList = param2.elements(LAB_VIEW);
         if(_loc3_.length() > 0)
         {
            _loc4_ = _loc3_[0];
            param1.viewInfo = new ViewInfo();
            param1.viewInfo.viewID = uint(_loc4_.@id);
            param1.viewInfo.viewRepeat = uint(_loc4_.@repeat);
            param1.viewInfo.scaleX = int(_loc4_.@scaleX);
            if("@duration" in _loc4_)
            {
               param1.viewInfo.viewDuration = uint(_loc4_.@duration);
            }
            else
            {
               param1.viewInfo.viewDuration = param1.duration;
            }
         }
      }
      
      private static function parseTween(param1:NodeInfo, param2:XML) : void
      {
         var _loc4_:XML = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc3_:XMLList = param2.elements(LAB_TWEEN);
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = _loc4_.@prop;
            if(_loc5_ != "")
            {
               param1.values[_loc5_] = _loc4_.@finish.toString();
               _loc6_ = _loc4_.@func;
               if(_loc6_ != "")
               {
                  param1.funcs[_loc5_] = XMLUitl.toFunc(_loc6_);
               }
            }
         }
      }
      
      private static function parseEffect(param1:ActionInfo, param2:XML) : void
      {
         var _loc3_:XMLList = null;
         var _loc4_:XML = null;
         var _loc5_:EffectInfo = null;
         if(LAB_EFFECT in param2)
         {
            _loc3_ = param2.elements(LAB_EFFECT);
            for each(_loc4_ in _loc3_)
            {
               _loc5_ = new EffectInfo();
               _loc5_.id = String(_loc4_.@id);
               _loc5_.params = String(_loc4_.@params);
               _loc5_.startTime = int(_loc4_.@time);
               _loc5_.repeat = int(_loc4_.@repeat);
               _loc5_.duration = uint(_loc4_.@duration);
               _loc5_.offX = int(_loc4_.@offX);
               _loc5_.offY = int(_loc4_.@offY);
               _loc5_.fx = int(_loc4_.@fx);
               _loc5_.fy = int(_loc4_.@fy);
               _loc5_.funcX = XMLUitl.toFunc(String(_loc4_.@funcX));
               _loc5_.funcY = XMLUitl.toFunc(String(_loc4_.@funcY));
               _loc5_.scaleX = parseFloat(_loc4_.@scaleX);
               if(!_loc5_.scaleX)
               {
                  _loc5_.scaleX = 1;
               }
               _loc5_.scaleY = parseFloat(_loc4_.@scaleY);
               if(!_loc5_.scaleY)
               {
                  _loc5_.scaleY = 1;
               }
               _loc5_.layer = int(_loc4_.@layer);
               param1.effects.push(_loc5_);
            }
         }
      }
      
      private static function getNodes(param1:uint) : Array
      {
         _info = _dataMap.getValue(param1);
         if(_info)
         {
            return _info.nodes;
         }
         return [];
      }
      
      public static function getInfo(param1:uint) : ActionInfo
      {
         _info = _dataMap.getValue(param1);
         if(_info)
         {
            return _info;
         }
         return null;
      }
      
      public static function getEffects(param1:uint) : Array
      {
         _info = _dataMap.getValue(param1);
         if(_info)
         {
            return _info.effects;
         }
         return [];
      }
      
      public static function getViewIDs(param1:uint) : Array
      {
         var list:Array = null;
         var actionID:uint = param1;
         var arr:Array = getNodes(actionID);
         list = [];
         arr.forEach(function(param1:NodeInfo, param2:int, param3:Array):void
         {
            if(param1.viewInfo)
            {
               list.push(param1.viewInfo.viewID);
            }
         });
         return list;
      }
      
      public static function getActionDuration(param1:uint) : uint
      {
         var _loc2_:uint = 0;
         var _loc5_:EffectInfo = null;
         var _loc6_:NodeInfo = null;
         var _loc7_:uint = 0;
         var _loc3_:Array = getEffects(param1);
         var _loc4_:Array = getNodes(param1);
         for each(_loc5_ in _loc3_)
         {
            _loc2_ += _loc5_.duration * _loc5_.repeat;
         }
         for each(_loc6_ in _loc4_)
         {
            if(_loc6_.viewInfo)
            {
               _loc7_ = _loc6_.duration;
               if(_loc6_.viewInfo.viewDuration != 0)
               {
                  _loc7_ = _loc6_.viewInfo.viewDuration;
               }
               _loc2_ += _loc7_ * _loc6_.viewInfo.viewRepeat;
            }
         }
         return _loc2_;
      }
      
      public static function reload(param1:XML) : void
      {
         initParse(param1);
      }
   }
}

