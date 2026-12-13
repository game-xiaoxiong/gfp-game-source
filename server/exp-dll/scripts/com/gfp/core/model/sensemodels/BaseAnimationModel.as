package com.gfp.core.model.sensemodels
{
   public class BaseAnimationModel extends SightModel
   {
      
      public function BaseAnimationModel(param1:XML)
      {
         super(param1);
         nickText = "";
      }
      
      override public function initView() : void
      {
         super.initView();
         _view.play();
      }
   }
}

