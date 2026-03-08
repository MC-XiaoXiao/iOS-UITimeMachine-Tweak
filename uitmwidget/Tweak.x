#include <UIKit/UIKit.h>


// %hook NSBundle 
// - (NSURL *)builtInPlugInsURL
// {
//     NSURL *ret = %orig;
//     NSLog(@"ret: %@", ret);
//     return ret;
//     // return @""THEOS_PACKAGE_INSTALL_PREFIX"/Library/Application Support/UITM/PlugIns";
// }
// %end

%hook PKBundle
- (id)plugInsPath {
	NSString *ret = %orig;
	NSLog(@"plugInsPath: %@", ret);
	return ret;
}
%end

%hook NSFileManager
- (NSArray *)contentsOfDirectoryAtPath:(NSString *)path error:(NSError **)error
{
	if([path hasSuffix:@".appex"]) {
		NSLog(@"contentsOfDirectoryAtPath: %@", path);
	}

	return %orig;
}
%end

%hook PKHost
- (id)rewriteDiscoveryAttributes:(id)arg1 flags:(int)arg2
{
	NSLog(@"rewriteDiscoveryAttributes: %@, flags: %d", arg1, arg2);
	id ret = %orig;
	NSLog(@"rewr ret: %@", ret);

	for(id obj in arg1)
	{
		NSLog(@"%@", obj);
	}

	for(id obj in ret)
	{
		NSLog(@"%@", obj);
	}
	return ret;
}
%end

%hook PKDaemonClient
- (void)addPlugIns:(id)arg1 reply:(id)arg2
{
	NSLog(@"addPlugIns: %@ ,%@", arg1, arg2);
	%orig;
}

%end

%hook NSExtension
- (void)extensionWithURL:(id)arg1 completion:(id)arg2
{
	NSLog(@"extensionWithURL: %@ ,%@", arg1, arg2);
	%orig;
}
%end

%ctor {
    // [NSExtension extensionWithURL:@"file:///"THEOS_PACKAGE_INSTALL_PREFIX"/Library/Application Support/UITM/PlugIns/PhotosWidget.appex" completion: nil];
    // NSDictionary *infoDictionary = [NSBundle mainBundle].infoDictionary;
    // if (!infoDictionary) return;

    // NSDictionary *extensionDictionary = infoDictionary[@"NSExtension"];
    // if (!extensionDictionary) return;

    // if (!extensionDictionary[@"NSExtensionPointIdentifier"]) return;
    // if (![extensionDictionary[@"NSExtensionPointIdentifier"] isEqualToString:@"com.apple.widgetkit-extension"]) return;
    
    // NSLog(@"%@", infoDictionary[@"CFBundleIdentifier"]);
}