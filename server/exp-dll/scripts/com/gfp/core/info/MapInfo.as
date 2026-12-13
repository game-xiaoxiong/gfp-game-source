package com.gfp.core.info
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.config.xml.MapXMLInfo;
   import com.gfp.core.map.MapConfigUtil;
   import com.gfp.core.sound.SoundManager;
   import com.gfp.core.utils.XMLUitl;
   import flash.geom.Point;
   import flash.system.Capabilities;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import org.taomee.media.ListSoundPlayer;
   import org.taomee.utils.GeomUtil;
   
   public class MapInfo
   {
      
      public var prevID:uint;
      
      public var id:uint;
      
      public var name:String = "";
      
      public var styleID:uint;
      
      public var mapType:int = 0;
      
      public var defaultPos:Point = new Point();
      
      public var gotoPos:Point = new Point();
      
      public var isAcceptLaba:Boolean = true;
      
      public function MapInfo()
      {
         super();
      }
      
      public static function setForConfig(param1:MapInfo) : void
      {
         param1.name = MapXMLInfo.getName(param1.id);
         param1.defaultPos = MapXMLInfo.getDefaultPos(param1.id);
         param1.defaultPos = GeomUtil.getCirclePoint(param1.defaultPos,int(Math.random() * 360),10);
         param1.gotoPos = param1.defaultPos.clone();
         param1.isAcceptLaba = MapXMLInfo.getIsAcceptLaba(param1.id);
      }
      
      public static function setForXML(param1:MapInfo, param2:XML) : void
      {
         var name:String = null;
         var envSoundList:XMLList = null;
         var info:MapInfo = param1;
         var data:XML = param2;
         var item:XML = data;
         if("@name" in item)
         {
            name = String(item.@name);
            if(name != "")
            {
               info.name = name;
            }
         }
         item = item.elements(MapConfigUtil.ENTRIES)[0];
         if(item)
         {
            if(MapConfigUtil.NODE in item)
            {
               item = item.elements(MapConfigUtil.NODE).(@fromMap == info.prevID)[0];
               if(item)
               {
                  info.gotoPos = XMLUitl.toPoint(item.@pos);
               }
            }
         }
         if(Capabilities.hasMP3)
         {
            praseSound(SoundManager.bgPlayer,data.elements(MapConfigUtil.SOUND));
            envSoundList = data.elements(MapConfigUtil.ENV_SOUND);
            if(envSoundList.length() > 0)
            {
               praseSound(SoundManager.envPlayer,data.elements(MapConfigUtil.ENV_SOUND));
            }
            else
            {
               SoundManager.envPlayer.stop();
            }
         }
      }
      
      private static function praseSound(param1:ListSoundPlayer, param2:XMLList) : void
      {
         var list:Array = null;
         var item:XML = null;
         var isUpdate:Boolean = false;
         var obj:Object = null;
         var url:String = null;
         var soundTimer:uint = 0;
         var soundPlayer:ListSoundPlayer = param1;
         var soundXMLList:XMLList = param2;
         if(soundXMLList.length() > 0)
         {
            list = [];
            for each(item in soundXMLList)
            {
               url = String(item.@url);
               if(url != "" && url != null)
               {
                  list.push({
                     "url":ClientConfig.getSoundMap(url),
                     "rep":Number(item.@repInv)
                  });
               }
            }
            isUpdate = false;
            for each(obj in list)
            {
               if(!soundPlayer.hasUrl(obj.url))
               {
                  isUpdate = true;
                  break;
               }
            }
            if(isUpdate)
            {
               soundPlayer.clear();
               soundTimer = setTimeout(function():void
               {
                  clearTimeout(soundTimer);
                  for each(obj in list)
                  {
                     soundPlayer.addUrl(obj.url,obj.rep);
                  }
                  soundPlayer.play();
               },1000);
            }
            else
            {
               for each(obj in list)
               {
                  soundPlayer.updateInterval(obj.url,obj.rep);
               }
            }
         }
         else
         {
            soundPlayer.clear();
         }
      }
   }
}

