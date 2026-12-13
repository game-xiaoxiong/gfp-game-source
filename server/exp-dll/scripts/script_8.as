include "sample/MEncrypt/ptr2funInit.as";
include "sample/MEncrypt/threadArbMutexLock.as";
include "sample/MEncrypt/threadArbMutexUnlock.as";
include "sample/MEncrypt/threadArbCondsNotify.as";
include "sample/MEncrypt/threadArbCondWait.as";
include "sample/MEncrypt/yield.as";
include "sample/MEncrypt/newThread.as";
include "sample/MEncrypt/sbrk.as";

§__force_ordering_ns_4e902a51-5514-438c-838c-60e190109bb1§;
if(!ptr2fun_init.length)
{
   ptr2fun_init[0] = function():void
   {
      throw new Error("null function pointer called");
   };
   ptr2fun_init.length = 1;
}
var _temp_13:* = this;
ram_init;
_temp_13;
ram_init.endian = Endian.LITTLE_ENDIAN;
if(ram_init.length < domainClass.MIN_DOMAIN_MEMORY_LENGTH)
{
   ram_init.length = domainClass.MIN_DOMAIN_MEMORY_LENGTH;
}
domainClass.currentDomain.domainMemory = ram_init;

