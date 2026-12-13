package com.gfp.core.manager
{
   import com.gfp.core.CommandID;
   import com.gfp.core.info.UserSurveyInfo;
   import com.gfp.core.net.SocketConnection;
   import com.gfp.core.utils.ByteArrayUtil;
   import flash.utils.ByteArray;
   
   public class UserSurveyManager
   {
      
      private static var _instance:UserSurveyManager;
      
      public function UserSurveyManager()
      {
         super();
      }
      
      public static function get instance() : UserSurveyManager
      {
         if(_instance == null)
         {
            _instance = new UserSurveyManager();
         }
         return _instance;
      }
      
      public function submit(param1:UserSurveyInfo) : void
      {
         var _loc2_:ByteArray = ByteArrayUtil.getStringByteArray(this.getSurveyStr(param1),300);
         SocketConnection.send(CommandID.USER_INFO_SURVEY,_loc2_);
      }
      
      public function getSurveyStr(param1:UserSurveyInfo) : String
      {
         var _loc2_:String = "";
         _loc2_ += param1.age + " ";
         _loc2_ += param1.phone + " ";
         _loc2_ += param1.QQ + " ";
         _loc2_ += param1.city + " ";
         _loc2_ += param1.lv + " ";
         _loc2_ += param1.loginNums + " ";
         return _loc2_ + param1.loginTime;
      }
   }
}

