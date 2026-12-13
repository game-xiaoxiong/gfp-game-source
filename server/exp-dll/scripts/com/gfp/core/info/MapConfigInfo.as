package com.gfp.core.info
{
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.utils.LineType;
   import com.gfp.core.utils.XMLUitl;
   import flash.geom.Point;
   
   public class MapConfigInfo
   {
      
      public var mapID:uint;
      
      protected var _mapName:String;
      
      public var pos:Point;
      
      public var minLV:uint;
      
      public var maxLV:uint;
      
      public var rootID:uint;
      
      public var landId:uint;
      
      public var resID:uint;
      
      public var isAcceptLaba:Boolean = true;
      
      public var lvRestrict:uint;
      
      public function MapConfigInfo()
      {
         super();
      }
      
      public function get mapName() : String
      {
         return this._mapName;
      }
      
      public function initForXml(param1:XML) : void
      {
         this.mapID = uint(param1.@id);
         if("@resID" in param1)
         {
            this.resID = uint(param1.@resID);
         }
         else
         {
            this.resID = this.mapID;
         }
         if(this.mapID == 70)
         {
            if(MainManager.loginInfo)
            {
               switch(MainManager.loginInfo.lineType)
               {
                  case LineType.LINE_TYPE_CT:
                     this._mapName = "寒辰吃海鲜 ";
                     break;
                  case LineType.LINE_TYPE_CNC:
                     this._mapName = "寒辰唱儿歌";
               }
            }
         }
         else
         {
            this._mapName = param1.@name;
         }
         this.pos = XMLUitl.toPoint(param1.@pos);
         this.minLV = uint(param1.@minLv);
         this.maxLV = uint(param1.@maxLv);
         this.rootID = uint(param1.@root);
         this.landId = uint(param1.@landId);
         this.isAcceptLaba = uint(param1.@isAcceptLaba) != 1;
         this.lvRestrict = uint(param1.@lvRestrict);
      }
   }
}

