package com.gfp.core.model
{
   import flash.display.Sprite;
   import flash.geom.Point;
   import org.taomee.utils.DisplayUtil;
   
   public class GodShowModel extends Sprite
   {
      
      private var _godModel:CustomUserModel;
      
      private var _roleType:int;
      
      public function GodShowModel(param1:int)
      {
         super();
         this._roleType = param1;
         this.createModal();
      }
      
      private function createModal() : void
      {
         this.clearModel();
         this._godModel = new CustomUserModel(this._roleType);
         this._godModel.show(new Point(0,0),this);
         this._godModel.hideShadow();
         this._godModel.mouseEnabled = false;
         switch(this._roleType)
         {
            case 9005:
               this._godModel.getContent().y = -22;
               break;
            case 9012:
               this._godModel.getContent().y = 20;
               break;
            case 9013:
               this._godModel.getContent().y = 28;
               break;
            case 9014:
               this._godModel.getContent().y = -10;
               break;
            case 9008:
               this._godModel.getContent().y = -10;
               break;
            case 9015:
               this._godModel.getContent().y = 44;
               break;
            case 9016:
               this._godModel.getContent().y = 17;
               break;
            case 9017:
               this._godModel.getContent().y = 28;
               break;
            case 9018:
               this._godModel.getContent().y = -10;
               break;
            case 9025:
               this._godModel.getContent().y = 32;
               break;
            case 9026:
               this._godModel.getContent().y = -63;
               break;
            case 9027:
               this._godModel.getContent().y = 24;
               break;
            case 9028:
               this._godModel.getContent().y = 17;
         }
      }
      
      private function clearModel() : void
      {
         if(this._godModel)
         {
            DisplayUtil.removeForParent(this._godModel);
            this._godModel.destroy();
            this._godModel = null;
         }
      }
      
      public function destroy() : void
      {
         this.clearModel();
      }
   }
}

