package com.gfp.core.info.fight
{
   import com.gfp.core.info.UserInfo;
   import org.taomee.ds.HashMap;
   
   public class MapOgreListInfo
   {
      
      public var mapId:uint;
      
      private var _ogreList:HashMap;
      
      public function MapOgreListInfo(param1:uint)
      {
         super();
         this.mapId = param1;
         this._ogreList = new HashMap();
      }
      
      public function addOgre(param1:UserInfo) : void
      {
         this._ogreList.add(param1.roleType,param1);
      }
      
      public function get ogreList() : Vector.<UserInfo>
      {
         var _loc3_:Object = null;
         var _loc1_:Vector.<UserInfo> = new Vector.<UserInfo>();
         var _loc2_:Array = this._ogreList.getKeys();
         for each(_loc3_ in _loc2_)
         {
            _loc1_.push(this._ogreList.getValue(_loc3_));
         }
         return _loc1_;
      }
   }
}

