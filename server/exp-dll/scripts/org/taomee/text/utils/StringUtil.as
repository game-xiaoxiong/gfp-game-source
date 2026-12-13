package org.taomee.text.utils
{
   public class StringUtil
   {
      
      private static const BR:String = "<br/>";
      
      private static const BR2:String = "<br />";
      
      private static const BR3:String = "<br>";
      
      public function StringUtil()
      {
         super();
      }
      
      public static function reviseText(param1:String) : String
      {
         param1 = StringUtil.remove(param1,"\r");
         param1 = StringUtil.remove(param1,"\n");
         return StringUtil.replace(param1,BR,"\n");
      }
      
      public static function reviseBr(param1:String) : String
      {
         param1 = StringUtil.replace(param1,BR2,BR);
         return StringUtil.replace(param1,BR3,BR);
      }
      
      public static function enterToBr(param1:String) : String
      {
         return StringUtil.replace(param1,"\n",BR);
      }
      
      public static function remove(param1:String, param2:String) : String
      {
         return StringUtil.replace(param1,param2,"");
      }
      
      public static function replace(param1:String, param2:String, param3:String) : String
      {
         return param1.split(param2).join(param3);
      }
   }
}

