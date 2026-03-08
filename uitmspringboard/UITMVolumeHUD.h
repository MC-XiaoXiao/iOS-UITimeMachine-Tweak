#import <malloc/malloc.h>

extern long UIHUDWindowLevel;
extern NSString *AVSystemController_EffectiveVolumeDidChangeNotification;
extern NSString *AVSystemController_EffectiveVolumeNotificationParameter_VolumeChangeReason;
extern NSString *AVSystemController_EffectiveVolumeNotificationParameter_Category;
extern NSString *AVSystemController_EffectiveVolumeNotificationParameter_Volume;
extern NSString *AVSystemController_FullMuteAttribute;
extern NSString *AVController_ActiveAudioRouteAttribute;

extern "C" double SBFloatRoundForScale(double, double);
extern "C" uint32_t notify_set_state(int, uint64_t);
extern "C" uint32_t notify_post(const char*);

@protocol SBHUDViewControlling
- (void)dismissAnimatedWithCompletion:(void (^)(_Bool))arg1;
- (_Bool)definesAnimatedDismissal;
@end

@interface BSPlatform : NSObject
@property(readonly, nonatomic) int deviceClass;
+ (id)sharedInstance;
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

@interface UIView (UITM)
- (void)_setContinuousCornerRadius:(double)arg1;
@end

@interface SBWindow : UIWindow
- (id)initWithScreen:(id)arg1 debugName:(id)arg2;
@end

@interface SBMainScreenActiveInterfaceOrientationWindow : SBWindow
- (id)initWithDebugName:(id)arg1;
@end

@interface SBSecureMainScreenActiveInterfaceOrientationWindow : SBMainScreenActiveInterfaceOrientationWindow
+ (bool)_isSecure;
@end

@interface SBHUDWindow : SBSecureMainScreenActiveInterfaceOrientationWindow

@end

@interface SBHUDView : UIView {
    int _level;
    NSString *_title;
    NSString *_subtitle;
    UIImage *_image;
    _Bool _showsProgress;
    float _progress;
    UIView *_blockView;
    _UIBackdropView *_backdropView;
    UIImageView *_backdropMaskImageView;
}
+ (float)progressIndicatorStep;
- (id)_blockColorForValue:(float)arg1;
- (id)initWithHUDViewLevel:(int)arg1;
- (void)_updateBlockView;
- (void)_updateBackdropMask;
- (void)setShowsProgress:(bool)showsprogress;
- (void)setProgress:(float)progress;
- (_Bool)displaysLabel;
- (int)getLevel;
- (void)setTitle:(NSString *)title;
- (void)setSubtitle:(id)subtitle;
- (void)cancelDismissal;
- (float)progress;
- (void)dismissWithCompletion:(void (^)(void))arg1;
@end

@interface SBVolumeHUDView : SBHUDView {
    int _mode;
    _Bool _headphonesPresent;
    float _euVolumeLimit;
}
+ (float)volumeStepDownForCurrentVolume:(float)arg1 euVolumeLimit:(float)arg2;
+ (float)volumeStepUpForCurrentVolume:(float)arg1 euVolumeLimit:(float)arg2;
- (void)setProgress:(float)arg1;
- (id)init;
- (void)_updateLabels;
- (void)_updateImage;
- (void)setMode:(bool)mode;
- (bool)headphonesPresent;
- (void)setHeadphonesPresent:(bool)arg1;
- (void)setImage:(UIImage *)image;


@end


@interface SBHUDViewController : UIViewController <SBHUDViewControlling> {

    _Bool _showsProgress;	// 8 = 0x8
    UIImage *_image;	// 16 = 0x10
    double _progress;	// 24 = 0x18
    NSString *_title;	// 32 = 0x20
    NSString *_subtitle;	// 40 = 0x28
    double _visibilityProgress;	// 48 = 0x30
    UIView *_hudView;	// 56 = 0x38
    UIView *_blockView;	// 64 = 0x40
    _UIBackdropView *_backdropView;	// 72 = 0x48
    UIImageView *_backdropMaskImageView;	// 80 = 0x50
}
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

@class SBVolumeControl;

@interface UITMVolumeHUDViewController : SBHUDViewController
@property(nonatomic) int mode;
@property(retain, nonatomic) SBVolumeControl *volumeControl;
@property(nonatomic) bool headphonesPresent;
- (void)_updateImage;
- (void)_updateLabels;
- (void)noteValueDidChange:(double)value;
- (void)noteButtonUpWasHit:(bool)isHit;
- (void)noteButtonDownWasHit:(bool)isHit;
- (void)noteValueWillDeltaStepToValue:(float)value;
@end

@interface _SBHUDModel : NSObject
@property(readonly, nonatomic) UIViewController<SBHUDViewControlling> *HUDViewController;
- (void)presentWithDismissalInterval:(double)arg1 animated:(_Bool)arg2;
@end

@interface SBHUDController : NSObject {
    UIWindow *_hudWindow;
    UIView *_hudContentView;
}

@property (nonatomic, readonly) UIWindow *hudWindow;
@property (nonatomic, retain) UIView *hudContentView;
@property (nonatomic, retain) SBHUDViewController *tmHudViewController;
@property (nonatomic) long long orientation;
@property (nonatomic, strong) SBHUDView *hudView;
+ (id)sharedHUDController;
- (id)visibleHUDView;
- (id)visibleOrFadingHUDView;
- (id)HUDSessionForViewController:(id)arg1 identifier:(id)arg2;
- (_SBHUDModel *)knownHUDControllerForIdentifier:(id)arg1;
- (id)presentedHUDControllerForIdentifier:(id)arg1;
- (void)presentHUDView:(id)hudView;
- (void)presentHUDView:(id)hudView autoDismissWithDelay:(double)arg2;
- (void)_createHUDWindowIfNeeded;
- (void)reorientHUDIfNeeded:(_Bool)arg1;
- (void)_recenterHUDView;
- (void)_orderWindowOut:(id)arg1;
- (void)_createUI;
- (void)hideHUDView;
- (void)_dismissHUD:(id)arg1 animated:(BOOL)arg2 ;
+ (void)destory;
- (void)_tearDown;
- (id)windowScene;
@end

@interface AVSystemController : NSObject
+ (id)sharedAVSystemController;
- (id)attributeForKey:(id)arg1;
- (_Bool)setAttribute:(id)arg1 forKey:(id)arg2 error:(id *)arg3;
@end

@interface SBVolumeControl : NSObject
@property (nonatomic,readonly) NSString * lastDisplayedCategory;
+ (id)sharedInstance;
- (float)volumeStepDown;
- (void)changeVolumeByDelta:(float)arg1;
- (id)_volumeHUDViewWithMode:(int)arg1 volume:(float)arg2;
- (BOOL)_turnOnScreenIfNecessaryForEULimit:(BOOL)arg1;
- (void)_updateEffectiveVolume:(float)arg1;
- (void)setActiveCategoryVolume:(float)arg1;
- (BOOL)_HUDIsDisplayableForCategory:(id)arg1;
- (float)volumeStepUp;
- (float)euVolumeLimit;
- (float)_effectiveVolume;
- (BOOL)_isVolumeHUDVisible;
- (float)_calcButtonRepeatDelay;
- (void)_dispatchAVSystemControllerAsync:(void (^)(AVSystemController *))arg1;
@end

@interface SBTelephonyManager : NSObject
+ (id)sharedTelephonyManager;
- (_Bool)hasCellularTelephony;
@end

@interface SpringBoard : UIApplication
- (long long)activeInterfaceOrientation;
- (double)windowRotationDuration;
@end
