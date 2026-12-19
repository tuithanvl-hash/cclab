#import "CCLabButtonsController.h"

@implementation CCLabButtonsController

- (NSArray *)specifiers {
    if (!_specifiers) _specifiers = [self loadSpecifiersFromPlistName:@"Buttons" target:self];
    return _specifiers;
}

@end
