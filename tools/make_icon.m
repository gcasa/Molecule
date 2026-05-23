#import <AppKit/AppKit.h>

static NSColor *RGB(CGFloat r, CGFloat g, CGFloat b, CGFloat a)
{
    return [NSColor colorWithCalibratedRed:r / 255.0
                                     green:g / 255.0
                                      blue:b / 255.0
                                     alpha:a];
}

static void FillCircle(CGFloat x, CGFloat y, CGFloat radius, NSColor *fill, CGFloat scale)
{
    NSRect rect = NSMakeRect(x - radius, y - radius, radius * 2.0, radius * 2.0);
    NSBezierPath *shadowPath = [NSBezierPath bezierPathWithOvalInRect:NSOffsetRect(rect, 0.0, -3.5 * scale)];
    [RGB(15, 23, 42, 0.22) setFill];
    [shadowPath fill];

    NSBezierPath *circle = [NSBezierPath bezierPathWithOvalInRect:rect];
    [fill setFill];
    [circle fill];
    [RGB(10, 18, 28, 0.55) setStroke];
    [circle setLineWidth:2.0 * scale];
    [circle stroke];

    NSRect shine = NSMakeRect(x - radius * 0.42, y + radius * 0.18,
                              radius * 0.72, radius * 0.45);
    [[NSColor colorWithCalibratedWhite:1.0 alpha:0.52] setFill];
    [[NSBezierPath bezierPathWithOvalInRect:shine] fill];
}

static void StrokeBond(CGFloat ax, CGFloat ay, CGFloat bx, CGFloat by, CGFloat scale)
{
    NSBezierPath *path = [NSBezierPath bezierPath];
    [path moveToPoint:NSMakePoint(ax, ay)];
    [path lineToPoint:NSMakePoint(bx, by)];
    [path setLineWidth:13.0 * scale];
    [path setLineCapStyle:NSRoundLineCapStyle];
    [RGB(226, 232, 240, 0.84) setStroke];
    [path stroke];

    [path setLineWidth:5.0 * scale];
    [RGB(71, 85, 105, 0.48) setStroke];
    [path stroke];
}

static void DrawIcon(CGFloat size)
{
    CGFloat s = size / 1024.0;
    NSRect canvas = NSMakeRect(0.0, 0.0, size, size);

    NSBezierPath *background = [NSBezierPath bezierPathWithRoundedRect:NSInsetRect(canvas, 36.0 * s, 36.0 * s)
                                                               xRadius:210.0 * s
                                                               yRadius:210.0 * s];
    NSGradient *gradient = [[NSGradient alloc] initWithStartingColor:RGB(18, 39, 52, 1.0)
                                                        endingColor:RGB(38, 116, 118, 1.0)];
    [gradient drawInBezierPath:background angle:42.0];
    [gradient release];

    NSBezierPath *inner = [NSBezierPath bezierPathWithRoundedRect:NSInsetRect(canvas, 74.0 * s, 74.0 * s)
                                                          xRadius:176.0 * s
                                                          yRadius:176.0 * s];
    [RGB(255, 255, 255, 0.11) setStroke];
    [inner setLineWidth:7.0 * s];
    [inner stroke];

    NSBezierPath *orbitalA = [NSBezierPath bezierPathWithOvalInRect:NSMakeRect(184.0 * s, 250.0 * s, 656.0 * s, 392.0 * s)];
    [orbitalA setLineWidth:5.0 * s];
    [RGB(148, 215, 207, 0.28) setStroke];
    [orbitalA stroke];

    NSAffineTransform *rotate = [NSAffineTransform transform];
    [rotate translateXBy:512.0 * s yBy:512.0 * s];
    [rotate rotateByDegrees:62.0];
    [rotate translateXBy:-512.0 * s yBy:-512.0 * s];
    NSBezierPath *orbitalB = [orbitalA copy];
    [orbitalB transformUsingAffineTransform:rotate];
    [RGB(229, 231, 235, 0.18) setStroke];
    [orbitalB stroke];
    [orbitalB release];

    CGFloat cx = 512.0 * s, cy = 514.0 * s;
    CGFloat c1x = 343.0 * s, c1y = 592.0 * s;
    CGFloat c2x = 672.0 * s, c2y = 622.0 * s;
    CGFloat o1x = 706.0 * s, o1y = 396.0 * s;
    CGFloat h1x = 278.0 * s, h1y = 385.0 * s;
    CGFloat h2x = 812.0 * s, h2y = 722.0 * s;

    StrokeBond(c1x, c1y, cx, cy, s);
    StrokeBond(cx, cy, c2x, c2y, s);
    StrokeBond(cx, cy, o1x, o1y, s);
    StrokeBond(c1x, c1y, h1x, h1y, s);
    StrokeBond(c2x, c2y, h2x, h2y, s);

    FillCircle(h1x, h1y, 62.0 * s, RGB(245, 247, 250, 1.0), s);
    FillCircle(h2x, h2y, 58.0 * s, RGB(245, 247, 250, 1.0), s);
    FillCircle(c1x, c1y, 95.0 * s, RGB(26, 32, 44, 1.0), s);
    FillCircle(c2x, c2y, 88.0 * s, RGB(31, 41, 55, 1.0), s);
    FillCircle(o1x, o1y, 105.0 * s, RGB(220, 62, 54, 1.0), s);
    FillCircle(cx, cy, 122.0 * s, RGB(70, 166, 154, 1.0), s);
}

static BOOL WriteIconPNG(NSString *path, NSInteger size)
{
    NSBitmapImageRep *rep = [[NSBitmapImageRep alloc] initWithBitmapDataPlanes:NULL
                                                                    pixelsWide:size
                                                                    pixelsHigh:size
                                                                 bitsPerSample:8
                                                               samplesPerPixel:4
                                                                      hasAlpha:YES
                                                                      isPlanar:NO
                                                                colorSpaceName:NSCalibratedRGBColorSpace
                                                                   bytesPerRow:0
                                                                  bitsPerPixel:0];
    NSGraphicsContext *context = [NSGraphicsContext graphicsContextWithBitmapImageRep:rep];
    [NSGraphicsContext saveGraphicsState];
    [NSGraphicsContext setCurrentContext:context];
    DrawIcon((CGFloat)size);
    [NSGraphicsContext restoreGraphicsState];

    NSData *data = [rep representationUsingType:NSPNGFileType properties:[NSDictionary dictionary]];
    BOOL ok = [data writeToFile:path atomically:YES];
    [rep release];
    return ok;
}

int main(int argc, const char *argv[])
{
    NSAutoreleasePool *pool = [[NSAutoreleasePool alloc] init];
    if (argc != 2) {
        fprintf(stderr, "usage: make_icon OUTPUT.iconset\n");
        [pool release];
        return 2;
    }

    NSString *outputDir = [NSString stringWithUTF8String:argv[1]];
    NSFileManager *fm = [NSFileManager defaultManager];
    if (![fm createDirectoryAtPath:outputDir
       withIntermediateDirectories:YES
                        attributes:nil
                             error:nil]) {
        fprintf(stderr, "failed to create %s\n", argv[1]);
        [pool release];
        return 1;
    }

    NSDictionary *icons = [NSDictionary dictionaryWithObjectsAndKeys:
        [NSNumber numberWithInt:16], @"icon_16x16.png",
        [NSNumber numberWithInt:32], @"icon_16x16@2x.png",
        [NSNumber numberWithInt:32], @"icon_32x32.png",
        [NSNumber numberWithInt:64], @"icon_32x32@2x.png",
        [NSNumber numberWithInt:128], @"icon_128x128.png",
        [NSNumber numberWithInt:256], @"icon_128x128@2x.png",
        [NSNumber numberWithInt:256], @"icon_256x256.png",
        [NSNumber numberWithInt:512], @"icon_256x256@2x.png",
        [NSNumber numberWithInt:512], @"icon_512x512.png",
        [NSNumber numberWithInt:1024], @"icon_512x512@2x.png",
        nil];

    for (NSString *name in icons) {
        NSString *path = [outputDir stringByAppendingPathComponent:name];
        if (!WriteIconPNG(path, [[icons objectForKey:name] intValue])) {
            fprintf(stderr, "failed to write %s\n", [path UTF8String]);
            [pool release];
            return 1;
        }
    }

    [pool release];
    return 0;
}
