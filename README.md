#  DomainDisruptor

A tweak to block iOS apps from contacting certain domains or URLs to block ads, tracking and other nuisances.

## Build 
### Requirements

* Theos
* Theos Jailed

### Instructions

* Clone this repository with git
* Edit URLs.h to choose which domains or URLs to block. It's currently set to some ad domains specific to the app I am using the tweak on. 
    * Every time the app tries to make a network request this tweak will check it. If the request contains text from any string in URLs.h it will fail.
    * You can take a large list of domains like [OISD](https://small.oisd.nl/domainswild2) (though this one might be a little too big), remove the comments at the top, use a find tool to replace `\n` with `",\n@"`, then fix the beginning and ending lines, and this should give you a list you can put in the URLs.h file.
    * A tweak like [PrisonFLEX](https://github.com/temp1122-sys/PrisonFLEX) or AutoFLEX is a good way to see what URLs or domains you want to block.
* `cd` to the directory containing the code
* Run `make`
* The compiled dylib will be in .theos/obj/debug/arm64


## Credit

* Thanks to JeffreyCA, since this is almost entirely adapted from [Apollo-ImprovedCustomApi](https://github.com/JeffreyCA/Apollo-ImprovedCustomApi), just simplified to work for other apps.
