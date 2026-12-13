package com.gfp.core.manager
{
   import com.gfp.core.info.ConvertMovieInfo;
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import org.taomee.player.data.FrameInfo;
   
   public class ConvertMovieClipManager
   {
      
      private static var _manager:ConvertMovieClipManager;
      
      private var _data:Dictionary;
      
      public function ConvertMovieClipManager()
      {
         super();
         this._data = new Dictionary();
      }
      
      public static function getInstance() : ConvertMovieClipManager
      {
         if(_manager == null)
         {
            _manager = new ConvertMovieClipManager();
         }
         return _manager;
      }
      
      public function disposeData() : void
      {
         var _loc1_:ConvertMovieInfo = null;
         if(this._data)
         {
            for each(_loc1_ in this._data)
            {
               if(_loc1_)
               {
                  _loc1_.destory();
                  this._data[_loc1_.id] = null;
               }
            }
         }
         this._data = new Dictionary();
      }
      
      public function getPlayerDataById(param1:String, param2:MovieClip = null) : ConvertMovieInfo
      {
         var _loc3_:ConvertMovieInfo = this._data[param1] as ConvertMovieInfo;
         if(!_loc3_ && Boolean(param2))
         {
            param2.gotoAndStop(1);
            _loc3_ = new ConvertMovieInfo();
            _loc3_.id = param1;
            _loc3_.data = new Vector.<FrameInfo>();
            _loc3_.totalFrame = param2.totalFrames;
            this._data[param1] = _loc3_;
         }
         return _loc3_;
      }
      
      public function pushInfo(param1:ConvertMovieInfo) : void
      {
         this._data[param1.id] = param1;
      }
      
      public function isIdExsit(param1:String) : Boolean
      {
         if(this._data[param1])
         {
            return true;
         }
         return false;
      }
   }
}

