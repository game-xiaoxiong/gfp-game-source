package org.taomee.net.tmf
{
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   
   public class TmfByteArray extends ByteArray
   {
      
      public function TmfByteArray(param1:IDataInput)
      {
         super();
         endian = param1.endian;
         param1.readBytes(this,bytesAvailable);
      }
   }
}

