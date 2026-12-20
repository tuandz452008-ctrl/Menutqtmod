#import "TQTMenuViewController.h"

@interface TQTMenuViewController ()
@property(nonatomic,strong) UISegmentedControl *tabs;
@property(nonatomic,strong) UILabel *sectionLabel;
@property(nonatomic,strong) UIStackView *optionsStack;
@end

@implementation TQTMenuViewController

- (UIColor *)gold { return [UIColor colorWithRed:0.91 green:0.70 blue:0.28 alpha:1]; }
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor colorWithRed:0.055 green:0.052 blue:0.045 alpha:0.98];
    self.view.layer.cornerRadius = 18;
    self.view.layer.borderWidth = 1.5;
    self.view.layer.borderColor = self.gold.CGColor;
    self.view.layer.shadowColor = self.gold.CGColor;
    self.view.layer.shadowOpacity = 0.25;
    self.view.layer.shadowRadius = 16;
    self.view.clipsToBounds = YES;

    UILabel *title = [UILabel new];
    title.text = @"TQT MOD  •  GOLD EDITION";
    title.textColor = self.gold;
    title.font = [UIFont boldSystemFontOfSize:17];
    title.textAlignment = NSTextAlignmentCenter;
    title.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:title];

    self.tabs = [[UISegmentedControl alloc] initWithItems:@[@"HOME", @"VISUAL", @"TOOLS", @"SET"]];
    self.tabs.selectedSegmentIndex = 0;
    self.tabs.selectedSegmentTintColor = [UIColor colorWithRed:0.42 green:0.31 blue:0.12 alpha:1];
    self.tabs.translatesAutoresizingMaskIntoConstraints = NO;
    [self.tabs addTarget:self action:@selector(tabChanged) forControlEvents:UIControlEventValueChanged];
    [self.view addSubview:self.tabs];

    self.sectionLabel = [UILabel new];
    self.sectionLabel.textColor = UIColor.whiteColor;
    self.sectionLabel.font = [UIFont boldSystemFontOfSize:15];
    self.sectionLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.sectionLabel];

    self.optionsStack = [[UIStackView alloc] init];
    self.optionsStack.axis = UILayoutConstraintAxisVertical;
    self.optionsStack.spacing = 13;
    self.optionsStack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.optionsStack];

    UIButton *close = [UIButton buttonWithType:UIButtonTypeSystem];
    [close setTitle:@"CLOSE" forState:UIControlStateNormal];
    [close setTitleColor:self.gold forState:UIControlStateNormal];
    close.titleLabel.font = [UIFont boldSystemFontOfSize:13];
    close.translatesAutoresizingMaskIntoConstraints = NO;
    [close addTarget:self action:@selector(closeMenu) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:close];

    [NSLayoutConstraint activateConstraints:@[
        [title.topAnchor constraintEqualToAnchor:self.view.topAnchor constant:17],
        [title.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:8],
        [title.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-8],
        [self.tabs.topAnchor constraintEqualToAnchor:title.bottomAnchor constant:16],
        [self.tabs.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:14],
        [self.tabs.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-14],
        [self.sectionLabel.topAnchor constraintEqualToAnchor:self.tabs.bottomAnchor constant:20],
        [self.sectionLabel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:18],
        [self.optionsStack.topAnchor constraintEqualToAnchor:self.sectionLabel.bottomAnchor constant:15],
        [self.optionsStack.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:18],
        [self.optionsStack.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-18],
        [close.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-15],
        [close.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor constant:-10]
    ]];
    [self renderTab:0];
}

- (void)tabChanged { [self renderTab:self.tabs.selectedSegmentIndex]; }

- (void)renderTab:(NSInteger)index {
    for (UIView *v in self.optionsStack.arrangedSubviews) {
        [self.optionsStack removeArrangedSubview:v]; [v removeFromSuperview];
    }
    NSArray *names = @[@"HOME", @"VISUAL", @"TOOLS", @"SETTINGS"];
    self.sectionLabel.text = names[index];
    NSArray *rows = @[
        @[@"Framework loaded", @"Demo mode enabled", @"Gold interface"],
        @[@"Gold accent", @"Floating control", @"Panel animation"],
        @[@"Haptic feedback", @"Demo notification", @"Reset demo state"],
        @[@"Save preferences", @"About TQT MOD", @"Uninstall menu"]
    ][index];

    for (NSString *name in rows) {
        if ([name isEqualToString:@"Uninstall menu"]) {
            UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
            [button setTitle:name forState:UIControlStateNormal];
            [button setTitleColor:self.gold forState:UIControlStateNormal];
            [button addTarget:self action:@selector(uninstallRequested) forControlEvents:UIControlEventTouchUpInside];
            [self.optionsStack addArrangedSubview:button];
        } else {
            UIStackView *row = [[UIStackView alloc] init];
            row.axis = UILayoutConstraintAxisHorizontal;
            row.alignment = UIStackViewAlignmentCenter;
            UILabel *label = [UILabel new];
            label.text = name; label.textColor = UIColor.whiteColor;
            label.font = [UIFont systemFontOfSize:14];
            UISwitch *toggle = [UISwitch new];
            toggle.onTintColor = self.gold;
            toggle.on = YES;
            [row addArrangedSubview:label];
            [row addArrangedSubview:[[UIView alloc] init]];
            [row addArrangedSubview:toggle];
            [self.optionsStack addArrangedSubview:row];
        }
    }
}

- (void)closeMenu { [self.view removeFromSuperview]; }
- (void)uninstallRequested {
    [[NSNotificationCenter defaultCenter] postNotificationName:@"TQTModUninstallRequested" object:nil];
    [self.view removeFromSuperview];
}
@end
