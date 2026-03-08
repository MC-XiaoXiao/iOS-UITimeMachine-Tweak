#include <UIKit/UIKit.h>

@interface UITableView (UITM)
@property(readonly, nonatomic, getter=_sectionContentInset) struct UIEdgeInsets sectionContentInset;
- (void)_setSectionContentInset:(UIEdgeInsets)arg1;
@end

@interface PSUIPrefsListController
- (UITableView *)table;

@end

%hook PSUIPrefsListController

- (void)viewDidLayoutSubviews {
	// Class cls = object_getClass(self);
	// Class superCls = class_getSuperclass(cls);

	// struct objc_super obj_super_class = {
    //      .receiver = self,
    //      .super_class = superCls
    //  };

	// void (*supviewDidLayoutSubviews)(void *, SEL) = (void *)objc_msgSendSuper;
	// supviewDidLayoutSubviews(&obj_super_class, @selector(viewDidLayoutSubviews));
	%orig;

	UIEdgeInsets sectionContentInset = [[self table] _sectionContentInset];
	sectionContentInset.left = 0;
	sectionContentInset.right = 0;
	[[self table] _setSectionContentInset:sectionContentInset];

}

%end