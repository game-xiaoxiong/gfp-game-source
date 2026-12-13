package com.gfp.core.map
{
   import com.gfp.core.info.MapInfo;
   import com.gfp.core.utils.Logger;
   import org.taomee.utils.Utils;
   
   public class MapProcessConfig
   {
      
      private static var PATH:String = "com.gfp.app.mapProcess.MapProcess_";
      
      private var _currMap:BaseMapProcess;
      
      public function MapProcessConfig()
      {
         super();
      }
      
      public function configMap(param1:MapInfo) : void
      {
         var _loc2_:String = null;
         if(param1.id > MapManager.ID_MAX)
         {
            switch(param1.mapType)
            {
               case MapType.PVE:
               case MapType.PVP:
               case MapType.PVAI:
                  _loc2_ = PATH + param1.id.toString();
            }
            if(_loc2_ == null || _loc2_ == "")
            {
               return;
            }
         }
         else
         {
            _loc2_ = PATH + param1.id.toString();
         }
         var _loc3_:Class = Utils.getClass(_loc2_);
         if(_loc3_)
         {
            this._currMap = new _loc3_() as BaseMapProcess;
         }
         else
         {
            Logger.error(this,"没有对应的地图功能类");
         }
      }
      
      public function get currentMapProcess() : BaseMapProcess
      {
         return this._currMap;
      }
      
      public function destroy() : void
      {
         if(this._currMap)
         {
            this._currMap.destroy();
         }
         this._currMap = null;
      }
   }
}

