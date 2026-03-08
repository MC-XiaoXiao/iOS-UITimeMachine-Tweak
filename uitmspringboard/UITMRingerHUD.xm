#include <UIKit/UIKit.h>
#include "UITMRingerHUD.h"

static NSBundle *uitmBundle;

@implementation UITMRingerHUDViewController
- (id)init
{
    self = [super init];

    if(self) {
        [self _updateSilentImage];
    }

    return self;
}

- (void)setSilent:(bool)silent
{
    if(self->_silent != silent) {
        self->_silent = silent;
        [self _updateSilentImage];
    }
}



- (void)_updateSilentImage
{
    NSString *title;
    NSString *subtitle;
    UIImage *image;

    NSString *routeAttribute = [[AVSystemController sharedAVSystemController] attributeForKey: AVController_ActiveAudioRouteAttribute];
    bool headphonesPresent = NO;
    if([routeAttribute isEqualToString: @"Headphone"]) {
        headphonesPresent = YES;
    } else {
        headphonesPresent = [routeAttribute isEqualToString: @"Headset"];
    }

    if(headphonesPresent) {
        title = [uitmBundle localizedStringForKey:@"HEADPHONES_VOLUME" 
                value:nil table:@"SpringBoard"];
    } else {
        title = [uitmBundle localizedStringForKey:@"RINGER_VOLUME" 
                value:nil table:@"SpringBoard"];
    }

    if(self.silent || self.progress <= 0) {
        image = [UIImage imageNamed: @"ringer-silence"];
        subtitle = [uitmBundle localizedStringForKey:@"SILENT_VOLUME" 
                value:nil table:@"SpringBoard"];

    } else {
        image = [UIImage imageNamed: @"ringer"];
    }

    [self setImage: image];
    [self setTitle: title];
    [self setSubtitle: subtitle];
}

- (void)setVolume:(float)arg1 animated:(_Bool)arg2 forKeyPress:(_Bool)arg3
{
    NSLog(@"set volume: %f", arg1);
    self.progress = arg1;
    [self _updateSilentImage];
}

- (void)buttonReleased
{

}

- (void)noteVolumeDidChange:(float)arg1
{

}

- (void)noteVolumeDownWasHit:(_Bool)arg1
{

}

- (void)nudgeUp:(_Bool)arg1
{

}

- (void)noteVolumeUpWasHit:(_Bool)arg1
{

}
@end

%hook SBRingerControl
- (void)activateRingerHUD:(int)activate withInitialVolume:(float)volume fromSource:(unsigned long long)arg3
{
    SBLockScreenManager *lockScreenManager = [SBLockScreenManager sharedInstance];
    if(__sb__runningInSpringBoard()) {
        if(SBFEffectiveDeviceClass() == 2) {
            
        }
    } else {

    }

    if(lockScreenManager.isUILocked) {
        [lockScreenManager unlockUIFromSource:15 
            withOptions: [NSDictionary dictionaryWithObject: [NSNumber numberWithBool: YES]
                forKey: @"SBUIUnlockOptionsTurnOnScreenFirstKey"]];
    }

    _SBHUDModel *hudModel = [self.HUDController knownHUDControllerForIdentifier:@"ringerHUDIdentifier"];
    UITMRingerHUDViewController *viewController = nil;
    if(!hudModel) {
        viewController = [[UITMRingerHUDViewController alloc] init];
        hudModel = [self.HUDController HUDSessionForViewController: viewController identifier: @"ringerHUDIdentifier"];

    } else {
        viewController = viewController = [hudModel HUDViewController];
    }

    SBUISound *sound = [SBUISound soundWithFeedbackEventType: 1005 - (activate == 0)];
    if(!__sb__runningInSpringBoard()) {
        if([[UIDevice currentDevice] userInterfaceIdiom] != 1) {
            [self.soundController playSoundWithDefaultEnvironment: sound];
        }
    }
    if(SBFEffectiveDeviceClass() != 2) {
        [self.soundController playSoundWithDefaultEnvironment: sound];
    //     SBUISound *sound;
    //     if(activate)
    //         sound = [SBUISound soundWithFeedbackEventType: 1005];
    //     else
    //         sound = [SBUISound soundWithFeedbackEventType: 1004];
        
    //     [self.soundController playSoundWithDefaultEnvironment: sound];
    }

    NSLog(@"activate: %d, fromSource: %d", activate, arg3);
    viewController.silent = activate == 0;
    if(activate == 1) {
        if(volume <= 0)
            volume = self.volume;
        float avvolume = 0;
        if([[AVSystemController sharedAVSystemController] getVolume: &avvolume forCategory: @"Ringtone"]) {
            viewController.showsProgress = YES;
            viewController.progress = avvolume;
        } else {
            viewController.showsProgress = NO;
        }
        
    } else {
        viewController.showsProgress = NO;
    }

    [hudModel presentWithDismissalInterval: 1.9375];
}

%end

%ctor {
    uitmBundle = [NSBundle bundleWithPath: @""THEOS_PACKAGE_INSTALL_PREFIX"/Library/Application Support/UITM/Localizations"];
}