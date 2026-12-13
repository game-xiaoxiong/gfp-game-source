package com.gfp.core.player
{
   import com.gfp.core.cache.ActionSpngInfo;
   import com.gfp.core.config.xml.ItemXMLInfo;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.utils.Logger;
   import org.taomee.player.data.FrameInfo;
   
   public class SinEquipPlayer extends BaseBitmapPlayer
   {
      
      public var equipPart:int;
      
      private var _layer:int;
      
      private var _roleType:uint;
      
      public function SinEquipPlayer(param1:int, param2:int = 1, param3:uint = 0)
      {
         super(MainManager.timeRate);
         this.equipPart = param1;
         this._layer = param2;
         this._roleType = param3;
      }
      
      public function setView(param1:uint, param2:uint) : void
      {
         var _loc3_:String = null;
         _loc3_ = ItemXMLInfo.getItemActionPath(param2,param1);
         if(_loc3_ == _url && _actionID == param2)
         {
            return;
         }
         _actionID = param2;
         setRes(_loc3_);
      }
      
      override protected function updateInfo(param1:ActionSpngInfo) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:Vector.<FrameInfo> = null;
         var _loc4_:String = null;
         super.updateInfo(param1);
         if(_info)
         {
            ++_info.count;
            if(_info.bmpMap == null)
            {
               Logger.error(this,"装备：" + _info.url + "资源出错");
               return;
            }
            _loc2_ = this._layer * 1000000 + _actionID;
            if(_info.bmpMap.hasOwnProperty(_loc2_.toString()))
            {
               _loc3_ = _info.bmpMap[_loc2_.toString()];
            }
            else if(_info.actionArr.length == 1 && _actionID > 10003)
            {
               for(_loc4_ in _info.bmpMap)
               {
                  _loc2_ = uint(_loc4_);
                  if(uint(_loc2_ / 1000000) == this._layer)
                  {
                     _loc3_ = _info.bmpMap[_loc4_];
                     break;
                  }
               }
            }
            setSheets(_loc3_);
         }
         play();
      }
      
      override public function setDefault() : void
      {
         setSheets(null);
         play();
      }
      
      override protected function onLoadError(param1:String) : void
      {
         super.onLoadError(param1);
         Logger.error(this,"缺少装备：" + param1);
      }
   }
}

