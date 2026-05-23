#import <AppKit/AppKit.h>
#include <math.h>

#ifndef __has_feature
#define __has_feature(x) 0
#endif

#ifndef NSWindowStyleMaskTitled
#define NSWindowStyleMaskTitled NSTitledWindowMask
#define NSWindowStyleMaskClosable NSClosableWindowMask
#define NSWindowStyleMaskMiniaturizable NSMiniaturizableWindowMask
#define NSWindowStyleMaskResizable NSResizableWindowMask
#endif

#ifndef NSAppKitDefined
#define NSAppKitDefined
#endif

typedef struct {
    const char *symbol;
    double x;
    double y;
    double z;
    double radius;
    CGFloat red;
    CGFloat green;
    CGFloat blue;
} AtomDef;

typedef struct {
    int a;
    int b;
} BondDef;

typedef struct {
    const char *name;
    const AtomDef *atoms;
    int atomCount;
    const BondDef *bonds;
    int bondCount;
    double defaultScale;
} MoleculeDef;

static const AtomDef WaterAtoms[] = {
    {"O",  0.000,  0.000,  0.000, 0.62, 0.86, 0.08, 0.05},
    {"H",  0.960,  0.000,  0.000, 0.36, 0.96, 0.96, 0.94},
    {"H", -0.240,  0.930,  0.000, 0.36, 0.96, 0.96, 0.94}
};

static const BondDef WaterBonds[] = {
    {0, 1}, {0, 2}
};

static const AtomDef CyclohexaneAtoms[] = {
    {"C",  1.40,  0.00,  0.32, 0.50, 0.10, 0.10, 0.10},
    {"C",  0.70,  1.21, -0.32, 0.50, 0.10, 0.10, 0.10},
    {"C", -0.70,  1.21,  0.32, 0.50, 0.10, 0.10, 0.10},
    {"C", -1.40,  0.00, -0.32, 0.50, 0.10, 0.10, 0.10},
    {"C", -0.70, -1.21,  0.32, 0.50, 0.10, 0.10, 0.10},
    {"C",  0.70, -1.21, -0.32, 0.50, 0.10, 0.10, 0.10},
    {"H",  2.48,  0.00,  0.72, 0.30, 0.96, 0.96, 0.94},
    {"H",  1.24,  2.15, -0.72, 0.30, 0.96, 0.96, 0.94},
    {"H", -1.24,  2.15,  0.72, 0.30, 0.96, 0.96, 0.94},
    {"H", -2.48,  0.00, -0.72, 0.30, 0.96, 0.96, 0.94},
    {"H", -1.24, -2.15,  0.72, 0.30, 0.96, 0.96, 0.94},
    {"H",  1.24, -2.15, -0.72, 0.30, 0.96, 0.96, 0.94}
};

static const BondDef CyclohexaneBonds[] = {
    {0, 1}, {1, 2}, {2, 3}, {3, 4}, {4, 5}, {5, 0},
    {0, 6}, {1, 7}, {2, 8}, {3, 9}, {4, 10}, {5, 11}
};

static const AtomDef AspirinAtoms[] = {
    {"C", -1.82,  0.95, 0.00, 0.45, 0.10, 0.10, 0.10},
    {"C", -0.62,  1.65, 0.03, 0.45, 0.10, 0.10, 0.10},
    {"C",  0.58,  0.95, 0.00, 0.45, 0.10, 0.10, 0.10},
    {"C",  0.58, -0.45, 0.05, 0.45, 0.10, 0.10, 0.10},
    {"C", -0.62, -1.15, 0.00, 0.45, 0.10, 0.10, 0.10},
    {"C", -1.82, -0.45, 0.02, 0.45, 0.10, 0.10, 0.10},
    {"C",  1.86, -1.10, 0.10, 0.45, 0.10, 0.10, 0.10},
    {"O",  2.94, -0.46, 0.18, 0.50, 0.86, 0.08, 0.05},
    {"O",  1.78, -2.32, 0.08, 0.50, 0.86, 0.08, 0.05},
    {"O",  1.84,  1.62, 0.02, 0.50, 0.86, 0.08, 0.05},
    {"C",  2.98,  0.90, 0.08, 0.45, 0.10, 0.10, 0.10},
    {"C",  4.20,  1.70, 0.12, 0.45, 0.10, 0.10, 0.10},
    {"O",  2.96, -0.32, 0.10, 0.50, 0.86, 0.08, 0.05},
    {"H", -2.75,  1.49, 0.02, 0.28, 0.96, 0.96, 0.94},
    {"H", -0.62,  2.73, 0.06, 0.28, 0.96, 0.96, 0.94},
    {"H", -0.62, -2.23, 0.02, 0.28, 0.96, 0.96, 0.94},
    {"H", -2.75, -0.99, 0.02, 0.28, 0.96, 0.96, 0.94},
    {"H",  4.08,  2.78, 0.15, 0.28, 0.96, 0.96, 0.94},
    {"H",  5.10,  1.18, 0.13, 0.28, 0.96, 0.96, 0.94}
};

static const BondDef AspirinBonds[] = {
    {0, 1}, {1, 2}, {2, 3}, {3, 4}, {4, 5}, {5, 0},
    {3, 6}, {6, 7}, {6, 8}, {2, 9}, {9, 10}, {10, 11}, {10, 12},
    {0, 13}, {1, 14}, {4, 15}, {5, 16}, {11, 17}, {11, 18}
};

static const MoleculeDef Molecules[] = {
    {"Water", WaterAtoms, 3, WaterBonds, 2, 82.0},
    {"Aspirin", AspirinAtoms, 19, AspirinBonds, 19, 42.0},
    {"Cyclohexane", CyclohexaneAtoms, 12, CyclohexaneBonds, 12, 58.0}
};

enum { MoleculeCount = sizeof(Molecules) / sizeof(Molecules[0]) };

typedef struct {
    double x;
    double y;
    double z;
} Vec3;

static Vec3 RotatePoint(Vec3 p, double ax, double ay, double az)
{
    double cx = cos(ax), sx = sin(ax);
    double cy = cos(ay), sy = sin(ay);
    double cz = cos(az), sz = sin(az);

    double y = p.y * cx - p.z * sx;
    double z = p.y * sx + p.z * cx;
    p.y = y;
    p.z = z;

    double x = p.x * cy + p.z * sy;
    z = -p.x * sy + p.z * cy;
    p.x = x;
    p.z = z;

    x = p.x * cz - p.y * sz;
    y = p.x * sz + p.y * cz;
    p.x = x;
    p.y = y;

    return p;
}

@interface MoleculeView : NSView
{
    int moleculeIndex;
    double angleX;
    double angleY;
    double angleZ;
    double magnification;
    BOOL showLabels;
    BOOL motorRunning;
    NSTimer *timer;
}
- (void)setMoleculeIndex:(int)index;
- (void)setAngleX:(double)value;
- (void)setAngleY:(double)value;
- (void)setAngleZ:(double)value;
- (void)setMagnification:(double)value;
- (void)setShowLabels:(BOOL)value;
- (void)startMotor;
- (void)stopMotor;
- (void)resetView;
@end

@implementation MoleculeView

- (id)initWithFrame:(NSRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        moleculeIndex = 0;
        angleX = -0.30;
        angleY = 0.45;
        angleZ = 0.10;
        magnification = 1.0;
        showLabels = NO;
        motorRunning = NO;
    }
    return self;
}

- (BOOL)isFlipped
{
    return NO;
}

- (void)dealloc
{
    [timer invalidate];
#if !__has_feature(objc_arc)
    [super dealloc];
#endif
}

- (void)setMoleculeIndex:(int)index
{
    if (index >= 0 && index < MoleculeCount) {
        moleculeIndex = index;
        [self setNeedsDisplay:YES];
    }
}

- (void)setAngleX:(double)value { angleX = value; [self setNeedsDisplay:YES]; }
- (void)setAngleY:(double)value { angleY = value; [self setNeedsDisplay:YES]; }
- (void)setAngleZ:(double)value { angleZ = value; [self setNeedsDisplay:YES]; }
- (void)setMagnification:(double)value { magnification = value; [self setNeedsDisplay:YES]; }
- (void)setShowLabels:(BOOL)value { showLabels = value; [self setNeedsDisplay:YES]; }

- (void)startMotor
{
    if (motorRunning) {
        return;
    }
    motorRunning = YES;
    timer = [NSTimer scheduledTimerWithTimeInterval:0.030
                                             target:self
                                           selector:@selector(timerFired:)
                                           userInfo:nil
                                            repeats:YES];
}

- (void)stopMotor
{
    motorRunning = NO;
    [timer invalidate];
    timer = nil;
}

- (void)resetView
{
    angleX = -0.30;
    angleY = 0.45;
    angleZ = 0.10;
    magnification = 1.0;
    [self setNeedsDisplay:YES];
}

- (void)timerFired:(NSTimer *)sender
{
    (void)sender;
    angleY += 0.025;
    angleX += 0.006;
    if (angleY > M_PI * 2.0) {
        angleY -= M_PI * 2.0;
    }
    [self setNeedsDisplay:YES];
}

- (void)drawRect:(NSRect)dirtyRect
{
    (void)dirtyRect;
    NSRect bounds = [self bounds];
    [[NSColor colorWithCalibratedWhite:0.92 alpha:1.0] setFill];
    NSRectFill(bounds);

    [[NSColor colorWithCalibratedWhite:0.15 alpha:1.0] setStroke];
    [NSBezierPath strokeRect:NSInsetRect(bounds, 0.5, 0.5)];

    const MoleculeDef molecule = Molecules[moleculeIndex];
    Vec3 projected[32];
    NSPoint points[32];
    int order[32];
    double scale = molecule.defaultScale * magnification;
    NSPoint center = NSMakePoint(NSMidX(bounds), NSMidY(bounds) + 10.0);

    for (int i = 0; i < molecule.atomCount; i++) {
        const AtomDef atom = molecule.atoms[i];
        Vec3 p = { atom.x, atom.y, atom.z };
        projected[i] = RotatePoint(p, angleX, angleY, angleZ);
        points[i] = NSMakePoint(center.x + projected[i].x * scale,
                                center.y + projected[i].y * scale);
        order[i] = i;
    }

    for (int i = 0; i < molecule.atomCount - 1; i++) {
        for (int j = i + 1; j < molecule.atomCount; j++) {
            if (projected[order[i]].z > projected[order[j]].z) {
                int tmp = order[i];
                order[i] = order[j];
                order[j] = tmp;
            }
        }
    }

    [[NSColor colorWithCalibratedWhite:0.18 alpha:0.60] setStroke];
    for (int i = 0; i < molecule.bondCount; i++) {
        BondDef bond = molecule.bonds[i];
        NSBezierPath *path = [NSBezierPath bezierPath];
        [path setLineWidth:3.0];
        [path moveToPoint:points[bond.a]];
        [path lineToPoint:points[bond.b]];
        [path stroke];
    }

    for (int k = 0; k < molecule.atomCount; k++) {
        int i = order[k];
        const AtomDef atom = molecule.atoms[i];
        double depth = (projected[i].z + 3.0) / 6.0;
        if (depth < 0.0) depth = 0.0;
        if (depth > 1.0) depth = 1.0;

        CGFloat alpha = 0.58 + (CGFloat)(depth * 0.30);
        CGFloat shade = 0.75 + (CGFloat)(depth * 0.25);
        CGFloat radius = (CGFloat)(atom.radius * scale * (0.90 + depth * 0.18));
        NSRect oval = NSMakeRect(points[i].x - radius, points[i].y - radius,
                                 radius * 2.0, radius * 2.0);

        [[NSColor colorWithCalibratedWhite:0.0 alpha:0.18] setFill];
        NSRect shadow = NSOffsetRect(oval, 4.0, -4.0);
        [[NSBezierPath bezierPathWithOvalInRect:shadow] fill];

        [[NSColor colorWithCalibratedRed:atom.red * shade
                                   green:atom.green * shade
                                    blue:atom.blue * shade
                                   alpha:alpha] setFill];
        [[NSBezierPath bezierPathWithOvalInRect:oval] fill];

        [[NSColor colorWithCalibratedWhite:1.0 alpha:0.45] setFill];
        NSRect shine = NSMakeRect(NSMinX(oval) + radius * 0.35,
                                  NSMaxY(oval) - radius * 0.75,
                                  radius * 0.55,
                                  radius * 0.40);
        [[NSBezierPath bezierPathWithOvalInRect:shine] fill];

        [[NSColor colorWithCalibratedWhite:0.05 alpha:0.65] setStroke];
        [[NSBezierPath bezierPathWithOvalInRect:oval] stroke];

        if (showLabels) {
            NSString *label = [NSString stringWithUTF8String:atom.symbol];
            NSDictionary *attrs = [NSDictionary dictionaryWithObjectsAndKeys:
                [NSFont boldSystemFontOfSize:12.0], NSFontAttributeName,
                [NSColor blackColor], NSForegroundColorAttributeName,
                nil];
            NSSize labelSize = [label sizeWithAttributes:attrs];
            NSPoint labelPoint = NSMakePoint(points[i].x - labelSize.width / 2.0,
                                             points[i].y - labelSize.height / 2.0);
            [label drawAtPoint:labelPoint withAttributes:attrs];
        }
    }

    NSString *caption = [NSString stringWithFormat:@"%s", molecule.name];
    NSDictionary *captionAttrs = [NSDictionary dictionaryWithObjectsAndKeys:
        [NSFont systemFontOfSize:14.0], NSFontAttributeName,
        [NSColor colorWithCalibratedWhite:0.15 alpha:1.0], NSForegroundColorAttributeName,
        nil];
    [caption drawAtPoint:NSMakePoint(12.0, 12.0) withAttributes:captionAttrs];
}

@end

@interface AppDelegate : NSObject <NSApplicationDelegate>
{
    NSWindow *window;
    MoleculeView *moleculeView;
    NSSlider *sliderX;
    NSSlider *sliderY;
    NSSlider *sliderZ;
    NSSlider *zoomSlider;
    NSButton *labelsButton;
    NSPopUpButton *moleculePopup;
}
@end

@implementation AppDelegate

- (void)applicationDidFinishLaunching:(NSNotification *)notification
{
    (void)notification;
#ifdef __APPLE__
    [NSApp setActivationPolicy:NSApplicationActivationPolicyRegular];
#endif
    [self buildMenu];
    [self buildWindow];
    [window makeKeyAndOrderFront:nil];
#ifdef __APPLE__
    [NSApp activateIgnoringOtherApps:YES];
#endif
}

- (BOOL)applicationShouldTerminateAfterLastWindowClosed:(NSApplication *)sender
{
    (void)sender;
    return YES;
}

- (void)buildMenu
{
    NSMenu *menuBar = [[NSMenu alloc] initWithTitle:@""];
    NSMenuItem *appMenuItem = [[NSMenuItem alloc] initWithTitle:@"Molecule" action:nil keyEquivalent:@""];
    [menuBar addItem:appMenuItem];
    [NSApp setMainMenu:menuBar];

    NSMenu *appMenu = [[NSMenu alloc] initWithTitle:@"Molecule"];
    [appMenu addItemWithTitle:@"Start" action:@selector(start:) keyEquivalent:@"r"];
    [appMenu addItemWithTitle:@"Stop" action:@selector(stop:) keyEquivalent:@"."];
    [appMenu addItemWithTitle:@"Reset" action:@selector(reset:) keyEquivalent:@"0"];
    [appMenu addItem:[NSMenuItem separatorItem]];
    [appMenu addItemWithTitle:@"Quit" action:@selector(terminate:) keyEquivalent:@"q"];
    [appMenuItem setSubmenu:appMenu];

#if !__has_feature(objc_arc)
    [menuBar release];
    [appMenuItem release];
    [appMenu release];
#endif
}

- (NSTextField *)labelWithString:(NSString *)string frame:(NSRect)frame
{
    NSTextField *label = [[NSTextField alloc] initWithFrame:frame];
    [label setStringValue:string];
    [label setBezeled:NO];
    [label setDrawsBackground:NO];
    [label setEditable:NO];
    [label setSelectable:NO];
    [label setFont:[NSFont systemFontOfSize:12.0]];
    return [label autorelease];
}

- (NSButton *)buttonWithTitle:(NSString *)title frame:(NSRect)frame action:(SEL)action
{
    NSButton *button = [[NSButton alloc] initWithFrame:frame];
    [button setTitle:title];
    [button setTarget:self];
    [button setAction:action];
    [button setBezelStyle:NSRoundedBezelStyle];
    return [button autorelease];
}

- (NSSlider *)sliderWithFrame:(NSRect)frame action:(SEL)action min:(double)min max:(double)max value:(double)value
{
    NSSlider *slider = [[NSSlider alloc] initWithFrame:frame];
    [slider setMinValue:min];
    [slider setMaxValue:max];
    [slider setDoubleValue:value];
    [slider setTarget:self];
    [slider setAction:action];
    return [slider autorelease];
}

- (void)buildWindow
{
    NSRect frame = NSMakeRect(100.0, 100.0, 720.0, 470.0);
    NSUInteger style = NSWindowStyleMaskTitled | NSWindowStyleMaskClosable |
        NSWindowStyleMaskMiniaturizable | NSWindowStyleMaskResizable;
    window = [[NSWindow alloc] initWithContentRect:frame
                                        styleMask:style
                                          backing:NSBackingStoreBuffered
                                            defer:NO];
    [window setTitle:@"Molecule"];

    NSView *content = [window contentView];
    [content setAutoresizesSubviews:YES];

    moleculeView = [[MoleculeView alloc] initWithFrame:NSMakeRect(18.0, 18.0, 480.0, 432.0)];
    [moleculeView setAutoresizingMask:NSViewWidthSizable | NSViewHeightSizable];
    [content addSubview:moleculeView];

    NSView *panel = [[NSView alloc] initWithFrame:NSMakeRect(516.0, 18.0, 186.0, 432.0)];
    [panel setAutoresizingMask:NSViewMinXMargin | NSViewHeightSizable];
    [content addSubview:panel];

    moleculePopup = [[NSPopUpButton alloc] initWithFrame:NSMakeRect(0.0, 394.0, 178.0, 26.0)];
    for (int i = 0; i < MoleculeCount; i++) {
        [moleculePopup addItemWithTitle:[NSString stringWithUTF8String:Molecules[i].name]];
    }
    [moleculePopup setTarget:self];
    [moleculePopup setAction:@selector(changeMolecule:)];
    [panel addSubview:moleculePopup];

    [panel addSubview:[self labelWithString:@"Euler X" frame:NSMakeRect(0.0, 350.0, 80.0, 18.0)]];
    sliderX = [[self sliderWithFrame:NSMakeRect(0.0, 326.0, 178.0, 22.0) action:@selector(changeAngle:)
                                  min:-M_PI max:M_PI value:-0.30] retain];
    [panel addSubview:sliderX];

    [panel addSubview:[self labelWithString:@"Euler Y" frame:NSMakeRect(0.0, 286.0, 80.0, 18.0)]];
    sliderY = [[self sliderWithFrame:NSMakeRect(0.0, 262.0, 178.0, 22.0) action:@selector(changeAngle:)
                                  min:-M_PI max:M_PI value:0.45] retain];
    [panel addSubview:sliderY];

    [panel addSubview:[self labelWithString:@"Euler Z" frame:NSMakeRect(0.0, 222.0, 80.0, 18.0)]];
    sliderZ = [[self sliderWithFrame:NSMakeRect(0.0, 198.0, 178.0, 22.0) action:@selector(changeAngle:)
                                  min:-M_PI max:M_PI value:0.10] retain];
    [panel addSubview:sliderZ];

    [panel addSubview:[self labelWithString:@"Magnify" frame:NSMakeRect(0.0, 158.0, 80.0, 18.0)]];
    zoomSlider = [[self sliderWithFrame:NSMakeRect(0.0, 134.0, 178.0, 22.0) action:@selector(changeZoom:)
                                    min:0.55 max:1.85 value:1.0] retain];
    [panel addSubview:zoomSlider];

    labelsButton = [[NSButton alloc] initWithFrame:NSMakeRect(0.0, 92.0, 178.0, 24.0)];
    [labelsButton setTitle:@"Labels"];
    [labelsButton setButtonType:NSSwitchButton];
    [labelsButton setTarget:self];
    [labelsButton setAction:@selector(toggleLabels:)];
    [panel addSubview:labelsButton];

    [panel addSubview:[self buttonWithTitle:@"Start" frame:NSMakeRect(0.0, 50.0, 84.0, 30.0) action:@selector(start:)]];
    [panel addSubview:[self buttonWithTitle:@"Stop" frame:NSMakeRect(94.0, 50.0, 84.0, 30.0) action:@selector(stop:)]];
    [panel addSubview:[self buttonWithTitle:@"Reset" frame:NSMakeRect(0.0, 10.0, 178.0, 30.0) action:@selector(reset:)]];

#if !__has_feature(objc_arc)
    [panel release];
#endif
}

- (void)changeMolecule:(id)sender
{
    [moleculeView setMoleculeIndex:(int)[sender indexOfSelectedItem]];
}

- (void)changeAngle:(id)sender
{
    (void)sender;
    [moleculeView setAngleX:[sliderX doubleValue]];
    [moleculeView setAngleY:[sliderY doubleValue]];
    [moleculeView setAngleZ:[sliderZ doubleValue]];
}

- (void)changeZoom:(id)sender
{
    [moleculeView setMagnification:[sender doubleValue]];
}

- (void)toggleLabels:(id)sender
{
    [moleculeView setShowLabels:([sender state] == NSOnState)];
}

- (void)start:(id)sender
{
    (void)sender;
    [moleculeView startMotor];
}

- (void)stop:(id)sender
{
    (void)sender;
    [moleculeView stopMotor];
}

- (void)reset:(id)sender
{
    (void)sender;
    [moleculeView stopMotor];
    [moleculeView resetView];
    [sliderX setDoubleValue:-0.30];
    [sliderY setDoubleValue:0.45];
    [sliderZ setDoubleValue:0.10];
    [zoomSlider setDoubleValue:1.0];
    [self changeAngle:nil];
    [self changeZoom:zoomSlider];
}

- (void)dealloc
{
#if !__has_feature(objc_arc)
    [window release];
    [moleculeView release];
    [sliderX release];
    [sliderY release];
    [sliderZ release];
    [zoomSlider release];
    [labelsButton release];
    [moleculePopup release];
    [super dealloc];
#endif
}

@end

int main(int argc, const char *argv[])
{
    (void)argc;
    (void)argv;
    NSAutoreleasePool *pool = [[NSAutoreleasePool alloc] init];
    NSApplication *application = [NSApplication sharedApplication];
    AppDelegate *delegate = [[AppDelegate alloc] init];
    [application setDelegate:delegate];
    [application run];
#if !__has_feature(objc_arc)
    [delegate release];
    [pool release];
#endif
    return 0;
}
