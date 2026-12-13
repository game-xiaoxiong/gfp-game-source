package
{
   import flash.external.ExternalInterface;
   
   public class WebTraceLog
   {
      
      public function WebTraceLog()
      {
         super();
      }
      
      public static function log(... rest) : void
      {
         if(ExternalInterface.available)
         {
            ExternalInterface.call("trace_log",rest);
         }
      }
   }
}

