// CCLab12 v0: chi thu thap thong tin runtime, chua hook Control Center.
// Muc dich: lay danh sach class va method that tren iOS 12 truoc khi viet hook.
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <objc/runtime.h>

#define CCLAB_DISABLE_FLAG @"/var/tmp/cclab12.disable"
#define CCLAB_BOOT_GUARD   @"/var/tmp/cclab12.booting"
#define CCLAB_PROBE_OUT    @"/var/tmp/cclab12_probe.txt"

static BOOL CCLabNameInteresting(NSString *name) {
    return [name containsString:@"ControlCenter"]
        || [name hasPrefix:@"CCUI"]
        || [name hasPrefix:@"CCS"]
        || [name hasPrefix:@"SBControl"]
        || [name hasPrefix:@"SBCC"];
}

static void CCLabAppendMethods(NSMutableString *out, Class cls, BOOL classMethods) {
    unsigned int count = 0;
    Method *methods = class_copyMethodList(cls, &count);
    for (unsigned int j = 0; j < count; j++) {
        [out appendFormat:@"  %@%@\n", classMethods ? @"+" : @"-",
            NSStringFromSelector(method_getName(methods[j]))];
    }
    free(methods);
}

static void CCLabWriteProbe(void) {
    NSMutableString *out = [NSMutableString string];
    [out appendFormat:@"iOS %@ (%@)\n",
        [[UIDevice currentDevice] systemVersion],
        [[NSBundle mainBundle] bundleIdentifier]];

    unsigned int classCount = 0;
    Class *classes = objc_copyClassList(&classCount);
    for (unsigned int i = 0; i < classCount; i++) {
        Class cls = classes[i];
        NSString *name = NSStringFromClass(cls);
        if (!name || !CCLabNameInteresting(name)) continue;

        [out appendFormat:@"\n@class %@ : %@\n", name,
            NSStringFromClass(class_getSuperclass(cls)) ?: @"(root)"];
        CCLabAppendMethods(out, cls, NO);
        CCLabAppendMethods(out, object_getClass(cls), YES);
    }
    free(classes);

    [out writeToFile:CCLAB_PROBE_OUT atomically:YES encoding:NSUTF8StringEncoding error:NULL];
}

%ctor {
    @autoreleasepool {
        NSString *bundleID = [[NSBundle mainBundle] bundleIdentifier];
        if (![bundleID isEqualToString:@"com.apple.springboard"]) return;

        // Honor the Enabled switch from the settings page (default: on).
        Boolean hasEnabledKey = false;
        Boolean enabled = CFPreferencesGetAppBooleanValue(CFSTR("Enabled"), CFSTR("com.example.cclab12"), &hasEnabledKey);
        if (hasEnabledKey && !enabled) return;

        NSFileManager *fm = [NSFileManager defaultManager];

        // Cong tac tat thu cong: tao file nay roi respring de tat tweak.
        if ([fm fileExistsAtPath:CCLAB_DISABLE_FLAG]) return;

        // Neu co co nay khi khoi dong, lan truoc chua qua duoc 20 giay dau
        // (co the SpringBoard da crash). Bo qua lan nay de tranh crash lap.
        if ([fm fileExistsAtPath:CCLAB_BOOT_GUARD]) {
            [fm removeItemAtPath:CCLAB_BOOT_GUARD error:NULL];
            return;
        }
        [@"1" writeToFile:CCLAB_BOOT_GUARD atomically:YES encoding:NSUTF8StringEncoding error:NULL];

        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 20LL * NSEC_PER_SEC),
                       dispatch_get_main_queue(), ^{
            CCLabWriteProbe();
            [[NSFileManager defaultManager] removeItemAtPath:CCLAB_BOOT_GUARD error:NULL];
        });
    }
}
