#import "CCLabRootListController.h"
#import <spawn.h>
#import <unistd.h>

extern char **environ;

@implementation CCLabRootListController

- (NSArray *)specifiers {
    if (!_specifiers) _specifiers = [self loadSpecifiersFromPlistName:@"Root" target:self];
    return _specifiers;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Plain-text button, so no iOS 13+ SF Symbols are needed.
    self.navigationItem.rightBarButtonItem =
        [[UIBarButtonItem alloc] initWithTitle:@"Respring"
                                         style:UIBarButtonItemStylePlain
                                        target:self
                                        action:@selector(respring)];
}

- (void)respring {
    pid_t pid = 0;
    if (access("/usr/bin/sbreload", X_OK) == 0) {
        char *const argv[] = { "/usr/bin/sbreload", NULL };
        posix_spawn(&pid, "/usr/bin/sbreload", NULL, NULL, argv, environ);
    } else {
        char *const argv[] = { "/usr/bin/killall", "-9", "SpringBoard", NULL };
        posix_spawn(&pid, "/usr/bin/killall", NULL, NULL, argv, environ);
    }
}

@end
