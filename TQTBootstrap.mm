#import "TQTMod.h"
#import "TQTMenuViewController.h"

double TQTModVersionNumber = 1.0;
const unsigned char TQTModVersionString[] = "1.0.0";

@implementation TQTBootstrap {
    __weak UIWindow *_hostWindow;
    UIButton *_floatingButton;
    UIViewController *_menuController;
    BOOL _installed;
}

+ (instancetype)shared {
    static TQTBootstrap *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{ instance = [TQTBootstrap new]; });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(handleUninstallRequest:)
                                                     name:@"TQTModUninstallRequested"
                                                   object:nil];
    }
    return self;
}

- (void)handleUninstallRequest:(NSNotification *)notification {
    dispatch_async(dispatch_get_main_queue(), ^{ [self uninstall]; });
}

- (void)installInWindow:(UIWindow *)window {
    NSAssert(NSThread.isMainThread, @"Call installInWindow: on the main thread.");
    if (!window || _installed) return;
    _hostWindow = window;
    _installed = YES;

    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    button.frame = CGRectMake(MAX(12, window.bounds.size.width - 78),
                              window.safeAreaInsets.top + 100, 62, 62);
    button.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleBottomMargin;
    button.layer.cornerRadius = 31;
    button.layer.borderWidth = 2.5;
    button.layer.borderColor = [UIColor colorWithRed:0.88 green:0.68 blue:0.25 alpha:1].CGColor;
    button.backgroundColor = [UIColor colorWithRed:0.12 green:0.10 blue:0.07 alpha:0.96];
    button.layer.shadowColor = [UIColor colorWithRed:0.95 green:0.72 blue:0.25 alpha:1].CGColor;
    button.layer.shadowOpacity = 0.7;
    button.layer.shadowRadius = 12;
    [button setTitle:@"TQT" forState:UIControlStateNormal];
    [button setTitleColor:[UIColor colorWithRed:1 green:0.82 blue:0.42 alpha:1] forState:UIControlStateNormal];
    button.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    [button addTarget:self action:@selector(toggleMenu) forControlEvents:UIControlEventTouchUpInside];

    UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(dragButton:)];
    [button addGestureRecognizer:pan];
    [window addSubview:button];
    _floatingButton = button;
}

- (void)toggleMenu {
    if (!_hostWindow) return;
    if (_menuController.view.superview) {
        [_menuController.view removeFromSuperview];
        _menuController = nil;
        return;
    }
    TQTMenuViewController *menu = [TQTMenuViewController new];
    menu.view.frame = CGRectMake(20, 100, MIN(340, _hostWindow.bounds.size.width - 40), 420);
    menu.view.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin;
    [_hostWindow addSubview:menu.view];
    _menuController = menu;
}

- (void)dragButton:(UIPanGestureRecognizer *)gesture {
    UIView *view = gesture.view;
    CGPoint delta = [gesture translationInView:view.superview];
    view.center = CGPointMake(view.center.x + delta.x, view.center.y + delta.y);
    [gesture setTranslation:CGPointZero inView:view.superview];
}

- (void)uninstall {
    NSAssert(NSThread.isMainThread, @"Call uninstall on the main thread.");
    [_menuController.view removeFromSuperview];
    [_floatingButton removeFromSuperview];
    _menuController = nil;
    _floatingButton = nil;
    _hostWindow = nil;
    _installed = NO;
}
@end
