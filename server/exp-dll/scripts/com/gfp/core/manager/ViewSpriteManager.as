package com.gfp.core.manager
{
   import com.gfp.core.ui.ViewSprite;
   import org.taomee.ds.HashSet;
   import org.taomee.utils.DisplayUtil;
   
   public class ViewSpriteManager
   {
      
      private static var _set:HashSet = new HashSet();
      
      public function ViewSpriteManager()
      {
         super();
      }
      
      public static function get length() : int
      {
         return _set.length;
      }
      
      public static function add(param1:ViewSprite) : void
      {
         _set.add(param1);
      }
      
      public static function remove(param1:ViewSprite) : Boolean
      {
         return _set.remove(param1);
      }
      
      public static function destroy() : void
      {
         _set.forEach(function(param1:ViewSprite):void
         {
            DisplayUtil.removeForParent(param1);
            param1.destroy();
            param1 = null;
         });
         _set.clear();
      }
   }
}

