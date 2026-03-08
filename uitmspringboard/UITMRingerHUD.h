
extern NSString *AVController_ActiveAudioRouteAttribute;

extern "C" bool __sb__runningInSpringBoard();
extern "C" int SBFEffectiveDeviceClass();

@protocol SBHUDViewControlling
- (void)dismissAnimatedWithCompletion:(void (^)(_Bool))arg1;
- (_Bool)definesAnimatedDismissal;
@end

@interface SBUISound : NSObject
+ (id)soundWithFeedbackEventType:(long long)arg1;
@end

@interface AVSystemController : NSObject
+ (id)sharedAVSystemController;
- (id)attributeForKey:(id)arg1;
- (_Bool)getVolume:(float *)arg1 forCategory:(id)arg2;
- (_Bool)setAttribute:(id)arg1 forKey:(id)arg2 error:(id *)arg3;
@end

@interface _UIBackdropViewSettings : NSObject
- (void)setStackingLevel:(long long)arg1;
- (void)setRenderingHint:(long long)arg1;
@end

@interface _UIBackdropView : UIView
@property (nonatomic,retain) _UIBackdropViewSettings * inputSettings;
@property (nonatomic,retain) UIView * contentView;
- (id)initWithStyle:(long long)arg1;
@end

@interface SBHUDViewController : UIViewController <SBHUDViewControlling>
@property(retain, nonatomic) UIImage *image;
@property(readonly, nonatomic) UIView *hudView;
@property(readonly, nonatomic) UIView *blockView;
@property(copy, nonatomic) NSString *subtitle;
@property(copy, nonatomic) NSString *title;
@property(readonly, nonatomic) _UIBackdropView *backdropView;

@property(readonly, nonatomic) UIImageView *backdropMaskImageView;
@property(nonatomic) _Bool showsProgress;
@property(nonatomic) double progress;
- (_Bool)displaysLabel;
- (void)_updateBackdropMask;
@end

@class SBRingerControl;

@interface UITMRingerHUDViewController : SBHUDViewController {
    SBRingerControl *_ringerControl;
}
@property (assign,getter=isSilent,nonatomic) bool silent;
- (void)_updateSilentImage;
- (void)setVolume:(float)arg1 animated:(_Bool)arg2 forKeyPress:(_Bool)arg3;
- (void)buttonReleased;
- (void)noteVolumeDidChange:(float)arg1;
- (void)noteVolumeDownWasHit:(_Bool)arg1;
- (void)nudgeUp:(_Bool)arg1;
- (void)noteVolumeUpWasHit:(_Bool)arg1;
@end

@interface _SBHUDModel : NSObject
@property(readonly, nonatomic) UIViewController<SBHUDViewControlling> *HUDViewController;
- (void)presentWithDismissalInterval:(double)arg1 animated:(_Bool)arg2;
- (void)presentWithDismissalInterval:(double)arg1;
@end

@interface SBHUDController : NSObject
- (id)knownHUDControllerForIdentifier:(id)arg1;
- (id)HUDSessionForViewController:(id)arg1 identifier:(id)arg2;
@end

@interface SBLockScreenManager : NSObject
@property(readonly) _Bool isUILocked;
+ (id)sharedInstance;
- (_Bool)unlockUIFromSource:(int)arg1 withOptions:(id)arg2;
@end

@interface SBSoundPreferences : NSObject
+ (bool)vibrateWhenSilent;
@end

@interface SBSoundController : NSObject
- (_Bool)playSoundWithDefaultEnvironment:(id)arg1;
@end

@interface SBRingerControl : NSObject
@property(nonatomic) float volume;
@property(readonly, nonatomic) SBHUDController *HUDController;
@property(readonly, nonatomic) SBSoundController *soundController;
@end