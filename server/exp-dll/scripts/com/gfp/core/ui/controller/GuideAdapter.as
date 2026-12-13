package com.gfp.core.ui.controller
{
   import com.gfp.core.info.GuideInfo;
   import com.gfp.core.info.GuideNodeInfo;
   import com.gfp.core.ui.component.GuidePanel;
   import com.gfp.core.xmlconfig.GuideXmlInfo;
   
   public class GuideAdapter
   {
      
      private var _id:int;
      
      private var _info:GuideNodeInfo;
      
      private var _callBack:Function;
      
      private var _panel:GuidePanel;
      
      private var _currentStep:GuideInfo;
      
      public function GuideAdapter(param1:int, param2:Function = null)
      {
         super();
         this._info = GuideXmlInfo.getInfo(param1);
         this._callBack = param2;
      }
      
      public function show() : void
      {
         if(this._panel == null)
         {
            this._panel = new GuidePanel();
         }
         this._currentStep = this._info.nodes[0];
         this._panel.show(this._currentStep,this.stepComplete);
      }
      
      private function stepComplete(param1:GuideInfo) : void
      {
         if(this._callBack != null)
         {
            this._callBack(this._info,param1);
         }
         if(param1.nextInfo)
         {
            if(param1.quickShow)
            {
               this._currentStep = param1.nextInfo;
               this._panel.show(this._currentStep,this.stepComplete);
            }
         }
         else
         {
            this.destory();
         }
      }
      
      public function nextStep() : void
      {
         if(this._currentStep.nextInfo)
         {
            this._currentStep = this._currentStep.nextInfo;
            this._panel.hide();
            this._panel.show(this._currentStep,this.stepComplete);
         }
         else
         {
            this.destory();
         }
      }
      
      public function destory() : void
      {
         if(this._panel)
         {
            this._panel.destroy();
            this._panel = null;
         }
      }
      
      public function get currentStep() : GuideInfo
      {
         return this._currentStep;
      }
   }
}

