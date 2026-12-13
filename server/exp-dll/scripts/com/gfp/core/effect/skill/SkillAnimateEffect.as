package com.gfp.core.effect.skill
{
   import com.gfp.core.config.ClientConfig;
   import com.gfp.core.effect.BaseEffect;
   import com.gfp.core.events.UILoadEvent;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.map.MapManager;
   import com.gfp.core.model.IActionSprite;
   import com.gfp.core.model.MapModel;
   import com.gfp.core.ui.UILoader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import org.taomee.utils.DisplayUtil;
   
   public class SkillAnimateEffect extends BaseEffect
   {
      
      private static const TOP_LAYER:int = 0;
      
      private static const SCENE_LAYER:int = 1;
      
      protected var loader:UILoader;
      
      protected var animat:MovieClip;
      
      protected var _layer:int;
      
      protected var _center:Boolean;
      
      protected var _availableWidth:int;
      
      protected var _availableHeight:int;
      
      protected var _playMovieOnce:Boolean;
      
      public function SkillAnimateEffect(param1:IActionSprite = null, param2:int = 1000, param3:int = 0)
      {
         if(param2 == -1)
         {
            this._playMovieOnce = true;
            param2 == int.MAX_VALUE;
         }
         super(param1,param2,param3);
      }
      
      override protected function doStart() : void
      {
         var _loc1_:Array = _params.toString().split(",");
         if(_loc1_.length)
         {
            this.loader = new UILoader(ClientConfig.getSkillEffect(_loc1_[0].toString()));
            this.loader.addEventListener(UILoadEvent.COMPLETE,this.onLoaded);
            this.loader.load();
            this._layer = int(_loc1_[1]);
            this._center = _loc1_.length > 2 && _loc1_[2].toString().toLocaleLowerCase() == "true";
            if(this._center)
            {
               this._availableWidth = int(_loc1_[3]);
               this._availableHeight = int(_loc1_[4]);
            }
         }
         else
         {
            this.destroy();
         }
      }
      
      protected function onLoaded(param1:Event) : void
      {
         var _loc2_:MapModel = null;
         this.animat = this.loader.content as MovieClip;
         this.loader.removeEventListener(UILoadEvent.COMPLETE,this.onLoaded);
         if(this.animat == null)
         {
            return;
         }
         if(this._playMovieOnce)
         {
            this.animat.addFrameScript(this.animat.totalFrames - 1,this.destroy);
         }
         if(this._layer == SCENE_LAYER)
         {
            _loc2_ = MapManager.currentMap;
            if(_loc2_)
            {
               _loc2_.contentLevel.addChildAt(this.animat,0);
               this.onPlaying(0);
            }
         }
         else
         {
            LayerManager.topLevel.addChild(this.animat);
         }
         if(this._center)
         {
            this.animat.x = LayerManager.stageWidth - this._availableWidth >> 1;
            this.animat.y = LayerManager.stageHeight - this._availableHeight >> 1;
         }
      }
      
      override protected function onPlaying(param1:int) : void
      {
         var _loc2_:MapModel = null;
         if(this._layer == SCENE_LAYER && Boolean(this.animat))
         {
            _loc2_ = MapManager.currentMap;
            if(_loc2_)
            {
               this.animat.x = -_loc2_.root.x;
               this.animat.y = -_loc2_.root.y;
            }
         }
      }
      
      protected function destroyMovie() : void
      {
         if(this.animat)
         {
            this.animat.stop();
            DisplayUtil.removeForParent(this.animat);
            this.animat = null;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.destroyMovie();
         if(this.loader)
         {
            this.loader.removeEventListener(UILoadEvent.COMPLETE,this.onLoaded);
            this.loader.destroy(true);
         }
      }
   }
}

