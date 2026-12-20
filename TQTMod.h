#import <UIKit/UIKit.h>

FOUNDATION_EXPORT double TQTModVersionNumber;
FOUNDATION_EXPORT const unsigned char TQTModVersionString[];

@interface TQTBootstrap : NSObject
+ (instancetype)shared;
- (void)installInWindow:(UIWindow *)window;
- (void)uninstall;
@end
