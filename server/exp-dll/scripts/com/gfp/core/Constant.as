package com.gfp.core
{
   import org.taomee.ds.HashMap;
   
   public class Constant
   {
      
      public static const MIN_ROLE_TYPE:uint = 1;
      
      public static const MAX_ROLE_TYPE:uint = 8;
      
      public static const ROLE_TYPE_MONKEY:uint = 1;
      
      public static const ROLE_TYPE_RABBIT:uint = 2;
      
      public static const ROLE_TYPE_PANDA:uint = 3;
      
      public static const ROLE_TYPE_DARGON:uint = 4;
      
      public static const ROLE_TYPE_TIGER:uint = 5;
      
      public static const ROLE_TYPE_CAT:uint = 6;
      
      public static const ROLE_TYPE_HORSE:uint = 7;
      
      public static const ROLE_TYPE_WOLF:uint = 8;
      
      public static const ROLE_MAGIC:int = 28;
      
      public static const ROLE_MAX_LEVEL:uint = 100;
      
      public static const TURN_BACK_MAX_LEVEL:uint = 110;
      
      public static const CHAR_COMMA:String = ",";
      
      public static const CHAR_UNDERLINE:String = "_";
      
      public static const CHAR_LINE:String = "|";
      
      public static const VIP_TOP_LVL:uint = 10;
      
      public static const CHAT_TYPE_CURRENT:uint = 0;
      
      public static const CHAT_TYPE_TEAM:uint = 1;
      
      public static const CHAT_TYPE_XIASHITUAN:uint = 2;
      
      public static const CHAT_TYPE_TRADE:uint = 3;
      
      public static const CHAT_TYPE_SYSTEM:uint = 4;
      
      public static const CHAT_TYPE_LABA:uint = 7;
      
      public static const CHAT_TYPE_SUPER_TRADE:uint = 6;
      
      public static const CHAT_TYPE_ALL:uint = 999;
      
      public static const CITY_MAP_MAX_ANIMAT_PEOPLE_NUM:int = 20;
      
      public static var MSG_ITEM_COLOR:Array = ["#FFFFFF","#0066FF","#00FF00","#FF33FF","#FA5B05","#FF0000","#33CCAA","#33CCAA","#000000"];
      
      public static var MSG_CHANNEL_COLOR:Array = ["#FFFFFF","#19ECFF","#16DB74","#FF5BF4","#FF1D10","#FF1D10","#FF1D10","#FF0000"];
      
      public static var MSG_PEOPLE_NICK_COLOR:String = "#FF9E27";
      
      public static var MSG_EXP_TEXT:RegExp = /^<TEXTFORMAT[^>]*><P[^>]*><FONT[^>]*>(.*)<\/FONT><\/P><\/TEXTFORMAT>$/;
      
      public static var MSG_EXP_BLACK:RegExp = /<FONT COLOR="#FFFFFF">(.*?)<\/FONT>/g;
      
      public static var MSG_EXP_WHITE:RegExp = /<FONT COLOR="#000000">(.*?)<\/FONT>/g;
      
      public static var GF_REG:RegExp = /<P[^>]*>(.*?)<\/P>/g;
      
      public static var GF_P:RegExp = /<FONT[^>]*>(.*?)<\/FONT>/g;
      
      public static const MSG_CHANNEL:Array = ["当前","组队","团队","交易","系统","???","???","世界"];
      
      public static const PLAYER_NAME:Array = ["猴子派派","兔子伊尔","熊猫大竹","龙人敖天","老虎大奔","猫女雪灵","烈马天策","狼王利牙"];
      
      public static const SECOND_TURNBACK_ROLE_NAME:Array = [["齐天大圣","六耳神将"],["疾风刺客","凌云战神"],["神龙大侠","飞虎大帝"],["冰封之主","霜寒之灵"],["铁血刀锋","霸天刀皇"],[],["追魂炎神","狙击神射"],["无双剑圣","坚盾斗神"]];
      
      public static const TEXTUTIL_S:Array = new Array();
      
      public static const GAMEPREDEF_S:Array = new Array();
      
      public static const SYSTEMBARCANVAS_U:Array = new Array();
      
      public static var TIPS_MAP:HashMap = new HashMap();
      
      public static const CLASS_NAMES:Array = ["地","水","火","风","暗","光"];
      
      TEXTUTIL_S[15] = "\'>[密语]你对";
      TEXTUTIL_S[16] = "]</a></font>说:";
      TEXTUTIL_S[17] = "\'>[密语]";
      TEXTUTIL_S[18] = "({num}阶)";
      GAMEPREDEF_S[0] = "是";
      GAMEPREDEF_S[1] = "否";
      GAMEPREDEF_S[2] = "取消";
      GAMEPREDEF_S[3] = "确定";
      GAMEPREDEF_S[4] = "当前";
      GAMEPREDEF_S[5] = "世界";
      GAMEPREDEF_S[6] = "公会";
      GAMEPREDEF_S[7] = "队伍";
      SYSTEMBARCANVAS_U[0] = "当前↑";
      SYSTEMBARCANVAS_U[1] = "世界↑";
      SYSTEMBARCANVAS_U[2] = "公会↑";
      SYSTEMBARCANVAS_U[3] = "队伍↑";
      SYSTEMBARCANVAS_U[4] = "发送";
      SYSTEMBARCANVAS_U[5] = "头条↑";
      SYSTEMBARCANVAS_U[6] = "头条";
      TIPS_MAP.add(0,"幸运小宝箱2个");
      TIPS_MAP.add(1,"起死回生草\r800功夫豆\r幸运小宝箱1个\r蓝色碎片1个\r仙兽经验包(小)1个");
      TIPS_MAP.add(2,"幸运小宝箱1个");
      TIPS_MAP.add(3,"起死回生草1个\r幸运小宝箱1个");
      TIPS_MAP.add(4,"人物经验包（高级）\r幸运小宝箱1个\r幸运大宝箱1个");
      TIPS_MAP.add(5,"幸运大宝箱1个");
      TIPS_MAP.add(6,"幸运大宝箱1个");
      TIPS_MAP.add(7,"起死回生草\r幸运大宝箱1个\r");
      
      public function Constant()
      {
         super();
      }
   }
}

