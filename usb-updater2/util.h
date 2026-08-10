
#ifndef min
#define min(a, b) ((a) < (b) ? (a) : (b))
#endif

#ifndef __packed
#define __packed __attribute__((packed))
#endif

#define USB_SUBCLASS_GOOGLE_UPDATE 0x53
#define USB_PROTOCOL_GOOGLE_UPDATE 0xff
#define USB_VID_GOOGLE             0x18d1
