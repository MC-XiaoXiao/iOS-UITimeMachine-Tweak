#include <UIKit/UIKit.h>

extern NSString *NSExtensionPointName;

@interface NSExtension
+ (void)extensionWithURL:(id)arg1 completion:(/*^block*/id)arg2 ;
+ (id)extensionsWithMatchingAttributes:(id)arg1 error:(id*)arg2;
@end

%hook WGWidgetDiscoveryController
- (void)_dataSourcesDidChange:(NSObject *)arg1
{
    NSLog(@"_dataSourcesDidChange: %@", [arg1 class]);
    // for(id obj in arg1){  
    //     NSLog(@"%@",obj);  
    // }  
    %orig;
}

- (id)_insertWidgetWithIdentifier:(id)arg1 atTop:(_Bool)arg2
{
    NSLog(@"_insertWidgetWithIdentifier: %@, atTop: %d", arg1, arg2);
    %orig;
}
%end

%hook WGWidgetDataSourceManager
+ (id)_widgetExtensionsDiscoveryAttributes
{
    return %orig;
    // return [NSDictionary dictionaryWithObject: @"com.apple.widgetkit-extension" forKey: NSExtensionPointName];
}

+ (id)discoverAvailableWidgetsWithError:(id *)error
{
    NSDictionary *widgetKitAttributes = [NSDictionary dictionaryWithObject: @"com.apple.widgetkit-extension" forKey: NSExtensionPointName];
    NSMutableArray *kitArray = [NSExtension extensionsWithMatchingAttributes:widgetKitAttributes error:error];

    NSArray *retArray = %orig;
    // for(NSObject *widget in kitArray) {
    //     [kitArray addObject: widget];
    // }
    return retArray;
}
%end

%ctor {
    // [NSExtension extensionWithURL:@""THEOS_PACKAGE_INSTALL_PREFIX"/Library/Application Support/UITM/PlugIns/PhotosWidget.appex" completion: nil];
    [[NSBundle bundleWithPath: @""THEOS_PACKAGE_INSTALL_PREFIX"/Library/Application Support/UITM/PlugIns/PhotosWidget.appex"] load];
}