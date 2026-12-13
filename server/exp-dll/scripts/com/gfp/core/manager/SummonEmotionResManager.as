package com.gfp.core.manager
{
   import com.gfp.core.config.ClientConfig;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.net.URLRequest;
   import org.taomee.utils.Utils;
   
   public class SummonEmotionResManager
   {
      
      private static var _instance:SummonEmotionResManager;
      
      private static var _loader:Loader;
      
      private var _isLoadComplere:Boolean;
      
      public function SummonEmotionResManager()
      {
         super();
         _loader = new Loader();
         _loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onLoadComplete);
         _loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.onIoError);
         _loader.load(new URLRequest(ClientConfig.getUI("summonEmotion")));
      }
      
      public static function get instance() : SummonEmotionResManager
      {
         if(_instance == null)
         {
            _instance = new SummonEmotionResManager();
         }
         return _instance;
      }
      
      private function onIoError(param1:IOErrorEvent) : void
      {
      }
      
      private function onLoadComplete(param1:Event) : void
      {
         this._isLoadComplere = true;
      }
      
      public function getMovieClip(param1:String) : MovieClip
      {
         if(this._isLoadComplere)
         {
            return Utils.getMovieClipFromLoader(param1,_loader);
         }
         return new MovieClip();
      }
      
      public function get isLoadComplere() : Boolean
      {
         return this._isLoadComplere;
      }
   }
}

