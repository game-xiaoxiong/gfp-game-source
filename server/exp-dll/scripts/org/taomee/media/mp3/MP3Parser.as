package org.taomee.media.mp3
{
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.media.Sound;
   import flash.utils.ByteArray;
   import flash.utils.Endian;
   import org.taomee.ds.HashSet;
   
   public class MP3Parser extends EventDispatcher
   {
      
      private static const bitRates:Array = [-1,32,40,48,56,64,80,96,112,128,160,192,224,256,320,-1,-1,8,16,24,32,40,48,56,64,80,96,112,128,144,160,-1];
      
      private static const versions:Array = [2.5,-1,2,1];
      
      private static const samplingRates:Array = [44100,48000,32000];
      
      private var _data:ByteArray;
      
      private var _currentPosition:uint;
      
      private var _sampleRate:uint;
      
      private var _channels:uint;
      
      private var _version:uint;
      
      private var _loaderSet:HashSet = new HashSet();
      
      public function MP3Parser()
      {
         super();
      }
      
      public function destroy() : void
      {
         this._loaderSet = null;
         this._data = null;
      }
      
      public function parse(param1:ByteArray) : void
      {
         this._data = param1;
         this._currentPosition = this.getFirstHeaderPosition();
         this.generateSound();
      }
      
      private function generateSound() : Boolean
      {
         var _loc10_:Segment = null;
         var _loc1_:ByteArray = new ByteArray();
         _loc1_.endian = Endian.LITTLE_ENDIAN;
         var _loc2_:uint = 0;
         while(_loc2_ < SoundClassSwfByteCode.soundClassSwfBytes1.length)
         {
            _loc1_.writeByte(SoundClassSwfByteCode.soundClassSwfBytes1[_loc2_]);
            _loc2_++;
         }
         var _loc3_:uint = _loc1_.position;
         _loc1_.writeInt(0);
         _loc2_ = 0;
         while(_loc2_ < SoundClassSwfByteCode.soundClassSwfBytes2.length)
         {
            _loc1_.writeByte(SoundClassSwfByteCode.soundClassSwfBytes2[_loc2_]);
            _loc2_++;
         }
         var _loc4_:uint = _loc1_.position;
         _loc1_.writeInt(0);
         _loc1_.writeByte(1);
         _loc1_.writeByte(0);
         this.writeSwfFormatByte(_loc1_);
         var _loc5_:uint = _loc1_.position;
         _loc1_.writeInt(0);
         _loc1_.writeByte(0);
         _loc1_.writeByte(0);
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         while(true)
         {
            _loc10_ = this.getNextFrame();
            if(_loc10_ == null)
            {
               break;
            }
            _loc1_.writeBytes(_loc10_.data,_loc10_.start,_loc10_.length);
            _loc7_ += _loc10_.length;
            _loc6_++;
         }
         if(_loc7_ == 0)
         {
            return false;
         }
         _loc7_ += 2;
         var _loc8_:uint = _loc1_.position;
         _loc1_.position = _loc4_;
         _loc1_.writeInt(_loc7_ + 7);
         _loc1_.position = _loc5_;
         _loc1_.writeInt(_loc6_ * 1152);
         _loc1_.position = _loc8_;
         _loc2_ = 0;
         while(_loc2_ < SoundClassSwfByteCode.soundClassSwfBytes3.length)
         {
            _loc1_.writeByte(SoundClassSwfByteCode.soundClassSwfBytes3[_loc2_]);
            _loc2_++;
         }
         _loc1_.position = _loc3_;
         _loc1_.writeInt(_loc1_.length);
         _loc1_.position = 0;
         var _loc9_:Loader = new Loader();
         this._loaderSet.add(_loc9_);
         _loc9_.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onSwfCreated);
         _loc9_.loadBytes(_loc1_);
         return true;
      }
      
      private function onSwfCreated(param1:Event) : void
      {
         var _loc2_:LoaderInfo = param1.currentTarget as LoaderInfo;
         _loc2_.removeEventListener(Event.COMPLETE,this.onSwfCreated);
         this._loaderSet.remove(_loc2_.loader);
         var _loc3_:Class = _loc2_.applicationDomain.getDefinition("SoundClass") as Class;
         var _loc4_:Sound = new _loc3_();
         _loc2_.loader.unloadAndStop(true);
         dispatchEvent(new MP3Event(MP3Event.COMPLETE,_loc4_));
      }
      
      private function getFirstHeaderPosition() : uint
      {
         var _loc1_:uint = 0;
         var _loc2_:String = null;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         this._data.position = 0;
         while(this._data.position < this._data.length)
         {
            _loc1_ = this._data.position;
            _loc2_ = this._data.readMultiByte(3,"us-ascii");
            if(_loc2_ == "ID3")
            {
               this._data.position += 3;
               _loc4_ = (this._data.readByte() & 0x7F) << 21;
               _loc5_ = (this._data.readByte() & 0x7F) << 14;
               _loc6_ = (this._data.readByte() & 0x7F) << 7;
               _loc7_ = this._data.readByte() & 0x7F;
               _loc8_ = _loc7_ + _loc6_ + _loc5_ + _loc4_;
               _loc9_ = this._data.position + _loc8_;
               trace("Found id3v2 header, length " + _loc8_.toString(16) + " bytes. Moving to " + _loc9_.toString(16));
               this._data.position = _loc9_;
               _loc1_ = uint(_loc9_);
            }
            else
            {
               this._data.position = _loc1_;
            }
            _loc3_ = uint(this._data.readInt());
            if(this.isValidHeader(_loc3_))
            {
               this.parseHeader(_loc3_);
               this._data.position = _loc1_ + this.getFrameSize(_loc3_);
               if(this.isValidHeader(this._data.readInt()))
               {
                  return _loc1_;
               }
            }
         }
         throw new Error("Could not locate first header. This isn\'t an MP3 file");
      }
      
      private function getNextFrame() : Segment
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         this._data.position = this._currentPosition;
         while(this._currentPosition <= this._data.length - 4)
         {
            _loc1_ = uint(this._data.readInt());
            if(this.isValidHeader(_loc1_))
            {
               _loc2_ = this.getFrameSize(_loc1_);
               if(_loc2_ != 4294967295)
               {
                  this._data.position = this._currentPosition;
                  if(this._currentPosition + _loc2_ > this._data.length)
                  {
                     return null;
                  }
                  this._currentPosition += _loc2_;
                  return new Segment(this._data,this._data.position,_loc2_);
               }
            }
            this._currentPosition = this._data.position;
         }
         trace("passed eof");
         return null;
      }
      
      private function writeSwfFormatByte(param1:ByteArray) : void
      {
         var _loc2_:uint = 4 - 44100 / this._sampleRate;
         param1.writeByte((2 << 4) + (_loc2_ << 2) + (1 << 1) + (this._channels - 1));
      }
      
      private function parseHeader(param1:uint) : void
      {
         var _loc2_:uint = this.getModeIndex(param1);
         this._version = this.getVersionIndex(param1);
         var _loc3_:uint = this.getFrequencyIndex(param1);
         this._channels = _loc2_ > 2 ? 1 : 2;
         var _loc4_:Number = Number(versions[this._version]);
         var _loc5_:Array = [44100,48000,32000];
         this._sampleRate = _loc5_[_loc3_];
         switch(_loc4_)
         {
            case 2:
               this._sampleRate /= 2;
               break;
            case 2.5:
               this._sampleRate /= 4;
         }
      }
      
      private function getFrameSize(param1:uint) : uint
      {
         var _loc2_:uint = this.getVersionIndex(param1);
         var _loc3_:uint = this.getBitrateIndex(param1);
         var _loc4_:uint = this.getFrequencyIndex(param1);
         var _loc5_:uint = this.getPaddingBit(param1);
         var _loc6_:uint = this.getModeIndex(param1);
         var _loc7_:Number = Number(versions[_loc2_]);
         var _loc8_:uint = uint(samplingRates[_loc4_]);
         if(_loc8_ != this._sampleRate || this._version != _loc2_)
         {
            return 4294967295;
         }
         switch(_loc7_)
         {
            case 2:
               _loc8_ /= 2;
               break;
            case 2.5:
               _loc8_ /= 4;
         }
         var _loc9_:uint = (_loc7_ == 1 ? 0 : 1) * bitRates.length / 2;
         var _loc10_:uint = bitRates[_loc9_ + _loc3_] * 1000;
         return uint((_loc7_ == 1 ? 144 : 72) * _loc10_ / _loc8_ + _loc5_);
      }
      
      private function isValidHeader(param1:uint) : Boolean
      {
         return (this.getFrameSync(param1) & 0x07FF) == 2047 && (this.getVersionIndex(param1) & 3) != 1 && (this.getLayerIndex(param1) & 3) != 0 && (this.getBitrateIndex(param1) & 0x0F) != 0 && (this.getBitrateIndex(param1) & 0x0F) != 15 && (this.getFrequencyIndex(param1) & 3) != 3 && (this.getEmphasisIndex(param1) & 3) != 2;
      }
      
      private function getFrameSync(param1:uint) : uint
      {
         return uint(param1 >> 21 & 0x07FF);
      }
      
      private function getVersionIndex(param1:uint) : uint
      {
         return uint(param1 >> 19 & 3);
      }
      
      private function getLayerIndex(param1:uint) : uint
      {
         return uint(param1 >> 17 & 3);
      }
      
      private function getBitrateIndex(param1:uint) : uint
      {
         return uint(param1 >> 12 & 0x0F);
      }
      
      private function getFrequencyIndex(param1:uint) : uint
      {
         return uint(param1 >> 10 & 3);
      }
      
      private function getPaddingBit(param1:uint) : uint
      {
         return uint(param1 >> 9 & 1);
      }
      
      private function getModeIndex(param1:uint) : uint
      {
         return uint(param1 >> 6 & 3);
      }
      
      private function getEmphasisIndex(param1:uint) : uint
      {
         return uint(param1 & 3);
      }
   }
}

