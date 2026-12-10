# MP84

This project aims to turn a TI-84 Plus CE graphing calculator into a usable music player. 
While it can't play MP3s, it can play a modified version of a .wav file

# Supported Music
This project supports music at 11.025kHz with an 8-bit signed sample depth
In the future higher frequencies and 16-bit samples may be supported. 

# File Format
Songs are split up into up to 10 Appvars, while the maximum file name length is 7 characters. 
This allows for automaticlly playing across the 64K appVar limit leading to songs of up to 640K being playable.
A valid song would have files like: 
- SOMESNG0
- SOMESNG1
and may continue until, in this example SOMESNG9. 
The file has the same endiness as the ez80, little endien. 
Each appVar must start with the ascii "MP84" to dennote that it is an MP84 Music File
After that, the next byte is a `uint_8` indicating the version of the file format. Currently the only accepted value is 0. 
## The following is for version identifier 0: 
Then, the next byte is another `uint_8` that represents a bitmask of possible flags
| bit(s) | Meaning |
| --- | ------- |
|  0  | If set, this is the first AppVar for a given track | 
|  1  | If set, this specifies the sample depth as signed 16-bit. If not set, this specifies the sample depth as signed 8-bit. Currently MP84 only supports the 8-bit mode | 
|  2 | If set, this indicates the file is compressed with zx7. This is currently not supported. |
|  3-7 | RESERVED | 
Do note that flags 1 and 2 must be the same for every AppVar along a given track. 
If flag 0 is set:
The next byte is a length value from 0-255. 0 indicates no title is provided. 
The next N bytes as specified by this length are an ASCII string of the title. 
The next 2 bytes (`uint_16`) specifies the sample rate in Hz. 
For instance, for 11.025Khz, this would be 11025. 

If flag 0 is not set:
Then the next bytes until the end of the AppVar are raw samples