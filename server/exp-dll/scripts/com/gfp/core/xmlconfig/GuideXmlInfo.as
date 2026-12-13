package com.gfp.core.xmlconfig
{
   import com.gfp.core.info.GuideArrowInfo;
   import com.gfp.core.info.GuideInfo;
   import com.gfp.core.info.GuideNodeInfo;
   import com.gfp.core.info.GuideRectInfo;
   import com.gfp.core.info.RectInfo;
   import flash.utils.Dictionary;
   
   public class GuideXmlInfo
   {
      
      private static var xmlClass:Class = GuideXmlInfo_xmlClass;
      
      private static var _guideData:Dictionary = new Dictionary();
      
      setup();
      
      public function GuideXmlInfo()
      {
         super();
      }
      
      private static function setup() : void
      {
         var _loc3_:XML = null;
         var _loc4_:GuideNodeInfo = null;
         var _loc1_:XML = XML(new xmlClass());
         var _loc2_:XMLList = _loc1_.guide;
         for each(_loc3_ in _loc2_)
         {
            _loc4_ = new GuideNodeInfo();
            _loc4_.funName = _loc3_.@fun;
            _loc4_.id = parseInt(_loc3_.@id);
            parseNode(_loc4_,_loc3_);
            _guideData[_loc4_.id] = _loc4_;
         }
      }
      
      public static function getInfo(param1:int) : GuideNodeInfo
      {
         return _guideData[param1];
      }
      
      public static function setInfoRect(param1:int, param2:int, param3:RectInfo) : void
      {
         var _loc5_:GuideInfo = null;
         var _loc4_:GuideNodeInfo = getInfo(param1);
         if(_loc4_)
         {
            _loc5_ = _loc4_.getInfoById(param2);
            _loc5_.rect.transfer(param3);
         }
      }
      
      private static function parseNode(param1:GuideNodeInfo, param2:XML) : void
      {
         var _loc6_:XML = null;
         var _loc7_:GuideInfo = null;
         var _loc8_:XMLList = null;
         var _loc9_:XML = null;
         var _loc10_:GuideRectInfo = null;
         var _loc3_:XMLList = param2.node;
         var _loc4_:int = _loc3_.length();
         var _loc5_:* = int(_loc4_ - 1);
         while(_loc5_ >= 0)
         {
            _loc6_ = _loc3_[_loc5_];
            _loc7_ = new GuideInfo();
            _loc7_.id = parseInt(_loc6_.@id);
            _loc7_.funName = _loc6_.@fun;
            _loc7_.quickShow = _loc6_.@quick == 1;
            if(param1.nodes.length > 0)
            {
               _loc7_.nextInfo = param1.nodes[0];
            }
            _loc8_ = _loc6_.rect;
            for each(_loc9_ in _loc8_)
            {
               _loc10_ = new GuideRectInfo();
               if(_loc9_.hasOwnProperty("@bottom"))
               {
                  _loc10_.bottom = parseInt(_loc9_.@bottom);
               }
               if(_loc9_.hasOwnProperty("@left"))
               {
                  _loc10_.left = parseInt(_loc9_.@left);
               }
               if(_loc9_.hasOwnProperty("@top"))
               {
                  _loc10_.top = parseInt(_loc9_.@top);
               }
               if(_loc9_.hasOwnProperty("@right"))
               {
                  _loc10_.right = parseInt(_loc9_.@right);
               }
               _loc10_.height = parseInt(_loc9_.@h);
               _loc10_.width = parseInt(_loc9_.@w);
               _loc10_.isVeCenter = _loc9_.@ve.toString() == "1";
               _loc10_.isHoCenter = _loc9_.@ho.toString() == "1";
               _loc10_.veValue = parseInt(_loc9_.@offsetV);
               _loc10_.hoValue = parseInt(_loc9_.@offsetH);
               _loc10_.funName = _loc9_.@fun;
               _loc10_.keyCode = parseInt(_loc9_.@key);
               _loc10_.mouseNotThrougth = _loc9_.@n.toString() == "1";
               if(_loc9_.hasOwnProperty("arrow"))
               {
                  _loc10_.arrowInfo = new GuideArrowInfo();
                  _loc10_.arrowInfo.direct = _loc9_.arrow[0].@direct;
                  _loc10_.arrowInfo.effectId = _loc9_.arrow[0].@effectId;
               }
               _loc7_.rect = _loc10_;
            }
            param1.nodes.unshift(_loc7_);
            _loc5_--;
         }
      }
   }
}

