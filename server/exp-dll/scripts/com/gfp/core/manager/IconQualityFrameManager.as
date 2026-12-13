package com.gfp.core.manager
{
   import com.gfp.core.config.xml.ItemXMLInfo;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import org.taomee.utils.DisplayUtil;
   
   public class IconQualityFrameManager
   {
      
      public static const FRAME_SIZE:uint = 44;
      
      public static const QUALITY_TYPE_CIRCLE:String = "circle";
      
      public function IconQualityFrameManager()
      {
         super();
      }
      
      public static function add(param1:Sprite, param2:uint, param3:Number = 1, param4:Number = 1, param5:String = "", param6:Number = 1) : void
      {
         var _loc7_:uint = uint(ItemXMLInfo.getQualityLevel(param2));
         addByQuality(param1,_loc7_,param3,param4,param5,param6);
      }
      
      public static function addByQuality(param1:Sprite, param2:uint, param3:Number = 1, param4:Number = 1, param5:String = "", param6:Number = 1) : void
      {
         var _loc7_:MovieClip = null;
         param2 = Math.max(param2,1);
         if(param5 != "")
         {
            _loc7_ = UIManager.getMovieClip("Icon_Qua_" + param5 + "_" + param2.toString());
         }
         else
         {
            _loc7_ = UIManager.getMovieClip("Icon_Qua_" + param2.toString());
         }
         _loc7_.x = param3;
         _loc7_.y = param4;
         _loc7_.name = "quaframe";
         _loc7_.scaleX = _loc7_.scaleY = param6;
         param1.addChild(_loc7_);
      }
      
      public static function remove(param1:Sprite) : void
      {
         var _loc2_:MovieClip = null;
         if(param1)
         {
            _loc2_ = param1.getChildByName("quaframe") as MovieClip;
            if(_loc2_)
            {
               DisplayUtil.removeForParent(_loc2_);
               _loc2_ = null;
            }
         }
      }
   }
}

