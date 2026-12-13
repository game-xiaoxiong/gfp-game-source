package com.gfp.core.utils
{
   import com.gfp.core.Constant;
   import com.gfp.core.config.xml.GloryXMLInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.config.xml.MapXMLInfo;
   import com.gfp.core.config.xml.RoleXMLInfo;
   import com.gfp.core.info.ChatInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.ui.ItemInfoTip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   
   public class TextUtil
   {
      
      public function TextUtil()
      {
         super();
      }
      
      public static function encodeChatMsg(param1:String) : String
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         param1 = param1.replace(Constant.MSG_EXP_TEXT,"$1");
         param1 = param1.replace(Constant.MSG_EXP_BLACK,"$1");
         param1 = param1.replace(Constant.MSG_EXP_WHITE,"$1");
         param1 = param1.replace(Constant.MSG_EXP_WHITE,"$1");
         param1 = param1.replace(Constant.GF_REG,"$1");
         param1 = param1.replace(Constant.GF_P,"$1");
         var _loc2_:RegExp = /(\/w )(.*?) (.*)$/;
         if(_loc2_.test(param1) == false)
         {
            _loc3_ = encode(param1);
         }
         else
         {
            _loc4_ = _loc2_.exec(param1);
            _loc3_ = encode(_loc4_[3]);
         }
         return _loc3_;
      }
      
      public static function encode(param1:String) : String
      {
         var _loc2_:RegExp = /<a href=['\"]event:L_(\w{1,8})\|(\d+?)\|(.+?)['\"].+?>(.+?)<\/a>/gi;
         return param1.replace(_loc2_,"[@$1|$2|$3|0|0|0]");
      }
      
      public static function decodeChatMsg(param1:ChatInfo) : String
      {
         var _loc2_:String = "";
         var _loc3_:String = "";
         var _loc4_:String = "";
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc7_:String = "";
         var _loc8_:RegExp = /(<font .+?>)|(<\/font>)/g;
         if(param1.senderID != 0)
         {
            _loc7_ = "<font size = \'13\' color=\'" + Constant.MSG_CHANNEL_COLOR[param1.type] + "\'>" + getPeopleNameLink(param1) + "</font>：" + getChatMsg(param1) + "</font>";
         }
         else
         {
            _loc7_ = "<font size = \'13\'  color=\'" + Constant.MSG_CHANNEL_COLOR[param1.type] + "\'>[" + Constant.MSG_CHANNEL[param1.type] + "]" + getChatMsg(param1) + "</font>";
         }
         return _loc7_;
      }
      
      private static function getPeopleNameLink(param1:ChatInfo) : String
      {
         var _loc2_:String = encodeChatMsg(param1.senderNickName);
         return "<a href=\'event:L_C|" + param1.type + "\'>[" + Constant.MSG_CHANNEL[param1.type] + "]</a>" + "<font color=\'" + Constant.MSG_PEOPLE_NICK_COLOR + "\'>" + "<a href=\'event:L_PID|" + param1.senderID + "|" + param1.senderCreateTime + "\'>[" + htmlEncode(param1.senderNickName) + "]</a>";
      }
      
      private static function _delNameHtml(param1:String) : String
      {
         var _loc2_:TextField = new TextField();
         _loc2_.text = param1;
         var _loc3_:String = "<TEXTFORMAT LEADING=\"2\">" + _loc2_.htmlText + "</TEXTFORMAT>";
         return encodeChatMsg(_loc3_);
      }
      
      public static function htmlEncode(param1:String) : String
      {
         var _loc2_:String = param1;
         _loc2_ = _loc2_.replace(/&/g,"&amp;");
         _loc2_ = _loc2_.replace(/</g,"&lt;");
         _loc2_ = _loc2_.replace(/>/g,"&gt;");
         _loc2_ = _loc2_.replace(/"/g,"&quot;");
         return _loc2_.replace(/'/g,"&apos;");
      }
      
      private static function getChatMsg(param1:ChatInfo) : String
      {
         var _loc2_:String = "<font color=\'" + Constant.MSG_PEOPLE_NICK_COLOR + "\'>" + param1.senderNickName + "</font>";
         return param1.msg.replace(param1.senderNickName,_loc2_);
      }
      
      public static function decode(param1:String) : String
      {
         var _loc2_:Array = new Array();
         if(param1 == null)
         {
            return "";
         }
         var _loc3_:RegExp = /\[@([A-Z]+?)\|(\d*?)\|(.+?)\|(.+?)\|(.+?)\|(.+?)\]/g;
         var _loc4_:* = param1.replace(_loc3_,decodeOut);
         var _loc5_:Array = param1.split("[@N|");
         var _loc6_:int = 1;
         while(_loc6_ < _loc5_.length)
         {
            _loc2_.push(_loc5_[_loc6_].split("|").shift());
            _loc6_++;
         }
         var _loc7_:Array = (_loc4_ as String).split("#19ECFF");
         var _loc8_:String = new String();
         var _loc9_:int = 0;
         var _loc10_:Array = new Array();
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            if(Boolean(_loc2_[_loc9_]) && Boolean(_loc2_[_loc9_] != 0) && Boolean(_loc2_[_loc6_]))
            {
               if(ItemXMLInfo.getItemInfo(_loc2_[_loc9_]).qualityLevel > 0)
               {
                  _loc8_ += _loc7_[_loc6_] + "#" + (ItemInfoTip.getFormats()[ItemXMLInfo.getItemInfo(_loc2_[_loc9_]).qualityLevel - 1].format as TextFormat).color.toString(16);
                  _loc9_++;
                  _loc10_.push(true);
               }
               else
               {
                  _loc10_.push(false);
               }
            }
            else
            {
               _loc8_ += _loc7_[_loc6_];
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc10_.length)
         {
            if(!_loc10_[_loc6_])
            {
               _loc8_ = _loc7_[0] + _loc8_;
            }
            _loc6_++;
         }
         return _loc8_;
      }
      
      private static function decodeOut() : String
      {
         var _loc2_:String = null;
         var _loc3_:String = "#19ECFF";
         _loc2_ = arguments[3];
         var _loc4_:uint = uint(arguments[2]);
         _loc2_ = "[" + _loc2_ + "]";
         return "<U><font color=\'" + _loc3_ + "\'>" + "<a href=\'event:L_" + arguments[1] + "|" + _loc4_ + "|" + arguments[3] + "\'>" + _loc2_ + "</a>" + "</font></U>";
      }
      
      public static function getCodeByItemId(param1:int, param2:int = 0) : String
      {
         var _loc3_:String = ItemXMLInfo.getName(param1);
         return "[@N|" + param1 + "|" + _loc3_ + "|0|0|0]";
      }
      
      public static function getCodeByNpcId(param1:int) : String
      {
         var _loc2_:String = RoleXMLInfo.getName(param1);
         return "[@NPC|" + param1 + "|" + _loc2_ + "|0|0|0]";
      }
      
      public static function getCodeByMapId(param1:int) : String
      {
         var _loc2_:String = MapXMLInfo.getName(param1);
         return "[@MAP|" + param1 + "|" + _loc2_ + "|0|0|0]";
      }
      
      public static function getPeopleLink(param1:String, param2:int, param3:uint) : String
      {
         var _loc4_:String = "event:L_PINFO|" + param2 + "|" + param3;
         return getLinkStr(_loc4_,param1);
      }
      
      public static function getLinkStr(param1:String, param2:String, param3:String = "#FF0000") : String
      {
         return "<a href=\'" + param1 + "\'> <font color=\'" + param3 + "\'>" + param2 + "</font></a>";
      }
      
      public static function getUnderLineLinkTxt(param1:String, param2:String, param3:String = "#CC0000") : String
      {
         return "<font color=\'" + param3 + "\'><u><a href=\"event:" + param1 + "\">" + TextUtil.htmlEncode(param2) + "</a></u></font>";
      }
      
      public static function getHtmlCodeByNpcId(param1:int) : String
      {
         var _loc2_:String = getCodeByNpcId(param1);
         return decode(_loc2_);
      }
      
      public static function getAppModelHref(param1:int, param2:String, param3:String) : String
      {
         var _loc4_:String = "event:L_APP|" + param1 + "|" + param2 + "";
         return getLinkStr(_loc4_,"<br>" + param3);
      }
      
      public static function getGloryLink(param1:uint, param2:uint, param3:String, param4:uint, param5:uint) : String
      {
         var _loc6_:String = "恭喜<font color=\'#19ECFF\'><a href=\'event:L_PID|" + param1 + "|" + param2 + "\'>[" + param3 + "]</a></font>获得了";
         var _loc7_:String = "<font color=\'#FFCC00\'><a href=\'event:L_GLORY|" + param4 + "|" + param5 + "\'>[" + GloryXMLInfo.getHonorName(param4) + "]</a></font>";
         return _loc6_.concat(_loc7_);
      }
      
      public static function completeString(param1:String, param2:int = 2, param3:String = "0") : String
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         if(param1.length < param2)
         {
            _loc4_ = param2 - param1.length;
            _loc5_ = "";
            _loc6_ = 0;
            while(_loc6_ < _loc4_)
            {
               _loc5_ += param3;
               _loc6_++;
            }
            param1 = _loc5_ + param1;
         }
         return param1;
      }
      
      public static function getBoxHtmlMore(param1:Vector.<ChatInfo>) : String
      {
         var _loc3_:ChatInfo = null;
         var _loc2_:String = "";
         for each(_loc3_ in param1)
         {
            _loc2_ += "<p>";
            _loc2_ += decodeChatMsg(_loc3_);
            _loc2_ += "</p>";
         }
         return _loc2_;
      }
      
      public static function encodeEmotion(param1:String) : String
      {
         var _loc2_:Array = new Array();
         var _loc3_:RegExp = /&lt;e&gt;[0-9]{1,2}&lt;\/e&gt;/g;
         getSplitsByRegExp(param1,_loc3_,_loc2_);
         var _loc4_:uint = _loc2_.length;
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            if(_loc3_.test(_loc2_[_loc5_]))
            {
               _loc2_[_loc5_] = _loc2_[_loc5_].replace("&lt;e&gt;","<e>");
               _loc2_[_loc5_] = _loc2_[_loc5_].replace("&lt;/e&gt;","</e>");
            }
            _loc5_++;
         }
         var _loc6_:String = "";
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = _loc6_.concat(_loc2_[_loc5_]);
            _loc5_++;
         }
         return _loc6_;
      }
      
      public static function calculateRandomInfo(param1:Array, param2:Array, param3:int) : void
      {
         var _loc7_:Object = null;
         var _loc8_:Number = NaN;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc12_:Object = null;
         var _loc13_:Number = NaN;
         var _loc4_:Number = Math.random();
         var _loc5_:Array = [];
         var _loc6_:Number = 0;
         for each(_loc7_ in param1)
         {
            if(_loc7_.hasOwnProperty("mass"))
            {
               _loc6_ += _loc7_.mass;
            }
            else
            {
               _loc6_ += 1;
            }
         }
         _loc8_ = 0;
         _loc9_ = int(param1.length);
         _loc10_ = 0;
         while(_loc10_ < _loc9_)
         {
            _loc12_ = param1[_loc10_];
            if(_loc12_.hasOwnProperty("mass"))
            {
               _loc13_ = _loc12_.mass / _loc6_;
            }
            else
            {
               _loc13_ = 1 / _loc6_;
            }
            _loc8_ += _loc13_;
            _loc5_.push(_loc8_);
            _loc10_++;
         }
         var _loc11_:int = 0;
         while(_loc11_ < _loc9_)
         {
            if(_loc4_ < _loc5_[_loc11_])
            {
               param2.push(param1[_loc11_]);
               param1.splice(_loc11_,1);
               break;
            }
            _loc11_++;
         }
         if(param2.length < param3)
         {
            calculateRandomInfo(param1,param2,param3);
         }
      }
      
      public static function getSplitsByRegExp(param1:String, param2:RegExp, param3:Array) : void
      {
         var _loc7_:Object = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         param2.lastIndex = 0;
         var _loc4_:int = -1;
         var _loc5_:int = 0;
         var _loc6_:String = param1 as String;
         while(true)
         {
            _loc7_ = param2.exec(_loc6_);
            if(!_loc7_)
            {
               break;
            }
            _loc4_ = int(_loc7_.index);
            _loc8_ = _loc6_.substring(_loc5_,_loc4_);
            _loc9_ = _loc6_.substring(_loc4_,_loc4_ + (_loc7_[0] as String).length);
            if(_loc8_)
            {
               param3.push(_loc8_);
            }
            param3.push(_loc9_);
            param2.lastIndex = _loc4_ + _loc9_.length;
            _loc5_ = param2.lastIndex;
         }
         _loc10_ = _loc6_.substr(_loc5_);
         if(_loc10_)
         {
            param3.push(_loc10_);
         }
      }
      
      public static function getSecretlyHtml(param1:ChatInfo) : String
      {
         var _loc2_:String = null;
         if(param1.senderID == MainManager.actorID)
         {
            _loc2_ = "#278700";
         }
         else
         {
            _loc2_ = "#0066FF";
         }
         var _loc3_:String = "<font color=\'" + _loc2_ + "\'>";
         _loc3_ += htmlEncode(param1.senderNickName) + "：";
         _loc3_ += "</font><font color=\'#663300\'>";
         _loc3_ += encodeEmotion(param1.msg);
         return _loc3_ + "</font>";
      }
      
      public static function substitute(param1:String, param2:Array = null, param3:String = "{", param4:String = "}") : String
      {
         var pattern:RegExp;
         var string:String = param1;
         var value:Array = param2;
         var start:String = param3;
         var end:String = param4;
         if(value == null)
         {
            return string;
         }
         pattern = new RegExp(start + "(.*?)" + end,"g");
         return string.replace(pattern,function():String
         {
            return value[arguments[1]];
         });
      }
      
      public static function parseJson(param1:String) : Object
      {
         var _loc5_:Array = null;
         if(param1 == null || param1 == "")
         {
            return null;
         }
         if(param1.charAt(0) != "{" || param1.charAt(param1.length - 1) != "}")
         {
            return param1;
         }
         param1 = param1.slice(1,param1.length - 1);
         var _loc2_:Object = {};
         var _loc3_:Array = param1.split(",");
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc4_].split(":");
            if(_loc5_.length == 2)
            {
               _loc2_[_loc5_[0]] = _loc5_[1];
            }
            _loc4_++;
         }
         return _loc2_;
      }
   }
}

