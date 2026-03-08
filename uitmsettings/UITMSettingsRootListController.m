#import <Foundation/Foundation.h>
#import "UITMSettingsRootListController.h"

@implementation UITMSettingsRootListController

- (NSArray *)specifiers {
	if (!_specifiers) {
		_specifiers = [self loadSpecifiersFromPlistName:@"Root" target:self];
	}

	return _specifiers;
}

@end
