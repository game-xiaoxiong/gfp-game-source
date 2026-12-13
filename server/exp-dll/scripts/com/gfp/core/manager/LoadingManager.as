package com.gfp.core.manager
{
   import com.gfp.core.ui.loading.EmptyLoading;
   import com.gfp.core.ui.loading.ExpDreamLoading;
   import com.gfp.core.ui.loading.FightLoading;
   import com.gfp.core.ui.loading.ILoading;
   import com.gfp.core.ui.loading.LoadingType;
   import com.gfp.core.ui.loading.ShipToSpaceLoading;
   import com.gfp.core.ui.loading.TitlePercentLoading;
   import flash.display.DisplayObjectContainer;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.utils.Utils;
   
   public class LoadingManager
   {
      
      private static var _loader:Loader;
      
      public function LoadingManager()
      {
         super();
      }
      
      public static function setup(param1:Loader) : void
      {
         _loader = param1;
      }
      
      public static function get loader() : Loader
      {
         return _loader;
      }
      
      public static function getMovieClip(param1:String) : MovieClip
      {
         return Utils.getMovieClipFromLoader(param1,_loader);
      }
      
      public static function getSprite(param1:String) : Sprite
      {
         return Utils.getSpriteFromLoader(param1,_loader);
      }
      
      public static function getLoading(param1:int, param2:DisplayObjectContainer, param3:String = "Loading...", param4:Boolean = false) : ILoading
      {
         var _loc5_:ILoading = null;
         switch(param1)
         {
            case LoadingType.NO_ALL:
               _loc5_ = new EmptyLoading();
               break;
            case LoadingType.TITLE_AND_PERCENT:
               _loc5_ = new TitlePercentLoading(param2,param3,param4);
               break;
            case LoadingType.SHIP_TO_SPACE:
               _loc5_ = new ShipToSpaceLoading(param2,param3,param4);
               break;
            case LoadingType.EXP_DREAM:
               _loc5_ = new ExpDreamLoading(param2,param3,param4);
         }
         return _loc5_;
      }
      
      public static function getFightLoading(param1:Sprite, param2:DisplayObjectContainer, param3:String = "Loading...", param4:Boolean = false) : ILoading
      {
         return new FightLoading(param1,param2,param3,param4);
      }
   }
}

