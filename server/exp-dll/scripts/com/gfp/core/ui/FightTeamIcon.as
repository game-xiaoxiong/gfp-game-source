package com.gfp.core.ui
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.manager.FightTeamsManager;
   import com.gfp.core.manager.MainManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.map.MapType;
   import com.gfp.core.utils.UploadImageUtil;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class FightTeamIcon extends Sprite
   {
      
      private var _id:int = 0;
      
      private var _back:DisplayObject;
      
      private var _loadResultHandle:Function;
      
      public function FightTeamIcon(param1:Function = null)
      {
         this._loadResultHandle = param1;
         super();
      }
      
      public function set id(param1:int) : void
      {
         if(Boolean(MapManager.mapInfo) && MapManager.mapInfo.mapType == MapType.TRADE)
         {
            return;
         }
         if(UploadImageUtil.isFailIdExsit(UploadImageUtil.getRealIdLocation(param1)))
         {
            this._loadResultHandle && this._loadResultHandle(false);
            return;
         }
         if(this._id != param1)
         {
            this._id = param1;
            this.updateIcon();
         }
      }
      
      public function updateIcon() : void
      {
         this.clearIcon();
         if(this._id != 0)
         {
            SwfCache.getSwfInfo(UploadImageUtil.getReadIdUrl(this._id) + "?" + MainManager.loginTimeInSecond,this.onLoadComplete,this.onLoadError,"item");
         }
      }
      
      private function onLoadError(param1:String) : void
      {
         this._loadResultHandle && this._loadResultHandle(false);
         UploadImageUtil.setFailId(UploadImageUtil.getRealIdLocation(this._id));
      }
      
      private function onLoadComplete(param1:SwfInfo) : void
      {
         this._back = param1.content;
         this._back.y = -2;
         addChild(this._back);
         if(this._id == MainManager.actorInfo.fightTeamId && param1.content is Bitmap)
         {
            FightTeamsManager.instance.teamIconData = (param1.content as Bitmap).bitmapData;
         }
         this._loadResultHandle && this._loadResultHandle(true);
      }
      
      public function clearIcon() : void
      {
         SwfCache.cancel(UploadImageUtil.getReadIdUrl(this._id),this.onLoadComplete);
         DisplayUtil.removeForParent(this._back);
         this._back = null;
      }
   }
}

