package com.gfp.core.utils
{
   import com.gfp.core.Constant;
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.events.ChatEvent;
   import com.gfp.core.events.GloryEvent;
   import com.gfp.core.events.UserEvent;
   import com.gfp.core.info.ChatInfo;
   import com.gfp.core.info.UserInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.manager.MessageManager;
   import com.gfp.core.manager.ModuleManager;
   import com.gfp.core.manager.UserManager;
   import com.gfp.core.map.CityMap;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.ui.ItemInfoTip;
   
   public class ChatUtil
   {
      
      public function ChatUtil()
      {
         super();
      }
      
      public static function charProcess(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc4_:uint = 0;
         var _loc5_:UserInfo = null;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:uint = 0;
         var _loc16_:UserInfo = null;
         _loc2_ = param1.split("|");
         var _loc3_:String = _loc2_[0];
         switch(_loc3_)
         {
            case "L_N":
               _loc6_ = _loc2_[1];
               _loc7_ = _loc6_.split("_");
               _loc8_ = int(_loc7_[0]);
               _loc9_ = int(_loc7_[1]);
               ItemInfoTip.showForId(_loc8_,_loc9_);
               break;
            case "L_PID":
               _loc4_ = uint(_loc2_[1]);
               _loc5_ = new UserInfo();
               if(_loc4_ == MainManager.actorInfo.userID)
               {
                  _loc5_ = MainManager.actorInfo;
               }
               else
               {
                  _loc5_.userID = uint(_loc2_[1]);
                  _loc5_.createTime = _loc2_[2];
               }
               UserManager.dispatchEvent(new UserEvent(UserEvent.USER_CHAT_CLICK,_loc5_));
               break;
            case "L_USER_INFO":
               _loc4_ = uint(_loc2_[1]);
               ModuleManager.showModule(ClientConfig.getAppModule("UserInfoPanel"),"",{
                  "info":_loc4_,
                  "isConceal":false,
                  "regTime":int(_loc2_[2])
               });
               break;
            case "L_NPC":
               _loc10_ = int(_loc2_[1]);
               if(MapManager.mapInfo.mapType == MapType.STAND)
               {
                  CityMap.instance.tranToNpc(_loc10_);
                  MainManager.targetNpcId = _loc10_;
               }
               break;
            case "L_MAP":
               _loc11_ = int(_loc2_[1]);
               if(MapManager.mapInfo.mapType == MapType.STAND)
               {
                  if(_loc11_ == 29)
                  {
                     if(MapManager.mapInfo.mapType == MapType.TRADE)
                     {
                        addSystemMsg("小侠士,你已在" + TextUtil.getCodeByMapId(29) + "中");
                        return;
                     }
                     CityMap.instance.changeMap(29,2);
                  }
                  else
                  {
                     CityMap.instance.changeMap(_loc11_);
                  }
               }
               break;
            case "L_APP":
               _loc12_ = int(_loc2_[1]);
               if(_loc12_ == 1)
               {
                  ModuleManager.turnAppModule(_loc2_[2],"正在加载。。。");
               }
               else if(_loc12_ == 2)
               {
                  ModuleManager.turnModule(ClientConfig.getGameModule(_loc2_[2]),"正在加载。。。");
               }
               break;
            case "L_GLORY":
               _loc13_ = int(_loc2_[1]);
               _loc14_ = int(_loc2_[2]);
               MessageManager.dispatchEvent(new GloryEvent(GloryEvent.HONOR_SHOW,_loc13_,_loc14_));
               break;
            case "L_PINFO":
               _loc15_ = uint(_loc2_[1]);
               _loc16_ = new UserInfo();
               _loc16_.userID = _loc15_;
               ModuleManager.showModule(ClientConfig.getAppModule("UserInfoPanel"),"",{
                  "info":_loc16_,
                  "isConceal":false
               });
               break;
            case "CUSTOM_PAINT":
               ModuleManager.turnAppModule("TeacherDescribePanel","加载中.....");
         }
      }
      
      public static function addSystemMsg(param1:String) : void
      {
         var _loc2_:ChatInfo = new ChatInfo(null);
         _loc2_.type = Constant.CHAT_TYPE_SYSTEM;
         _loc2_.msg = TextUtil.decode(param1);
         MessageManager.dispatchEvent(new ChatEvent(ChatEvent.CHAT_COM,_loc2_));
      }
   }
}

