package com.gfp.core.info.activitySuggestion
{
   public class ActivitySuggestionInfo
   {
      
      public var id:uint;
      
      public var lvl:uint;
      
      public var type:uint;
      
      public var name:String;
      
      public var tran:String;
      
      public var times:int;
      
      public var timeStr:String;
      
      public var totalOut:String;
      
      public var desc:String;
      
      public var teamType:uint;
      
      public var outcome:String;
      
      public var tooltip:String;
      
      public var prior:uint;
      
      public var restrict:Vector.<uint>;
      
      public var timeVec:Vector.<ActivitySuggestionTimeInfo>;
      
      public function ActivitySuggestionInfo()
      {
         super();
      }
   }
}

