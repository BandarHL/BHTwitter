#import "HookHelpers.h"
#import "Navigation/BHTComposeButtonVisibility.h"
@interface TFNFloatingActionButton : UIView @end

%hook T1TabbedAppNavigationViewController
- (CGRect)_t1_floatingActionButtonFrame {
    return %orig;
}
- (void)_t1_setUpFloatingActionButton {
    %orig;
    BHTTrackComposeButtonOwner(self);
}
- (void)_t1_configureActionButtonForContext:(id)context animated:(BOOL)animated {
    %orig;
    BHTTrackComposeButtonOwner(self);
}
%end

%hook TFNFloatingActionButton
- (void)setHidden:(BOOL)hidden {
    %orig(BHTComposeButtonRequestedHidden((UIView*)self, hidden));
}
%end
