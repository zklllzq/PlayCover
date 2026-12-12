#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import <objc/runtime.h>
#import <stdatomic.h>
#import <PlayTools/PlayTools-Swift.h>

static atomic_uint_fast64_t pt_metalFrames = 0;

@interface CAMetalLayer (PTFPSOverlay)
- (id)pt_fps_nextDrawable;
@end

@implementation CAMetalLayer (PTFPSOverlay)

- (id)pt_fps_nextDrawable {
    id drawable = [self pt_fps_nextDrawable];
    if (drawable) {
        atomic_fetch_add_explicit(&pt_metalFrames, 1, memory_order_relaxed);
    }
    return drawable;
}

@end

@interface PTFPSOverlayController : NSObject
@property (nonatomic, strong) UIView *pill;
@property (nonatomic, strong) UILabel *label;
@property (nonatomic, strong) CADisplayLink *link;
@property (nonatomic, assign) CFTimeInterval lastSample;
@property (nonatomic, assign) NSUInteger displayFrames;
+ (instancetype)shared;
- (void)start;
@end

@implementation PTFPSOverlayController

+ (instancetype)shared {
    static PTFPSOverlayController *instance;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        instance = [[PTFPSOverlayController alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (!self) {
        return nil;
    }
    UIView *pill = [[UIView alloc] initWithFrame:CGRectMake(14, 42, 72, 24)];
    pill.userInteractionEnabled = NO;
    pill.backgroundColor = [UIColor colorWithWhite:0.12 alpha:0.82];
    pill.layer.cornerRadius = 11;
    pill.layer.zPosition = 99999;
    UILabel *label = [[UILabel alloc] initWithFrame:CGRectZero];
    label.font = [UIFont monospacedDigitSystemFontOfSize:12 weight:UIFontWeightSemibold];
    label.textColor = UIColor.whiteColor;
    label.text = @"-- FPS";
    [pill addSubview:label];
    _pill = pill;
    _label = label;
    return self;
}

- (UIWindow *)hostWindow {
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:[UIWindowScene class]]) {
            continue;
        }
        UIWindowScene *windowScene = (UIWindowScene *)scene;
        for (UIWindow *window in windowScene.windows) {
            if (!window.hidden && window.alpha > 0.01 && window.bounds.size.width > 100) {
                return window;
            }
        }
    }
    return nil;
}

- (void)attachIfNeeded {
    UIWindow *window = [self hostWindow];
    if (!window) {
        return;
    }
    if (self.pill.superview != window) {
        [window addSubview:self.pill];
    }
    [self.label sizeToFit];
    CGFloat width = MAX(64, ceil(self.label.bounds.size.width) + 20);
    CGFloat height = MAX(22, ceil(self.label.bounds.size.height) + 8);
    UIEdgeInsets safe = window.safeAreaInsets;
    self.pill.frame = CGRectMake(MAX(14, safe.left + 14), MAX(42, safe.top + 10), width, height);
    self.label.frame = CGRectMake(10, (height - self.label.bounds.size.height) / 2.0,
                                  self.label.bounds.size.width, self.label.bounds.size.height);
    [window bringSubviewToFront:self.pill];
}

- (void)tick:(CADisplayLink *)link {
    (void)link;
    [self attachIfNeeded];
    CFTimeInterval now = CACurrentMediaTime();
    if (self.lastSample <= 0) {
        self.lastSample = now;
        self.displayFrames = 0;
        atomic_store_explicit(&pt_metalFrames, 0, memory_order_relaxed);
        return;
    }
    self.displayFrames += 1;
    CFTimeInterval elapsed = now - self.lastSample;
    if (elapsed < 0.5) {
        return;
    }
    double displayFPS = (double)self.displayFrames / elapsed;
    uint64_t metal = atomic_exchange_explicit(&pt_metalFrames, 0, memory_order_relaxed);
    double metalFPS = (double)metal / elapsed;
    self.displayFrames = 0;
    self.lastSample = now;
    NSInteger shown = (NSInteger)llround(displayFPS);
    NSInteger metalShown = (NSInteger)llround(metalFPS);
    if (metalFPS >= 1 && llabs(shown - metalShown) >= 5) {
        self.label.text = [NSString stringWithFormat:@"%ld FPS · Metal %ld", (long)shown, (long)metalShown];
    } else {
        self.label.text = [NSString stringWithFormat:@"%ld FPS", (long)shown];
    }
}

- (void)start {
    if (self.link) {
        [self attachIfNeeded];
        return;
    }
    self.lastSample = 0;
    CADisplayLink *link = [CADisplayLink displayLinkWithTarget:self selector:@selector(tick:)];
    [link addToRunLoop:NSRunLoop.mainRunLoop forMode:NSRunLoopCommonModes];
    self.link = link;
    [self attachIfNeeded];
}

@end

static void pt_swizzleNextDrawable(void) {
    Class cls = NSClassFromString(@"CAMetalLayer");
    if (!cls) {
        return;
    }
    Method original = class_getInstanceMethod(cls, @selector(nextDrawable));
    Method replacement = class_getInstanceMethod(cls, @selector(pt_fps_nextDrawable));
    if (!original || !replacement) {
        return;
    }
    method_exchangeImplementations(original, replacement);
}

void pt_installFPSOverlayIfNeeded(void) {
    if (![[PlaySettings shared] fpsOverlay]) {
        return;
    }
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        pt_swizzleNextDrawable();
        dispatch_async(dispatch_get_main_queue(), ^{
            [[PTFPSOverlayController shared] start];
        });
    });
}
