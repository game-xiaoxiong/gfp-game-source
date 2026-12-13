package com.gfp.core.player
{
   import com.gfp.core.cache.SwfCache;
   import com.gfp.core.cache.SwfInfo;
   import com.gfp.core.info.ConvertMovieInfo;
   import com.gfp.core.manager.ConvertMovieClipManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import org.taomee.utils.DisplayUtil;
   import org.taomee.utils.Tick;
   
   public class RunningBitmapMovieClip
   {
      
      private var _url:String;
      
      private var _mc:MovieClip;
      
      private var _simPlayer:MovieFramePlayer;
      
      private var _parent:DisplayObjectContainer;
      
      private var _onComplete:Function;
      
      public function RunningBitmapMovieClip(param1:String, param2:DisplayObjectContainer, param3:Function)
      {
         super();
         this._url = param1;
         this._parent = param2;
         this._onComplete = param3;
         if(!ConvertMovieClipManager.getInstance().isIdExsit(this._url))
         {
            SwfCache.getSwfInfo(param1,this.onComplete);
         }
         else
         {
            this.useInfoMovie(ConvertMovieClipManager.getInstance().getPlayerDataById(this._url,null),null);
         }
      }
      
      public function onComplete(param1:SwfInfo) : void
      {
         this._mc = param1.content as MovieClip;
         var _loc2_:ConvertMovieInfo = ConvertMovieClipManager.getInstance().getPlayerDataById(this._url,this._mc);
         this.useInfoMovie(_loc2_,this._mc);
      }
      
      private function useInfoMovie(param1:ConvertMovieInfo, param2:MovieClip = null) : void
      {
         this._simPlayer = new MovieFramePlayer(param1,param2);
         this._simPlayer.addEventListener(Event.COMPLETE,this.onPlayOver);
         this._parent.addChild(this._simPlayer);
         this._simPlayer.play();
         Tick.instance.addCallback(this.onTick);
      }
      
      private function onPlayOver(param1:Event) : void
      {
         if(Boolean(this._onComplete))
         {
            this._onComplete();
         }
      }
      
      private function onTick(param1:uint) : void
      {
         if(this._simPlayer)
         {
            this._simPlayer.render();
         }
      }
      
      public function dispose() : void
      {
         if(this._simPlayer)
         {
            this._simPlayer.removeEventListener(Event.COMPLETE,this.onPlayOver);
            this._simPlayer = null;
         }
         DisplayUtil.removeForParent(this._simPlayer);
         this._parent = null;
         Tick.instance.removeCallback(this.onTick);
         SwfCache.cancel(this._url,this.onComplete);
      }
   }
}

