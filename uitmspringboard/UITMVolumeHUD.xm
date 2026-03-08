#include <UIKit/UIKit.h>
#include "UITMVolumeHUD.h"

static NSBundle *uitmBundle;

@implementation UITMVolumeHUDViewController
- (id)init
{
    self = [super init];

    if(self) {
        [self setShowsProgress: YES];

        [self _updateImage];
        [self _updateLabels];
    }

    return self;
}

- (void)setProgress:(double)progress
{
    [super setProgress: progress];
    [self _updateImage];
    [self _updateLabels];
}

- (void)setHeadphonesPresent:(bool)present {
    if(self->_headphonesPresent != present) {
        self->_headphonesPresent = present;
        [self _updateLabels];
    }
}

- (void)_updateImage {
    UIImage *image;
    if(self.mode == 1) {
        [self setImage: [UIImage imageNamed: @"ringer"]];
    } else {
        NSInteger ori = [[UIApplication sharedApplication] userInterfaceLayoutDirection];
        if([self progress] >= [self.volumeControl volumeStepUp]) {
            if(ori == 1) {
                image = [UIImage imageNamed: @"speaker-RTL"];
            } else {
                image = [UIImage imageNamed: @"speaker"];
            }
        } else if(ori == 1) {
            image = [UIImage imageNamed: @"mute-RTL"];
        } else {
            image = [UIImage imageNamed: @"mute"];
        }
    }

    [self setImage: image];
}

- (void)_updateLabels
{
    NSString *title;
    NSString *subtitle;

    if (self.mode == 1) {
        SBTelephonyManager *telephonyManager = [%c(SBTelephonyManager) sharedTelephonyManager];
        
        if([telephonyManager hasCellularTelephony]) {
            title = [uitmBundle localizedStringForKey:@"RINGER_VOLUME" 
                value:nil table:@"SpringBoard"];
        } else {
            title = [uitmBundle localizedStringForKey:@"SOUND_EFFECTS_VOLUME" 
                value:nil table:@"SpringBoard"];
        }
    } else {
        if(self.mode == 3) {
            title = [uitmBundle localizedStringForKey:@"BLUETOOTH_VOLUME" 
                value:nil table:@"SpringBoard"];
        } else {
            title = [uitmBundle localizedStringForKey:@"VOLUME_VOLUME" 
                value:nil table:@"SpringBoard"];
        }
    }

    if(self.headphonesPresent) {
        title = [uitmBundle localizedStringForKey:@"HEADPHONES_VOLUME" 
                value:nil table:@"SpringBoard"];
    }

    if([self progress] >= [self.volumeControl volumeStepUp]) {
        subtitle = nil;
    } else {
        subtitle = [uitmBundle localizedStringForKey:@"MUTE_VOLUME" 
                value:nil table:@"SpringBoard"];
    }

    [self setTitle: title];
    [self setSubtitle: subtitle];
}

- (void)noteValueDidChange:(double)value
{
    // [self setProgress: value];
}

- (void)noteButtonUpWasHit:(bool)isHit
{

}

- (void)noteButtonDownWasHit:(bool)isHit
{

}

- (void)noteValueWillDeltaStepToValue:(float)value {
    [self setProgress: value];
    NSLog(@"noteValueWillDeltaStepToValue: %f", value);
}

@end

static NSString *UITMVolumeControlHUDIdentifier = @"com.xiaoxiao.uitimemachine.volumeControl.HUDIdentifier";

%hook SBHUDViewController
- (void)_updateBlockView
{
    %orig;
    for(UIView *block in self.blockView.subviews) {
        [block _setContinuousCornerRadius: 0];
    }
}

- (void)_updateBackdropMask
{
    %orig;
    if([self isViewLoaded]) {
        UIGraphicsBeginImageContextWithOptions(self.hudView.bounds.size, NO, [[UIScreen mainScreen] scale]);
        [self.backdropMaskImageView.image drawInRect: self.backdropMaskImageView.bounds];

        if(!self.subtitle && self.showsProgress) {
            [[UIColor blackColor] set];
            CGRect progressMaskRect;
            progressMaskRect.origin.y = 148 - SBFloatRoundForScale(15.5, 0);
            progressMaskRect.origin.x = 13;
            progressMaskRect.size.width = 129;
            progressMaskRect.size.height = 7;
            UIRectFill(progressMaskRect);
        }

        UIImage *maskImage = UIGraphicsGetImageFromCurrentImageContext();
        UIGraphicsEndImageContext();

        self.backdropMaskImageView.image = maskImage;
    }
}
%end

%hook SBVolumeControl
static int numberOfVolumeDecreasesSinceDownButtonDown;

- (void)handleVolumeButtonWithType:(long long)arg1 down:(_Bool)arg2
{
    if(arg1 == 103) {
        if(arg2) {
            numberOfVolumeDecreasesSinceDownButtonDown = 0;
        }
    }
    %orig;
}

- (void)changeVolumeByDelta:(float)arg1
{
    %orig(arg1);
    // NSLog(@"_effectiveVolume: %f", [self _effectiveVolume]);
    // NSLog(@"changeVolumeByDelta: %f", arg1);
    // float newVolume = [self _effectiveVolume];
    // newVolume += arg1;

    // if(newVolume < 0)
    //     newVolume = 0;
    // if(newVolume > 1)
    //     newVolume = 1;
    
    // [self _updateEffectiveVolume:newVolume];
    // NSString *nots[] = {
    //         AVSystemController_EffectiveVolumeNotificationParameter_VolumeChangeReason,
    //         AVSystemController_EffectiveVolumeNotificationParameter_Category,
    //         AVSystemController_EffectiveVolumeNotificationParameter_Volume
    // };
    // id nots1[] = {
    //         @"ExplicitVolumeChange",
    //         @"Audio/Video",
    //         [NSNumber numberWithFloat: newVolume], 
    // };
    // [[NSNotificationCenter defaultCenter] postNotificationName:AVSystemController_EffectiveVolumeDidChangeNotification 
    //     object: nil
    //     userInfo: [NSDictionary dictionaryWithObjects: nots1
    //     forKeys:
    //         nots
    //     count: 3]];
        // NSLog(@"darwinNotifcationToken: %d", MSHookIvar<int>(self,"_darwinNotificationToken"));
    // notify_set_state(, newVolume);
    // notify_post("com.apple.springboard.volumestate");
}

- (void)decreaseVolume {
    // 
    [NSObject cancelPreviousPerformRequestsWithTarget:self selector:@selector(decreaseVolume) object: nil];

    if(numberOfVolumeDecreasesSinceDownButtonDown <= 1 ||
     [[BSPlatform sharedInstance] deviceClass] != 2) {
        // %orig;
        [self changeVolumeByDelta: -[self volumeStepDown]];
    } else {
        [self setActiveCategoryVolume: 0];
    }
    [self performSelector:@selector(decreaseVolume)
            withObject: nil
            afterDelay: [self _calcButtonRepeatDelay] 
            inModes: [NSArray arrayWithObjects: &NSRunLoopCommonModes count:1]];
        
        MSHookIvar<bool>(self,"_debounce") = NO;
    numberOfVolumeDecreasesSinceDownButtonDown++;
}

- (float)_calcButtonRepeatDelay
{
    if(!MSHookIvar<bool>(self,"_debounce")) {
        return 0.1;
    } else {
        return 0.60000002;
    }
}

- (void)_presentVolumeHUDWithVolume:(float)arg1
{
    unsigned long long mode = MSHookIvar<unsigned long long>(self,"_mode");
    if(mode != 1) {
        SBHUDController *hudController = MSHookIvar<SBHUDController *>(self,"_hudController");
        _SBHUDModel *model = [hudController knownHUDControllerForIdentifier: UITMVolumeControlHUDIdentifier];
        UITMVolumeHUDViewController *viewController;
        if(!model) {
            NSLog(@"Creating HUDVolumeViewController...");
            viewController = [[UITMVolumeHUDViewController alloc] init];
            [viewController setMode: mode];
            viewController.volumeControl = self;
            NSString *routeAttribute = [[AVSystemController sharedAVSystemController] attributeForKey: AVController_ActiveAudioRouteAttribute];
            if([routeAttribute isEqualToString: @"Headphone"]) {
                viewController.headphonesPresent = YES;
            } else {
                viewController.headphonesPresent = [routeAttribute isEqualToString: @"Headset"];
            }
            // viewController.headphonesPresent = [self headphonesPresent];
            model = [hudController HUDSessionForViewController: viewController identifier: UITMVolumeControlHUDIdentifier];
        
        } else {
            viewController = [model HUDViewController];
        }
        float delay = 1.9375;
        if(mode == 3)
            delay = 2.125;
        [model presentWithDismissalInterval: delay animated: NO];
        [viewController setProgress: arg1];
    }
}

- (id)presentedVolumeHUDViewController 
{
    SBHUDController *hudController = MSHookIvar<SBHUDController *>(self,"_hudController");
    _SBHUDModel *model = [hudController presentedHUDControllerForIdentifier: UITMVolumeControlHUDIdentifier];
    return [model HUDViewController];
}

- (void)_updateEffectiveVolume:(float)arg1 {
    NSLog(@"_updateEffectiveVolume: %f", arg1);
    %orig;
}
%end

%ctor {
    uitmBundle = [NSBundle bundleWithPath: @""THEOS_PACKAGE_INSTALL_PREFIX"/Library/Application Support/UITM/Localizations"];
}