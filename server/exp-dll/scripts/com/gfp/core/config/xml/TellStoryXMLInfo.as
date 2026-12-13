package com.gfp.core.config.xml
{
   import org.taomee.ds.HashMap;
   
   public class TellStoryXMLInfo
   {
      
      public static var _instance:TellStoryXMLInfo;
      
      private static var xmlClass:Class = TellStoryXMLInfo_xmlClass;
      
      private var _taskId:int;
      
      private var _pro_num:String;
      
      private var _text:String;
      
      private var _picture:String;
      
      private var _btn:String;
      
      private var _dataMap:HashMap;
      
      public function TellStoryXMLInfo()
      {
         var _loc2_:XML = null;
         var _loc4_:Object = null;
         super();
         var _loc1_:XML = XML(new xmlClass());
         if(_loc1_ == null)
         {
            return;
         }
         this._dataMap = new HashMap();
         var _loc3_:XMLList = _loc1_.descendants("story");
         for each(_loc2_ in _loc3_)
         {
            this._taskId = int(_loc2_.@taskId);
            _loc4_ = {};
            _loc4_.pro_num = String(_loc2_.@pro_num);
            _loc4_.text = String(_loc2_.@text);
            _loc4_.gameName = String(_loc2_.@gameName);
            _loc4_.btn = String(_loc2_.@btn);
            this._dataMap.add(this._taskId,_loc4_);
         }
      }
      
      public static function get instance() : TellStoryXMLInfo
      {
         if(_instance == null)
         {
            _instance = new TellStoryXMLInfo();
         }
         return _instance;
      }
      
      public static function getPro_num(param1:int) : uint
      {
         return instance.getInfo(param1).pro_num;
      }
      
      public static function getText(param1:int) : String
      {
         return instance.getInfo(param1).text;
      }
      
      public static function getGameName(param1:int) : String
      {
         return instance.getInfo(param1).gameName;
      }
      
      public static function getBtnStr(param1:int) : String
      {
         return instance.getInfo(param1).btn;
      }
      
      public static function getStoryNum() : int
      {
         return instance._dataMap.length;
      }
      
      private function getInfo(param1:int) : Object
      {
         return this._dataMap.getValue(param1);
      }
   }
}

