#import <Foundation/Foundation.h>
#if TARGET_OS_IOS
#import <Flutter/Flutter.h>
#else
#import <FlutterMacOS/FlutterMacOS.h>
#endif

@interface FlutterOpenimSdkPlugin : NSObject<FlutterPlugin>
@end