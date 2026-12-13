package com.gfp.core.controller
{
   import com.adobe.crypto.MD5;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.SOManager;
   import flash.net.SharedObject;
   
   public class LoginSOController
   {
      
      private static const MAX:int = 5;
      
      public static var isSave:Boolean = false;
      
      public static var switchLine:int = 1;
      
      private static var _loginSO:SharedObject = SOManager.getCommonSO(SOManager.LOGIN);
      
      private static var _isCodePwd:Boolean = _loginSO.data.isCode != null && _loginSO.data.isCode != 0;
      
      public function LoginSOController()
      {
         super();
      }
      
      public static function saveSo() : void
      {
         var _loc4_:int = 0;
         if(!isSave)
         {
            return;
         }
         var _loc1_:Array = getUserInfos();
         if(_loc1_ == null)
         {
            _loc1_ = new Array();
         }
         else if(_loc1_.length <= MAX)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               if(MainManager.actorID == _loc1_[_loc4_].id)
               {
                  _loc1_.splice(_loc4_,1);
               }
               _loc4_++;
            }
         }
         var _loc2_:String = MainManager.actorPass;
         if(!_isCodePwd || _loc2_.length < 32)
         {
            _loc2_ = MD5.hash(_loc2_);
         }
         var _loc3_:String = getEncryptPassword(_loc2_);
         _loc2_ = "";
         _loc1_.unshift({
            "id":MainManager.actorID,
            "account":MainManager.loginInfo.account,
            "nickName":MainManager.actorInfo.nick,
            "pwd":_loc2_,
            "clothes":MainManager.actorInfo.clothes,
            "encodePWD":_loc3_,
            "roleType":MainManager.roleType,
            "line":switchLine
         });
         if(_loc1_.length > MAX)
         {
            _loc1_.pop();
         }
         _loginSO.data.users = _loc1_;
         _loginSO.data.line = switchLine;
         _loginSO.data.isCode = 1;
         SOManager.flush(_loginSO);
      }
      
      public static function getUserInfos() : Array
      {
         return _loginSO.data.users;
      }
      
      public static function getUserInfo() : Object
      {
         if(_loginSO.data.users == null || _loginSO.data.users.length == 0)
         {
            return null;
         }
         return _loginSO.data.users[0];
      }
      
      public static function ifLocalLine() : Boolean
      {
         return _loginSO.data.line != null;
      }
      
      public static function getLocalLine() : int
      {
         if(_loginSO.data.line == null)
         {
            switchLine = 1;
         }
         else
         {
            switchLine = int(_loginSO.data.line);
         }
         return switchLine;
      }
      
      public static function isCodePwd() : Boolean
      {
         return _isCodePwd;
      }
      
      public static function resetIsCode() : void
      {
         _isCodePwd = false;
      }
      
      private static function getEncryptPassword(param1:String) : String
      {
         var _loc2_:String = param1.slice(0,8);
         var _loc3_:String = param1.slice(8,16);
         var _loc4_:String = param1.slice(16,24);
         var _loc5_:String = param1.slice(24,32);
         return _loc3_ + _loc2_ + _loc5_ + _loc4_;
      }
      
      private static function getDecryptPassword(param1:String) : String
      {
         var _loc2_:String = param1.slice(0,8);
         var _loc3_:String = param1.slice(8,16);
         var _loc4_:String = param1.slice(16,24);
         var _loc5_:String = param1.slice(24,32);
         return _loc3_ + _loc2_ + _loc5_ + _loc4_;
      }
   }
}

