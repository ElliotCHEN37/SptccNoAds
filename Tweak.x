#import <UIKit/UIKit.h>

@interface JYMidBannerCell : UITableViewCell
@end

@interface JYBottomHuiViewCell : UITableViewCell
@end

@interface ZTBanner : UIView
@end

%hook JYMidBannerCell

- (void)setFrame:(CGRect)frame {
    frame.size.height = 0;
    %orig(frame);
    self.hidden = YES;
}

- (void)layoutSubviews {
    %orig;
    self.hidden = YES;
    for (UIView *subview in self.contentView.subviews) {
        subview.hidden = YES;
    }
}

%end

%hook JYBottomHuiViewCell

- (void)setFrame:(CGRect)frame {
    frame.size.height = 0;
    %orig(frame);
    self.hidden = YES;
}

- (void)layoutSubviews {
    %orig;
    self.hidden = YES;
    for (UIView *subview in self.contentView.subviews) {
        subview.hidden = YES;
    }
}

%end

%hook ZTBanner
- (id)initWithFrame:(CGRect)frame {
    return %orig(CGRectZero);
}
- (void)didMoveToWindow {
    %orig;
    self.hidden = YES;
    [self removeFromSuperview]; 
}

%end