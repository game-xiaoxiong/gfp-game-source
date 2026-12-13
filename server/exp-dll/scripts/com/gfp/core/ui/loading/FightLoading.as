package com.gfp.core.ui.loading
{
   import com.gfp.core.config.WordConfig;
   import com.gfp.core.controller.KeyController;
   import com.gfp.core.manager.LayerManager;
   import com.gfp.core.manager.ServerBuffManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class FightLoading extends TitlePercentLoading implements ILoading
   {
      
      private static const KEY:String = "FightLoading";
      
      private var _mcPersonal:Sprite;
      
      public function FightLoading(param1:Sprite, param2:DisplayObjectContainer, param3:String = "Loading...", param4:Boolean = false)
      {
         super(param2,param3,param4);
         this._mcPersonal = param1;
      }
      
      override protected function getTips() : Array
      {
         return WordConfig.tollgate.concat();
      }
      
      override public function show() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(Boolean(this._mcPersonal) && Boolean(_parent))
         {
            if(this._mcPersonal["cjMC"])
            {
               if(ServerBuffManager.instance.keyBoardControlType == KeyController.CONTROL_WASD)
               {
                  this._mcPersonal["cjMC"]["c"].visible = false;
               }
               else
               {
                  this._mcPersonal["cjMC"]["j"].visible = false;
               }
            }
            _parent.addChild(_loadingBar);
            this._mcPersonal.y = 98;
            _parent.addChild(this._mcPersonal);
            if(LayerManager.stageWidth > 960 || LayerManager.stageHeight > 560)
            {
               _loc1_ = LayerManager.stageWidth / 960;
               _loc2_ = LayerManager.stageHeight / 560;
               this._mcPersonal.scaleX = _loc1_;
               this._mcPersonal.scaleY = _loc2_;
               this._mcPersonal.y *= _loc2_;
               _loadingBar["upMC"].scaleX = _loc1_;
               _loadingBar["upMC"].scaleY = _loc2_;
               _loadingBar["downMC"].scaleX = _loc1_;
               _loadingBar["downMC"].scaleY = _loc2_;
               _loadingBar["downMC"].y *= _loc2_;
               _loc3_ = (LayerManager.stageWidth - _loadingBar["loadingbarBg"].width) * 0.5 - _loadingBar["loadingbarBg"].x;
               _loc4_ = (_loc2_ - 1) * _loadingBar["loadingbarBg"].y - (_loc2_ - 1) * _loadingBar["loadingbarBg"].height;
               _loadingBar["loadingbarBg"].x += _loc3_;
               _loadingBar["loadingbarBg"].y += _loc4_;
               _loadingBar["tip_txt"].x += _loc3_;
               _loadingBar["tip_txt"].y += _loc4_;
               _loadingBar["loadingbar"].x += _loc3_;
               _loadingBar["loadingbar"].y += _loc4_;
            }
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         DisplayUtil.removeForParent(this._mcPersonal);
      }
      
      override public function destroy() : void
      {
         this._mcPersonal.cacheAsBitmap = false;
         DisplayUtil.removeForParent(this._mcPersonal);
         super.destroy();
      }
      
      override public function get key() : String
      {
         return KEY;
      }
   }
}

