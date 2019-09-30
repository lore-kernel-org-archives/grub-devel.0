Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iEtCu-0001jW-Ie
	for mharc-grub-devel@gnu.org; Mon, 30 Sep 2019 06:47:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45077)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iEtCo-0001dz-8r
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:47:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iEtCj-0008VU-L2
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:47:02 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:37310)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iEtCj-0008Ur-7P
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:46:57 -0400
Received: by mail-ed1-x542.google.com with SMTP id r4so8188789edy.4
 for <grub-devel@gnu.org>; Mon, 30 Sep 2019 03:46:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=X9ilubnJjmgRCYw0omlAYv1+oNX9GwTQTvS4he6Ywnc=;
 b=fkx/JTHljQMrre60+ynArAMcDESmpum8CPKNzblJSeSbkG0lmUFS9Z09XwPsPm/mGA
 ZxyES6mXmU4ToFu3eD26Dlp4hSCWl57gK8fUFFHtZNtiOGlgQgyvLDYCzjE7nN20VlTE
 TmmTMms7bGTWqmbVcKEJY6Bq+PHererrAxVm20nmXoYKEGB1YKF+OzTNrmIAGZA0KMIv
 2NBJYLdR8QuJhfrQf7ijQKjU8D0dZRHRkB7txscb2mtbp3AHU5cqSowMDMIc5LIkgh3t
 DaAEwHVmCwiZP4mUS/TEA7aT6auKvTrSdsGfK89yhZrbHsE7IamBO9hP/c2T7t27f8UN
 iFtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=X9ilubnJjmgRCYw0omlAYv1+oNX9GwTQTvS4he6Ywnc=;
 b=gKADog9L4/NShVYXsB0vq/qoWQBmcSmo3BSWSOLKCyFcnAkm9AfhI1PYMMhWj69veS
 9v37l6sbnARD8X9meHgSR9w7mGgt/Bs71AEnnq7ImXFAiuwfHRYisl9tKp8zjYc+Rcbb
 DOIR7N9rmcv8Fx8KnEuewvNZ96eHRJgObQnSS6mEsZfThr2ttekyEBs5TcZ9aXpmxdFd
 YI+kJ4aVIyXtq/y+rJrHpr610zGoBnQaFFDVaV8XH/4nELVMD3BVSH96HbZI+12J0Y2+
 8Nrucv9LFfTpbqKdqtZ9d6pg5JjWQg4UC6jSLgSMaHmK/VCwsLcvHeO3jiiS8rC2D+Hp
 W4Qw==
X-Gm-Message-State: APjAAAW9WrzQ4Sl05vYeSpGdKF8MJPaZrY6g5xAEngm+zRtBxL2QjS9V
 gLTgn/ENaMYKYq0CfGJVTsZRRpovl3ehGLboSvepb8cO0Mg=
X-Google-Smtp-Source: APXvYqxjWT4hW2YV3hsh45M38q04hoxogpIyhob/AAnGRHLKrg1SM8/P3b+b56CoIJdjJMy5asAH3k+iktrcW4HBVhM=
X-Received: by 2002:a17:906:3717:: with SMTP id
 d23mr18666681ejc.266.1569840415209; 
 Mon, 30 Sep 2019 03:46:55 -0700 (PDT)
MIME-Version: 1.0
References: <CAFR2wo5OnRkzy0mQnCErKdYUhov4iHDXqxjur1i++z_ME=GKww@mail.gmail.com>
In-Reply-To: <CAFR2wo5OnRkzy0mQnCErKdYUhov4iHDXqxjur1i++z_ME=GKww@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 30 Sep 2019 13:46:42 +0300
Message-ID: <CAEaD8JNTBNTFxiXUTdb4rrkjvj5Voy-7Rp1g3z4beR9C-iwLrg@mail.gmail.com>
Subject: Re: [PATCH] usb_gamepad: Add support for Logitech Rumble Gamepad F510
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000004d7dfd0593c2f494"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::542
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 30 Sep 2019 10:47:07 -0000

--0000000000004d7dfd0593c2f494
Content-Type: text/plain; charset="UTF-8"

Patch looks good in concept but I have few questions:
1. How is it different from normal HID
2. Why do you do custom mapping I'm the driver, why not just pass the
events pretty much as is
3. Why is it predicated on a particular device model rather than on device
class?

On Sun, 29 Sep 2019, 15:59 Alexey Kutepov, <tsodingbiz@gmail.com> wrote:

> Hello!
>
> I have a little bit of a strange patch to propose. Some time ago I saw
> an interesting thread on Steam asking if it's possible to control GRUB
> with a Gamepad
> https://steamcommunity.com/groups/steamuniverse/discussions/0/558751660797029626/
> and I thought "this is a pretty interesting use case for some kind of
> custom multimedia stations where you control everything (down to the
> bootloader) with a gamepad!" So I implemented usb_gamepad module
> hoping that it could be useful to somebody.
>
> The idea behind the module is very simple:
>
> - Attach to an HID USB device that is gamepad
> - Create a GRUB terminal input
> - Map actions from the gamepad to GRUB terminal input keys
>
> The module registers a bunch of commands to configure the mapping. A
> basic usb_gamepad configuration in grub.cfg looks like this:
>
> ```
> insmod usb_gamepad
> terminal_input --append usb_gamepad0
> gamepad_dpad U name up
> gamepad_dpad D name down
> gamepad_btn  1 code 13
> ```
>
> It maps D-pad up/down directions to up/down keys correspondingly and
> the first button to Enter key, so you can select an OS to boot in a
> pretty conventional way.
>
> Unfortunately, it only works with Logitech Rumble Gamepad F510
> [046d:c218] in DirectInput mode, because this is the only Gamepad I
> have and I don't understand how XInput works. But I made a genuine
> effort to structure the module so it's relatively easy to extend. So
> if anybody later needs support for a different gamepad they can try to
> extend/modify usb_gamepad module instead of implementing everything
> from scratch.
>
> If this is too "out of scope" for the GRUB project, I'm ok with this
> patch being rejected. If this is something useful I'm ready for your
> feedback and critisim to get this patch to acceptable state.
>
> Regards,
> Alexey
> ---
>  grub-core/Makefile.core.def  |   6 +
>  grub-core/term/usb_gamepad.c | 683 +++++++++++++++++++++++++++++++++++
>  2 files changed, 689 insertions(+)
>  create mode 100644 grub-core/term/usb_gamepad.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 474a63e68..8046918e9 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -599,6 +599,12 @@ module = {
>    enable = usb;
>  };
>
> +module = {
> +  name = usb_gamepad;
> +  common = term/usb_gamepad.c;
> +  enable = usb;
> +};
> +
>  module = {
>    name = usbserial_common;
>    common = bus/usb/serial/common.c;
> diff --git a/grub-core/term/usb_gamepad.c b/grub-core/term/usb_gamepad.c
> new file mode 100644
> index 000000000..c7bb25969
> --- /dev/null
> +++ b/grub-core/term/usb_gamepad.c
> @@ -0,0 +1,683 @@
> +#include <grub/dl.h>
> +#include <grub/term.h>
> +#include <grub/usb.h>
> +#include <grub/command.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3");
> +
> +typedef enum {
> +    DIR_UP = 0x0,
> +    DIR_UPRIGHT,
> +    DIR_RIGHT,
> +    DIR_DOWNRIGHT,
> +    DIR_DOWN,
> +    DIR_DOWNLEFT,
> +    DIR_LEFT,
> +    DIR_UPLEFT,
> +    DIR_CENTERED,
> +
> +    DIR_COUNT
> +} dir_t;
> +
> +typedef enum {
> +    SIDE_LEFT = 0x0,
> +    SIDE_RIGHT,
> +
> +    SIDE_COUNT
> +} side_t;
> +
> +#define BUTTONS_COUNT 4
> +#define GAMEPADS_CAPACITY 16
> +#define KEY_QUEUE_CAPACITY 32
> +#define USB_REPORT_SIZE 8
> +
> +#define LOGITECH_VENDORID 0x046d
> +#define RUMBLEPAD_PRODUCTID 0xc218
> +
> +static int dpad_mapping[DIR_COUNT] = { GRUB_TERM_NO_KEY };
> +static int button_mapping[BUTTONS_COUNT] = { GRUB_TERM_NO_KEY };
> +static int bumper_mapping[SIDE_COUNT] = { GRUB_TERM_NO_KEY };
> +static int trigger_mapping[SIDE_COUNT] = { GRUB_TERM_NO_KEY };
> +static int stick_mapping[SIDE_COUNT][DIR_COUNT] = { GRUB_TERM_NO_KEY };
> +static int stick_press_mapping[SIDE_COUNT] = { GRUB_TERM_NO_KEY };
> +static int options_mapping[SIDE_COUNT] = { GRUB_TERM_NO_KEY };
> +
> +struct logitech_rumble_f510_report
> +{
> +    grub_uint8_t stick_axes[SIDE_COUNT * 2];
> +    grub_uint8_t dpad: 4;
> +    grub_uint8_t buttons: 4;
> +    grub_uint8_t bumpers: 2;
> +    grub_uint8_t triggers: 2;
> +    grub_uint8_t options: 2;
> +    grub_uint8_t sticks: 2;
> +    grub_uint8_t mode;
> +    grub_uint8_t padding;
> +};
> +
> +struct grub_usb_gamepad_data
> +{
> +    grub_usb_device_t usbdev;
> +    int configno;
> +    int interfno;
> +    struct grub_usb_desc_endp *endp;
> +    grub_usb_transfer_t transfer;
> +    grub_uint8_t prev_report[USB_REPORT_SIZE];
> +    grub_uint8_t report[USB_REPORT_SIZE];
> +    int key_queue[KEY_QUEUE_CAPACITY];
> +    int key_queue_begin;
> +    int key_queue_size;
> +};
> +
> +static grub_uint8_t initial_logitech_rumble_f510_report[USB_REPORT_SIZE]
> = {
> +    0x00, 0x00, 0x00, 0x00, 0x08, 0x00, 0x04, 0xff
> +};
> +
> +static struct grub_term_input gamepads[GAMEPADS_CAPACITY];
> +
> +static inline
> +void key_queue_push(struct grub_usb_gamepad_data *data, int key)
> +{
> +    data->key_queue[(data->key_queue_begin + data->key_queue_size) %
> KEY_QUEUE_CAPACITY] = key;
> +
> +    if (data->key_queue_size < KEY_QUEUE_CAPACITY) {
> +        data->key_queue_size++;
> +    } else {
> +        data->key_queue_begin = (data->key_queue_begin + 1) %
> KEY_QUEUE_CAPACITY;
> +    }
> +}
> +
> +static inline
> +int key_queue_pop(struct grub_usb_gamepad_data *data)
> +{
> +    if (data->key_queue_size <= 0) {
> +        return GRUB_TERM_NO_KEY;
> +    }
> +
> +    int key = data->key_queue[data->key_queue_begin];
> +    data->key_queue_begin = (data->key_queue_begin + 1) %
> KEY_QUEUE_CAPACITY;
> +    data->key_queue_size--;
> +
> +    return key;
> +}
> +
> +static dir_t
> +dir_by_coords(grub_uint8_t x0, grub_uint8_t y0)
> +{
> +    grub_int32_t x = x0;
> +    grub_int32_t y = y0;
> +    x -= 127;
> +    y -= 127;
> +
> +    const grub_int32_t t = 3276;
> +
> +    if (x * x + y * y > t) {
> +        const grub_int32_t d = 40;
> +#define POS(a) ((a) > (d))
> +#define ZERO(a) ((grub_int32_t)grub_abs(a) <= (d))
> +#define NEG(a) ((a) < -(d))
> +        if (POS(x) && ZERO(y)) {
> +            return DIR_RIGHT;
> +        } else if (POS(x) && NEG(y)) {
> +            return DIR_UPRIGHT;
> +        } else if (ZERO(x) && NEG(y)) {
> +            return DIR_UP;
> +        } else if (NEG(x) && NEG(y)) {
> +            return DIR_UPLEFT;
> +        } else if (NEG(x) && ZERO(y)) {
> +            return DIR_LEFT;
> +        } else if (NEG(x) && POS(y)) {
> +            return DIR_DOWNLEFT;
> +        } else if (ZERO(x) && POS(y)) {
> +            return DIR_DOWN;
> +        } else if (POS(x) && POS(y)) {
> +            return DIR_DOWNRIGHT;
> +        }
> +#undef POS
> +#undef ZERO
> +#undef NEG
> +    }
> +
> +    return DIR_CENTERED;
> +}
> +
> +static void logitech_rumble_f510_generate_keys(struct
> grub_usb_gamepad_data *data)
> +{
> +#define IS_PRESSED(buttons, i) ((buttons) & (1 << (i)))
> +    struct logitech_rumble_f510_report *prev_report = (struct
> logitech_rumble_f510_report *)data->prev_report;
> +    struct logitech_rumble_f510_report *report = (struct
> logitech_rumble_f510_report *)data->report;
> +
> +    if (prev_report->dpad != report->dpad) {
> +        key_queue_push(data, dpad_mapping[report->dpad]);
> +    }
> +
> +    for (int i = 0; i < BUTTONS_COUNT; ++i) {
> +        if (!IS_PRESSED(prev_report->buttons, i)
> +            && IS_PRESSED(report->buttons, i)) {
> +            key_queue_push(data, button_mapping[i]);
> +        }
> +    }
> +
> +    for (int side = 0; side < SIDE_COUNT; ++side) {
> +        if (!IS_PRESSED(prev_report->bumpers, side)
> +            && IS_PRESSED(report->bumpers, side)) {
> +            key_queue_push(data, bumper_mapping[side]);
> +        }
> +
> +        if (!IS_PRESSED(prev_report->triggers, side)
> +            && IS_PRESSED(report->triggers, side)) {
> +            key_queue_push(data, trigger_mapping[side]);
> +        }
> +
> +        dir_t prev_dir = dir_by_coords(
> +            prev_report->stick_axes[side * 2],
> +            prev_report->stick_axes[side * 2 + 1]);
> +
> +        dir_t dir = dir_by_coords(
> +            report->stick_axes[side * 2],
> +            report->stick_axes[side * 2 + 1]);
> +
> +        if (prev_dir != dir) {
> +            key_queue_push(data, stick_mapping[side][dir]);
> +        }
> +
> +        if (!IS_PRESSED(prev_report->sticks, side)
> +            && IS_PRESSED(report->sticks, side)) {
> +            key_queue_push(data, stick_press_mapping[side]);
> +        }
> +
> +        if (!IS_PRESSED(prev_report->options, side)
> +            && IS_PRESSED(report->options, side)) {
> +            key_queue_push(data, options_mapping[side]);
> +        }
> +    }
> +#undef IS_PRESSED
> +}
> +
> +static int
> +usb_gamepad_getkey (struct grub_term_input *term)
> +{
> +    struct grub_usb_gamepad_data *termdata = term->data;
> +    grub_size_t actual;
> +
> +    grub_usb_err_t err = grub_usb_check_transfer (termdata->transfer,
> &actual);
> +
> +    if (err != GRUB_USB_ERR_WAIT) {
> +        logitech_rumble_f510_generate_keys(termdata);
> +        grub_memcpy(termdata->prev_report, termdata->report,
> USB_REPORT_SIZE);
> +
> +        termdata->transfer = grub_usb_bulk_read_background (
> +            termdata->usbdev,
> +            termdata->endp,
> +            sizeof (termdata->report),
> +            (char *) &termdata->report);
> +
> +        if (!termdata->transfer)
> +        {
> +            grub_print_error ();
> +        }
> +    }
> +
> +    return key_queue_pop(termdata);
> +}
> +
> +static int
> +usb_gamepad_getkeystatus (struct grub_term_input *term __attribute__
> ((unused)))
> +{
> +    return 0;
> +}
> +
> +static void
> +grub_usb_gamepad_detach (grub_usb_device_t usbdev,
> +                         int config __attribute__ ((unused)),
> +                         int interface __attribute__ ((unused)))
> +{
> +    grub_dprintf("usb_gamepad", "Detaching usb_gamepad...\n");
> +
> +    for (grub_size_t i = 0; i < ARRAY_SIZE(gamepads); ++i) {
> +        if (!gamepads[i].data) {
> +            continue;
> +        }
> +
> +        struct grub_usb_gamepad_data *data = gamepads[i].data;
> +
> +        if (data->usbdev != usbdev) {
> +            continue;
> +        }
> +
> +        if (data->transfer) {
> +            grub_usb_cancel_transfer(data->transfer);
> +        }
> +
> +        grub_term_unregister_input(&gamepads[i]);
> +        grub_free((char *) gamepads[i].name);
> +        gamepads[i].name = NULL;
> +        grub_free(gamepads[i].data);
> +        gamepads[i].data = NULL;
> +    }
> +}
> +
> +
> +static int
> +grub_usb_gamepad_attach(grub_usb_device_t usbdev, int configno, int
> interfno)
> +{
> +    if ((usbdev->descdev.vendorid != LOGITECH_VENDORID)
> +        || (usbdev->descdev.prodid != RUMBLEPAD_PRODUCTID)) {
> +        grub_dprintf("usb_gamepad",
> +                     "Ignoring vendor %x, product %x. "
> +                     "Only vendor %x and product %x are supported\n",
> +                     usbdev->descdev.vendorid,
> +                     usbdev->descdev.prodid,
> +                     LOGITECH_VENDORID,
> +                     RUMBLEPAD_PRODUCTID);
> +        return 0;
> +    }
> +
> +    grub_dprintf("usb_gamepad", "usb_gamepad configno: %d, interfno:
> %d\n", configno, interfno);
> +
> +    unsigned curnum = 0;
> +    for (curnum = 0; curnum < ARRAY_SIZE(gamepads); ++curnum)
> +        if (gamepads[curnum].data == 0)
> +            break;
> +
> +    if (curnum >= ARRAY_SIZE(gamepads)) {
> +        grub_dprintf("usb_gamepad",
> +                     "Reached limit of attached gamepads. The limit is
> %d.\n",
> +                     GAMEPADS_CAPACITY);
> +        return 0;
> +    }
> +
> +    grub_dprintf("usb_gamepad", "Endpoints: %d\n",
> +
> usbdev->config[configno].interf[interfno].descif->endpointcnt);
> +
> +    struct grub_usb_desc_endp *endp = NULL;
> +    int j = 0;
> +    for (j = 0;
> +         j <
> usbdev->config[configno].interf[interfno].descif->endpointcnt;
> +         j++)
> +    {
> +        endp = &usbdev->config[configno].interf[interfno].descendp[j];
> +
> +        if ((endp->endp_addr & 128) && grub_usb_get_ep_type(endp)
> +            == GRUB_USB_EP_INTERRUPT)
> +            break;
> +    }
> +
> +    if (j ==
> usbdev->config[configno].interf[interfno].descif->endpointcnt) {
> +        grub_dprintf("usb_gamepad", "No fitting endpoints found.\n");
> +        return 0;
> +    }
> +
> +    grub_dprintf ("usb_gamepad", "HID usb_gamepad found! Endpoint: %d\n",
> j);
> +
> +    struct grub_usb_gamepad_data *data = grub_malloc(sizeof(struct
> grub_usb_gamepad_data));
> +    if (!data) {
> +        grub_print_error();
> +        return 0;
> +    }
> +
> +    gamepads[curnum].name = grub_xasprintf("usb_gamepad%d", curnum);
> +    gamepads[curnum].getkey = usb_gamepad_getkey;
> +    gamepads[curnum].getkeystatus = usb_gamepad_getkeystatus;
> +    gamepads[curnum].data = data;
> +    gamepads[curnum].next = 0;
> +
> +    usbdev->config[configno].interf[interfno].detach_hook =
> grub_usb_gamepad_detach;
> +    data->usbdev = usbdev;
> +    data->configno = configno;
> +    data->interfno = interfno;
> +    data->endp = endp;
> +    data->key_queue_begin = 0;
> +    data->key_queue_size = 0;
> +    grub_memcpy(data->prev_report,
> initial_logitech_rumble_f510_report, USB_REPORT_SIZE);
> +    data->transfer = grub_usb_bulk_read_background (
> +        usbdev,
> +        data->endp,
> +        sizeof (data->report),
> +        (char *) &data->report);
> +
> +    if (!data->transfer) {
> +        grub_print_error ();
> +        return 0;
> +    }
> +
> +    grub_term_register_input_active("usb_gamepad", &gamepads[curnum]);
> +
> +    return 0;
> +}
> +
> +struct dir_name_t
> +{
> +    const char *name;
> +    dir_t value;
> +};
> +
> +static struct dir_name_t dir_names[] = {
> +    {"U",  DIR_UP},
> +    {"UR", DIR_UPRIGHT},
> +    {"RU", DIR_UPRIGHT},
> +    {"R",  DIR_RIGHT},
> +    {"DR", DIR_DOWNRIGHT},
> +    {"RD", DIR_DOWNRIGHT},
> +    {"D",  DIR_DOWN},
> +    {"DL", DIR_DOWNLEFT},
> +    {"LD", DIR_DOWNLEFT},
> +    {"L",  DIR_LEFT},
> +    {"UL", DIR_UPLEFT},
> +    {"LU", DIR_UPLEFT},
> +    {"C" , DIR_CENTERED}
> +};
> +
> +static grub_err_t
> +parse_dir_by_name(const char *name,
> +                  dir_t *dir)
> +{
> +    for (grub_size_t i = 0; i < ARRAY_SIZE(dir_names); ++i) {
> +        if (grub_strcmp(name, dir_names[i].name) == 0) {
> +            *dir = dir_names[i].value;
> +            return GRUB_ERR_NONE;
> +        }
> +    }
> +
> +    return grub_error(
> +        GRUB_ERR_BAD_ARGUMENT,
> +        N_("%s is not a valid direction name"),
> +        name);
> +}
> +
> +typedef struct {
> +    const char *name;
> +    int keycode;
> +} key_mapping_t;
> +
> +static key_mapping_t key_mapping[] = {
> +    {"up",       GRUB_TERM_KEY_UP},
> +    {"down",     GRUB_TERM_KEY_DOWN},
> +    {"left",     GRUB_TERM_KEY_LEFT},
> +    {"right",    GRUB_TERM_KEY_RIGHT},
> +    {"home",     GRUB_TERM_KEY_HOME},
> +    {"end",      GRUB_TERM_KEY_END},
> +    {"dc",       GRUB_TERM_KEY_DC},
> +    {"ppage",    GRUB_TERM_KEY_PPAGE},
> +    {"npage",    GRUB_TERM_KEY_NPAGE},
> +    {"f1",       GRUB_TERM_KEY_F1},
> +    {"f2",       GRUB_TERM_KEY_F2},
> +    {"f3",       GRUB_TERM_KEY_F3},
> +    {"f4",       GRUB_TERM_KEY_F4},
> +    {"f5",       GRUB_TERM_KEY_F5},
> +    {"f6",       GRUB_TERM_KEY_F6},
> +    {"f7",       GRUB_TERM_KEY_F7},
> +    {"f8",       GRUB_TERM_KEY_F8},
> +    {"f9",       GRUB_TERM_KEY_F9},
> +    {"f10",      GRUB_TERM_KEY_F10},
> +    {"f11",      GRUB_TERM_KEY_F11},
> +    {"f12",      GRUB_TERM_KEY_F12},
> +    {"insert",   GRUB_TERM_KEY_INSERT},
> +    {"center",   GRUB_TERM_KEY_CENTER},
> +    {"esc",      GRUB_TERM_ESC},
> +    {"tab",      GRUB_TERM_TAB},
> +    {"bspace",   GRUB_TERM_BACKSPACE},
> +    {"space",    32},
> +};
> +
> +static
> +grub_err_t parse_keycode_name(const char *type,
> +                              const char *input,
> +                              int *keycode)
> +{
> +    if (grub_strcmp(type, "code") == 0) {
> +        *keycode = grub_strtol(input, 0, 10);
> +
> +        if (grub_errno) {
> +            return grub_error(grub_errno, N_("`%s` is not a number"),
> input);
> +        }
> +    } else if (grub_strcmp(type, "char") == 0) {
> +        if (grub_strlen(input) <= 0) {
> +            return grub_error(
> +                GRUB_ERR_BAD_ARGUMENT,
> +                N_("Cannot accept an empty string as character for
> mapping"));
> +        }
> +
> +        *keycode = input[0];
> +    } else if (grub_strcmp(type, "name") == 0) {
> +        const int n = sizeof(key_mapping) / sizeof(key_mapping[0]);
> +        for (int i = 0; i < n; ++i) {
> +            if (grub_strcmp(input, key_mapping[i].name) == 0) {
> +                *keycode = key_mapping[i].keycode;
> +                return GRUB_ERR_NONE;
> +            }
> +        }
> +
> +        return grub_error(
> +            GRUB_ERR_BAD_ARGUMENT,
> +            N_("`%s` is not a correct key name"),
> +            input);
> +    } else {
> +        return grub_error(
> +            GRUB_ERR_BAD_ARGUMENT,
> +            N_("`%s` is not a correct keycode mapping type"),
> +            type);
> +    }
> +
> +    return GRUB_ERR_NONE;
> +}
> +
> +#define ASSERT_ARGC(argc, N)                            \
> +    do {                                                \
> +        if (argc < N) {                                 \
> +            return grub_error(                          \
> +                GRUB_ERR_BAD_ARGUMENT,                  \
> +                N_("Expected at least %d arguments"),   \
> +                N);                                     \
> +        }                                               \
> +    } while(0)
> +
> +static grub_err_t
> +grub_cmd_gamepad_btn(grub_command_t cmd __attribute__((unused)),
> +                     int argc, char **args)
> +{
> +    ASSERT_ARGC(argc, 3);
> +
> +    long button_number = grub_strtol(args[0], 0, 10);
> +    if (grub_errno) {
> +        return grub_error(
> +            grub_errno,
> +            N_("Expected button number. `%s` is not a number."),
> +            args[0]);
> +    }
> +
> +    if (!(0 <= button_number && button_number < 4)) {
> +        return grub_error(
> +            GRUB_ERR_BAD_ARGUMENT,
> +            N_("Button number should be within the range of 0-3."));
> +    }
> +
> +    int keycode = 0;
> +    grub_err_t err = parse_keycode_name(args[1], args[2], &keycode);
> +    if (err) {
> +        return err;
> +    }
> +
> +    button_mapping[button_number] = keycode;
> +
> +    return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_cmd_gamepad_dpad(grub_command_t cmd __attribute__((unused)),
> +                      int argc, char **args)
> +{
> +    ASSERT_ARGC(argc, 3);
> +
> +    dir_t dpad_dir = 0;
> +    grub_err_t err = parse_dir_by_name(args[0], &dpad_dir);
> +    if (err) {
> +        return err;
> +    }
> +
> +    int keycode = 0;
> +    err = parse_keycode_name(args[1], args[2], &keycode);
> +    if (err) {
> +        return err;
> +    }
> +
> +    dpad_mapping[dpad_dir] = keycode;
> +
> +    return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_cmd_gamepad_sided(grub_command_t cmd, int argc, char **args)
> +{
> +    side_t side =
> +        cmd->name[8] == 'l'
> +        ? SIDE_LEFT
> +        : SIDE_RIGHT;
> +
> +    dir_t dir = DIR_CENTERED;
> +    int keycode = 0;
> +    grub_err_t err = GRUB_ERR_NONE;
> +
> +    switch (cmd->name[9]) {
> +    case 'b': {
> +        ASSERT_ARGC(argc, 2);
> +
> +        err = parse_keycode_name(args[0], args[1], &keycode);
> +        if (err) {
> +            return err;
> +        }
> +
> +        bumper_mapping[side] = keycode;
> +    } break;
> +
> +    case 't': {
> +        ASSERT_ARGC(argc, 2);
> +
> +        err = parse_keycode_name(args[0], args[1], &keycode);
> +        if (err) {
> +            return err;
> +        }
> +
> +        trigger_mapping[side] = keycode;
> +    } break;
> +
> +    case 's': {
> +        ASSERT_ARGC(argc, 3);
> +
> +        if (grub_strcmp(args[0], "P") == 0) {
> +            err = parse_keycode_name(args[1], args[2], &keycode);
> +            if (err) {
> +                return err;
> +            }
> +
> +            stick_press_mapping[side] = keycode;
> +        } else {
> +            err = parse_dir_by_name(args[0], &dir);
> +            if (err) {
> +                return err;
> +            }
> +
> +            err = parse_keycode_name(args[1], args[2], &keycode);
> +            if (err) {
> +                return err;
> +            }
> +
> +            stick_mapping[side][dir] = keycode;
> +        }
> +    } break;
> +    }
> +
> +    return GRUB_ERR_NONE;
> +}
> +
> +static grub_err_t
> +grub_cmd_gamepad_options(grub_command_t cmd, int argc, char **args)
> +{
> +    ASSERT_ARGC(argc, 2);
> +
> +    int keycode = 0;
> +    grub_err_t err = parse_keycode_name(args[0], args[1], &keycode);
> +    if (err) {
> +        return err;
> +    }
> +
> +    if (cmd->name[8] == 'b') {
> +        options_mapping[SIDE_LEFT] = keycode;
> +    } else if (cmd->name[8] == 's') {
> +        options_mapping[SIDE_RIGHT] = keycode;
> +    }
> +
> +    return GRUB_ERR_NONE;
> +}
> +
> +static struct grub_usb_attach_desc attach_hook =
> +{
> +    .class = GRUB_USB_CLASS_HID,
> +    .hook = grub_usb_gamepad_attach
> +};
> +
> +struct command_proto {
> +    const char *name;
> +    grub_command_func_t func;
> +    const char *summary;
> +    const char *description;
> +};
> +
> +static struct command_proto cmds_proto[] = {
> +    {"gamepad_dpad",grub_cmd_gamepad_dpad,N_("<dpad-direction>
> <key>"),N_("Map gamepad dpad direction to a key")},
> +    {"gamepad_btn",grub_cmd_gamepad_btn,N_("<button-number>
> <key>"),N_("Map gamepad button to a key")},
> +    {"gamepad_lb",grub_cmd_gamepad_sided,N_("<key>"),N_("Map gamepad
> Left Bumper to a key")},
> +    {"gamepad_rb",grub_cmd_gamepad_sided,N_("<key>"),N_("Map gamepad
> Right Bumper to a key")},
> +    {"gamepad_lt",grub_cmd_gamepad_sided,N_("<key>"),N_("Map gamepad
> Left Trigger to a key")},
> +    {"gamepad_rt",grub_cmd_gamepad_sided,N_("<key>"),N_("Map gamepad
> Right Trigger to a key")},
> +    {"gamepad_ls",grub_cmd_gamepad_sided,N_("<direction|P>
> <key>"),N_("Map gamepad Left Stick Action to a key")},
> +    {"gamepad_rs",grub_cmd_gamepad_sided,N_("<direction|P>
> <key>"),N_("Map gamepad Right Stick Action to a key")},
> +    {"gamepad_back",grub_cmd_gamepad_options,N_("<key>"),N_("Map
> gamepad Back button to a key")},
> +    {"gamepad_start",grub_cmd_gamepad_options,N_("<key>"),N_("Map
> gamepad Start button to a key")}
> +};
> +
> +static grub_command_t cmds[ARRAY_SIZE(cmds_proto)];
> +
> +GRUB_MOD_INIT(usb_gamepad)
> +{
> +    grub_dprintf("usb_gamepad", "Usb_Gamepad module loaded\n");
> +
> +    for (grub_size_t i = 0; i < ARRAY_SIZE(cmds); ++i) {
> +        cmds[i] = grub_register_command(
> +            cmds_proto[i].name,
> +            cmds_proto[i].func,
> +            cmds_proto[i].summary,
> +            cmds_proto[i].description);
> +    }
> +
> +    grub_usb_register_attach_hook_class(&attach_hook);
> +}
> +
> +GRUB_MOD_FINI(usb_gamepad)
> +{
> +    for (grub_size_t i = 0; i < ARRAY_SIZE(cmds); ++i) {
> +        grub_unregister_command(cmds[i]);
> +    }
> +
> +    for (grub_size_t i = 0; i < ARRAY_SIZE(gamepads); ++i) {
> +        if (!gamepads[i].data) {
> +            continue;
> +        }
> +
> +        struct grub_usb_gamepad_data *data = gamepads[i].data;
> +
> +        if (data->transfer) {
> +            grub_usb_cancel_transfer(data->transfer);
> +        }
> +
> +        grub_term_unregister_input(&gamepads[i]);
> +        grub_free((char *) gamepads[i].name);
> +        gamepads[i].name = NULL;
> +        grub_free(gamepads[i].data);
> +        gamepads[i].data = NULL;
> +    }
> +
> +    grub_usb_unregister_attach_hook_class (&attach_hook);
> +
> +    grub_dprintf("usb_gamepad", "usb_gamepad fini-ed\n");
> +}
> --
> 2.19.2
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000004d7dfd0593c2f494
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Patch looks good in concept but I have few questions:<div=
 dir=3D"auto">1. How is it different from normal HID</div><div dir=3D"auto"=
>2. Why do you do custom mapping I&#39;m the driver, why not just pass the =
events pretty much as is</div><div dir=3D"auto">3. Why is it predicated on =
a particular device model rather than on device class?</div></div><br><div =
class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, 29 Sep =
2019, 15:59 Alexey Kutepov, &lt;<a href=3D"mailto:tsodingbiz@gmail.com">tso=
dingbiz@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">He=
llo!<br>
<br>
I have a little bit of a strange patch to propose. Some time ago I saw<br>
an interesting thread on Steam asking if it&#39;s possible to control GRUB<=
br>
with a Gamepad <a href=3D"https://steamcommunity.com/groups/steamuniverse/d=
iscussions/0/558751660797029626/" rel=3D"noreferrer noreferrer" target=3D"_=
blank">https://steamcommunity.com/groups/steamuniverse/discussions/0/558751=
660797029626/</a><br>
and I thought &quot;this is a pretty interesting use case for some kind of<=
br>
custom multimedia stations where you control everything (down to the<br>
bootloader) with a gamepad!&quot; So I implemented usb_gamepad module<br>
hoping that it could be useful to somebody.<br>
<br>
The idea behind the module is very simple:<br>
<br>
- Attach to an HID USB device that is gamepad<br>
- Create a GRUB terminal input<br>
- Map actions from the gamepad to GRUB terminal input keys<br>
<br>
The module registers a bunch of commands to configure the mapping. A<br>
basic usb_gamepad configuration in grub.cfg looks like this:<br>
<br>
```<br>
insmod usb_gamepad<br>
terminal_input --append usb_gamepad0<br>
gamepad_dpad U name up<br>
gamepad_dpad D name down<br>
gamepad_btn=C2=A0 1 code 13<br>
```<br>
<br>
It maps D-pad up/down directions to up/down keys correspondingly and<br>
the first button to Enter key, so you can select an OS to boot in a<br>
pretty conventional way.<br>
<br>
Unfortunately, it only works with Logitech Rumble Gamepad F510<br>
[046d:c218] in DirectInput mode, because this is the only Gamepad I<br>
have and I don&#39;t understand how XInput works. But I made a genuine<br>
effort to structure the module so it&#39;s relatively easy to extend. So<br=
>
if anybody later needs support for a different gamepad they can try to<br>
extend/modify usb_gamepad module instead of implementing everything<br>
from scratch.<br>
<br>
If this is too &quot;out of scope&quot; for the GRUB project, I&#39;m ok wi=
th this<br>
patch being rejected. If this is something useful I&#39;m ready for your<br=
>
feedback and critisim to get this patch to acceptable state.<br>
<br>
Regards,<br>
Alexey<br>
---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 |=C2=A0 =C2=A06 +<br>
=C2=A0grub-core/term/usb_gamepad.c | 683 ++++++++++++++++++++++++++++++++++=
+<br>
=C2=A02 files changed, 689 insertions(+)<br>
=C2=A0create mode 100644 grub-core/term/usb_gamepad.c<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 474a63e68..8046918e9 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -599,6 +599,12 @@ module =3D {<br>
=C2=A0 =C2=A0enable =3D usb;<br>
=C2=A0};<br>
<br>
+module =3D {<br>
+=C2=A0 name =3D usb_gamepad;<br>
+=C2=A0 common =3D term/usb_gamepad.c;<br>
+=C2=A0 enable =3D usb;<br>
+};<br>
+<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D usbserial_common;<br>
=C2=A0 =C2=A0common =3D bus/usb/serial/common.c;<br>
diff --git a/grub-core/term/usb_gamepad.c b/grub-core/term/usb_gamepad.c<br=
>
new file mode 100644<br>
index 000000000..c7bb25969<br>
--- /dev/null<br>
+++ b/grub-core/term/usb_gamepad.c<br>
@@ -0,0 +1,683 @@<br>
+#include &lt;grub/dl.h&gt;<br>
+#include &lt;grub/term.h&gt;<br>
+#include &lt;grub/usb.h&gt;<br>
+#include &lt;grub/command.h&gt;<br>
+<br>
+GRUB_MOD_LICENSE (&quot;GPLv3&quot;);<br>
+<br>
+typedef enum {<br>
+=C2=A0 =C2=A0 DIR_UP =3D 0x0,<br>
+=C2=A0 =C2=A0 DIR_UPRIGHT,<br>
+=C2=A0 =C2=A0 DIR_RIGHT,<br>
+=C2=A0 =C2=A0 DIR_DOWNRIGHT,<br>
+=C2=A0 =C2=A0 DIR_DOWN,<br>
+=C2=A0 =C2=A0 DIR_DOWNLEFT,<br>
+=C2=A0 =C2=A0 DIR_LEFT,<br>
+=C2=A0 =C2=A0 DIR_UPLEFT,<br>
+=C2=A0 =C2=A0 DIR_CENTERED,<br>
+<br>
+=C2=A0 =C2=A0 DIR_COUNT<br>
+} dir_t;<br>
+<br>
+typedef enum {<br>
+=C2=A0 =C2=A0 SIDE_LEFT =3D 0x0,<br>
+=C2=A0 =C2=A0 SIDE_RIGHT,<br>
+<br>
+=C2=A0 =C2=A0 SIDE_COUNT<br>
+} side_t;<br>
+<br>
+#define BUTTONS_COUNT 4<br>
+#define GAMEPADS_CAPACITY 16<br>
+#define KEY_QUEUE_CAPACITY 32<br>
+#define USB_REPORT_SIZE 8<br>
+<br>
+#define LOGITECH_VENDORID 0x046d<br>
+#define RUMBLEPAD_PRODUCTID 0xc218<br>
+<br>
+static int dpad_mapping[DIR_COUNT] =3D { GRUB_TERM_NO_KEY };<br>
+static int button_mapping[BUTTONS_COUNT] =3D { GRUB_TERM_NO_KEY };<br>
+static int bumper_mapping[SIDE_COUNT] =3D { GRUB_TERM_NO_KEY };<br>
+static int trigger_mapping[SIDE_COUNT] =3D { GRUB_TERM_NO_KEY };<br>
+static int stick_mapping[SIDE_COUNT][DIR_COUNT] =3D { GRUB_TERM_NO_KEY };<=
br>
+static int stick_press_mapping[SIDE_COUNT] =3D { GRUB_TERM_NO_KEY };<br>
+static int options_mapping[SIDE_COUNT] =3D { GRUB_TERM_NO_KEY };<br>
+<br>
+struct logitech_rumble_f510_report<br>
+{<br>
+=C2=A0 =C2=A0 grub_uint8_t stick_axes[SIDE_COUNT * 2];<br>
+=C2=A0 =C2=A0 grub_uint8_t dpad: 4;<br>
+=C2=A0 =C2=A0 grub_uint8_t buttons: 4;<br>
+=C2=A0 =C2=A0 grub_uint8_t bumpers: 2;<br>
+=C2=A0 =C2=A0 grub_uint8_t triggers: 2;<br>
+=C2=A0 =C2=A0 grub_uint8_t options: 2;<br>
+=C2=A0 =C2=A0 grub_uint8_t sticks: 2;<br>
+=C2=A0 =C2=A0 grub_uint8_t mode;<br>
+=C2=A0 =C2=A0 grub_uint8_t padding;<br>
+};<br>
+<br>
+struct grub_usb_gamepad_data<br>
+{<br>
+=C2=A0 =C2=A0 grub_usb_device_t usbdev;<br>
+=C2=A0 =C2=A0 int configno;<br>
+=C2=A0 =C2=A0 int interfno;<br>
+=C2=A0 =C2=A0 struct grub_usb_desc_endp *endp;<br>
+=C2=A0 =C2=A0 grub_usb_transfer_t transfer;<br>
+=C2=A0 =C2=A0 grub_uint8_t prev_report[USB_REPORT_SIZE];<br>
+=C2=A0 =C2=A0 grub_uint8_t report[USB_REPORT_SIZE];<br>
+=C2=A0 =C2=A0 int key_queue[KEY_QUEUE_CAPACITY];<br>
+=C2=A0 =C2=A0 int key_queue_begin;<br>
+=C2=A0 =C2=A0 int key_queue_size;<br>
+};<br>
+<br>
+static grub_uint8_t initial_logitech_rumble_f510_report[USB_REPORT_SIZE] =
=3D {<br>
+=C2=A0 =C2=A0 0x00, 0x00, 0x00, 0x00, 0x08, 0x00, 0x04, 0xff<br>
+};<br>
+<br>
+static struct grub_term_input gamepads[GAMEPADS_CAPACITY];<br>
+<br>
+static inline<br>
+void key_queue_push(struct grub_usb_gamepad_data *data, int key)<br>
+{<br>
+=C2=A0 =C2=A0 data-&gt;key_queue[(data-&gt;key_queue_begin + data-&gt;key_=
queue_size) %<br>
KEY_QUEUE_CAPACITY] =3D key;<br>
+<br>
+=C2=A0 =C2=A0 if (data-&gt;key_queue_size &lt; KEY_QUEUE_CAPACITY) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 data-&gt;key_queue_size++;<br>
+=C2=A0 =C2=A0 } else {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 data-&gt;key_queue_begin =3D (data-&gt;key_que=
ue_begin + 1) %<br>
KEY_QUEUE_CAPACITY;<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
+static inline<br>
+int key_queue_pop(struct grub_usb_gamepad_data *data)<br>
+{<br>
+=C2=A0 =C2=A0 if (data-&gt;key_queue_size &lt;=3D 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_TERM_NO_KEY;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 int key =3D data-&gt;key_queue[data-&gt;key_queue_begin];<br=
>
+=C2=A0 =C2=A0 data-&gt;key_queue_begin =3D (data-&gt;key_queue_begin + 1) =
% KEY_QUEUE_CAPACITY;<br>
+=C2=A0 =C2=A0 data-&gt;key_queue_size--;<br>
+<br>
+=C2=A0 =C2=A0 return key;<br>
+}<br>
+<br>
+static dir_t<br>
+dir_by_coords(grub_uint8_t x0, grub_uint8_t y0)<br>
+{<br>
+=C2=A0 =C2=A0 grub_int32_t x =3D x0;<br>
+=C2=A0 =C2=A0 grub_int32_t y =3D y0;<br>
+=C2=A0 =C2=A0 x -=3D 127;<br>
+=C2=A0 =C2=A0 y -=3D 127;<br>
+<br>
+=C2=A0 =C2=A0 const grub_int32_t t =3D 3276;<br>
+<br>
+=C2=A0 =C2=A0 if (x * x + y * y &gt; t) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 const grub_int32_t d =3D 40;<br>
+#define POS(a) ((a) &gt; (d))<br>
+#define ZERO(a) ((grub_int32_t)grub_abs(a) &lt;=3D (d))<br>
+#define NEG(a) ((a) &lt; -(d))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (POS(x) &amp;&amp; ZERO(y)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return DIR_RIGHT;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else if (POS(x) &amp;&amp; NEG(y)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return DIR_UPRIGHT;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else if (ZERO(x) &amp;&amp; NEG(y)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return DIR_UP;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else if (NEG(x) &amp;&amp; NEG(y)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return DIR_UPLEFT;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else if (NEG(x) &amp;&amp; ZERO(y)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return DIR_LEFT;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else if (NEG(x) &amp;&amp; POS(y)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return DIR_DOWNLEFT;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else if (ZERO(x) &amp;&amp; POS(y)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return DIR_DOWN;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else if (POS(x) &amp;&amp; POS(y)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return DIR_DOWNRIGHT;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+#undef POS<br>
+#undef ZERO<br>
+#undef NEG<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 return DIR_CENTERED;<br>
+}<br>
+<br>
+static void logitech_rumble_f510_generate_keys(struct<br>
grub_usb_gamepad_data *data)<br>
+{<br>
+#define IS_PRESSED(buttons, i) ((buttons) &amp; (1 &lt;&lt; (i)))<br>
+=C2=A0 =C2=A0 struct logitech_rumble_f510_report *prev_report =3D (struct<=
br>
logitech_rumble_f510_report *)data-&gt;prev_report;<br>
+=C2=A0 =C2=A0 struct logitech_rumble_f510_report *report =3D (struct<br>
logitech_rumble_f510_report *)data-&gt;report;<br>
+<br>
+=C2=A0 =C2=A0 if (prev_report-&gt;dpad !=3D report-&gt;dpad) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 key_queue_push(data, dpad_mapping[report-&gt;d=
pad]);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 for (int i =3D 0; i &lt; BUTTONS_COUNT; ++i) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!IS_PRESSED(prev_report-&gt;buttons, i)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; IS_PRESSED(report-&gt=
;buttons, i)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 key_queue_push(data, button_mapp=
ing[i]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 for (int side =3D 0; side &lt; SIDE_COUNT; ++side) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!IS_PRESSED(prev_report-&gt;bumpers, side)=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; IS_PRESSED(report-&gt=
;bumpers, side)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 key_queue_push(data, bumper_mapp=
ing[side]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!IS_PRESSED(prev_report-&gt;triggers, side=
)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; IS_PRESSED(report-&gt=
;triggers, side)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 key_queue_push(data, trigger_map=
ping[side]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 dir_t prev_dir =3D dir_by_coords(<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 prev_report-&gt;stick_axes[side =
* 2],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 prev_report-&gt;stick_axes[side =
* 2 + 1]);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 dir_t dir =3D dir_by_coords(<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 report-&gt;stick_axes[side * 2],=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 report-&gt;stick_axes[side * 2 +=
 1]);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (prev_dir !=3D dir) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 key_queue_push(data, stick_mappi=
ng[side][dir]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!IS_PRESSED(prev_report-&gt;sticks, side)<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; IS_PRESSED(report-&gt=
;sticks, side)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 key_queue_push(data, stick_press=
_mapping[side]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!IS_PRESSED(prev_report-&gt;options, side)=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; IS_PRESSED(report-&gt=
;options, side)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 key_queue_push(data, options_map=
ping[side]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+#undef IS_PRESSED<br>
+}<br>
+<br>
+static int<br>
+usb_gamepad_getkey (struct grub_term_input *term)<br>
+{<br>
+=C2=A0 =C2=A0 struct grub_usb_gamepad_data *termdata =3D term-&gt;data;<br=
>
+=C2=A0 =C2=A0 grub_size_t actual;<br>
+<br>
+=C2=A0 =C2=A0 grub_usb_err_t err =3D grub_usb_check_transfer (termdata-&gt=
;transfer, &amp;actual);<br>
+<br>
+=C2=A0 =C2=A0 if (err !=3D GRUB_USB_ERR_WAIT) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 logitech_rumble_f510_generate_keys(termdata);<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_memcpy(termdata-&gt;prev_report, termdata=
-&gt;report, USB_REPORT_SIZE);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 termdata-&gt;transfer =3D grub_usb_bulk_read_b=
ackground (<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 termdata-&gt;usbdev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 termdata-&gt;endp,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof (termdata-&gt;report),<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (char *) &amp;termdata-&gt;repor=
t);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!termdata-&gt;transfer)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_print_error ();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 return key_queue_pop(termdata);<br>
+}<br>
+<br>
+static int<br>
+usb_gamepad_getkeystatus (struct grub_term_input *term __attribute__<br>
((unused)))<br>
+{<br>
+=C2=A0 =C2=A0 return 0;<br>
+}<br>
+<br>
+static void<br>
+grub_usb_gamepad_detach (grub_usb_device_t usbdev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0int config __attribute__ ((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0int interface __attribute__ ((unused)))<br>
+{<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;usb_gamepad&quot;, &quot;Detaching usb_ga=
mepad...\n&quot;);<br>
+<br>
+=C2=A0 =C2=A0 for (grub_size_t i =3D 0; i &lt; ARRAY_SIZE(gamepads); ++i) =
{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!gamepads[i].data) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_usb_gamepad_data *data =3D gamepad=
s[i].data;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (data-&gt;usbdev !=3D usbdev) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (data-&gt;transfer) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_usb_cancel_transfer(data-&g=
t;transfer);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_term_unregister_input(&amp;gamepads[i]);<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free((char *) gamepads[i].name);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 gamepads[i].name =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(gamepads[i].data);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 gamepads[i].data =3D NULL;<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
+<br>
+static int<br>
+grub_usb_gamepad_attach(grub_usb_device_t usbdev, int configno, int interf=
no)<br>
+{<br>
+=C2=A0 =C2=A0 if ((usbdev-&gt;descdev.vendorid !=3D LOGITECH_VENDORID)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 || (usbdev-&gt;descdev.prodid !=3D RUMBLEPAD_P=
RODUCTID)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;usb_gamepad&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;Ignoring vendor %x, product %x. &quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;Only vendor %x and product %x are supported\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0usbdev-&gt;descdev.vendorid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0usbdev-&gt;descdev.prodid,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0LOGITECH_VENDORID,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0RUMBLEPAD_PRODUCTID);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;usb_gamepad&quot;, &quot;usb_gamepad conf=
igno: %d, interfno:<br>
%d\n&quot;, configno, interfno);<br>
+<br>
+=C2=A0 =C2=A0 unsigned curnum =3D 0;<br>
+=C2=A0 =C2=A0 for (curnum =3D 0; curnum &lt; ARRAY_SIZE(gamepads); ++curnu=
m)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (gamepads[curnum].data =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+<br>
+=C2=A0 =C2=A0 if (curnum &gt;=3D ARRAY_SIZE(gamepads)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;usb_gamepad&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&quot;Reached limit of attached gamepads. The limit is %d.\n&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0GAMEPADS_CAPACITY);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;usb_gamepad&quot;, &quot;Endpoints: %d\n&=
quot;,<br>
+<br>
usbdev-&gt;config[configno].interf[interfno].descif-&gt;endpointcnt);<br>
+<br>
+=C2=A0 =C2=A0 struct grub_usb_desc_endp *endp =3D NULL;<br>
+=C2=A0 =C2=A0 int j =3D 0;<br>
+=C2=A0 =C2=A0 for (j =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0j &lt; usbdev-&gt;config[configno].inter=
f[interfno].descif-&gt;endpointcnt;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0j++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 endp =3D &amp;usbdev-&gt;config[configno].inte=
rf[interfno].descendp[j];<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if ((endp-&gt;endp_addr &amp; 128) &amp;&amp; =
grub_usb_get_ep_type(endp)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D=3D GRUB_USB_EP_INTERRUPT)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 if (j =3D=3D usbdev-&gt;config[configno].interf[interfno].de=
scif-&gt;endpointcnt) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf(&quot;usb_gamepad&quot;, &quot;No=
 fitting endpoints found.\n&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 grub_dprintf (&quot;usb_gamepad&quot;, &quot;HID usb_gamepad=
 found! Endpoint: %d\n&quot;, j);<br>
+<br>
+=C2=A0 =C2=A0 struct grub_usb_gamepad_data *data =3D grub_malloc(sizeof(st=
ruct<br>
grub_usb_gamepad_data));<br>
+=C2=A0 =C2=A0 if (!data) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_print_error();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 gamepads[curnum].name =3D grub_xasprintf(&quot;usb_gamepad%d=
&quot;, curnum);<br>
+=C2=A0 =C2=A0 gamepads[curnum].getkey =3D usb_gamepad_getkey;<br>
+=C2=A0 =C2=A0 gamepads[curnum].getkeystatus =3D usb_gamepad_getkeystatus;<=
br>
+=C2=A0 =C2=A0 gamepads[curnum].data =3D data;<br>
+=C2=A0 =C2=A0 gamepads[curnum].next =3D 0;<br>
+<br>
+=C2=A0 =C2=A0 usbdev-&gt;config[configno].interf[interfno].detach_hook =3D=
<br>
grub_usb_gamepad_detach;<br>
+=C2=A0 =C2=A0 data-&gt;usbdev =3D usbdev;<br>
+=C2=A0 =C2=A0 data-&gt;configno =3D configno;<br>
+=C2=A0 =C2=A0 data-&gt;interfno =3D interfno;<br>
+=C2=A0 =C2=A0 data-&gt;endp =3D endp;<br>
+=C2=A0 =C2=A0 data-&gt;key_queue_begin =3D 0;<br>
+=C2=A0 =C2=A0 data-&gt;key_queue_size =3D 0;<br>
+=C2=A0 =C2=A0 grub_memcpy(data-&gt;prev_report,<br>
initial_logitech_rumble_f510_report, USB_REPORT_SIZE);<br>
+=C2=A0 =C2=A0 data-&gt;transfer =3D grub_usb_bulk_read_background (<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 usbdev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 data-&gt;endp,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof (data-&gt;report),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 (char *) &amp;data-&gt;report);<br>
+<br>
+=C2=A0 =C2=A0 if (!data-&gt;transfer) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_print_error ();<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 grub_term_register_input_active(&quot;usb_gamepad&quot;, &am=
p;gamepads[curnum]);<br>
+<br>
+=C2=A0 =C2=A0 return 0;<br>
+}<br>
+<br>
+struct dir_name_t<br>
+{<br>
+=C2=A0 =C2=A0 const char *name;<br>
+=C2=A0 =C2=A0 dir_t value;<br>
+};<br>
+<br>
+static struct dir_name_t dir_names[] =3D {<br>
+=C2=A0 =C2=A0 {&quot;U&quot;,=C2=A0 DIR_UP},<br>
+=C2=A0 =C2=A0 {&quot;UR&quot;, DIR_UPRIGHT},<br>
+=C2=A0 =C2=A0 {&quot;RU&quot;, DIR_UPRIGHT},<br>
+=C2=A0 =C2=A0 {&quot;R&quot;,=C2=A0 DIR_RIGHT},<br>
+=C2=A0 =C2=A0 {&quot;DR&quot;, DIR_DOWNRIGHT},<br>
+=C2=A0 =C2=A0 {&quot;RD&quot;, DIR_DOWNRIGHT},<br>
+=C2=A0 =C2=A0 {&quot;D&quot;,=C2=A0 DIR_DOWN},<br>
+=C2=A0 =C2=A0 {&quot;DL&quot;, DIR_DOWNLEFT},<br>
+=C2=A0 =C2=A0 {&quot;LD&quot;, DIR_DOWNLEFT},<br>
+=C2=A0 =C2=A0 {&quot;L&quot;,=C2=A0 DIR_LEFT},<br>
+=C2=A0 =C2=A0 {&quot;UL&quot;, DIR_UPLEFT},<br>
+=C2=A0 =C2=A0 {&quot;LU&quot;, DIR_UPLEFT},<br>
+=C2=A0 =C2=A0 {&quot;C&quot; , DIR_CENTERED}<br>
+};<br>
+<br>
+static grub_err_t<br>
+parse_dir_by_name(const char *name,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dir_t *dir)=
<br>
+{<br>
+=C2=A0 =C2=A0 for (grub_size_t i =3D 0; i &lt; ARRAY_SIZE(dir_names); ++i)=
 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_strcmp(name, dir_names[i].name) =3D=
=3D 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *dir =3D dir_names[i].value;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 return grub_error(<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_ERR_BAD_ARGUMENT,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;%s is not a valid direction name&quot=
;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 name);<br>
+}<br>
+<br>
+typedef struct {<br>
+=C2=A0 =C2=A0 const char *name;<br>
+=C2=A0 =C2=A0 int keycode;<br>
+} key_mapping_t;<br>
+<br>
+static key_mapping_t key_mapping[] =3D {<br>
+=C2=A0 =C2=A0 {&quot;up&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_UP}=
,<br>
+=C2=A0 =C2=A0 {&quot;down&quot;,=C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_DOWN},<b=
r>
+=C2=A0 =C2=A0 {&quot;left&quot;,=C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_LEFT},<b=
r>
+=C2=A0 =C2=A0 {&quot;right&quot;,=C2=A0 =C2=A0 GRUB_TERM_KEY_RIGHT},<br>
+=C2=A0 =C2=A0 {&quot;home&quot;,=C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_HOME},<b=
r>
+=C2=A0 =C2=A0 {&quot;end&quot;,=C2=A0 =C2=A0 =C2=A0 GRUB_TERM_KEY_END},<br=
>
+=C2=A0 =C2=A0 {&quot;dc&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_DC}=
,<br>
+=C2=A0 =C2=A0 {&quot;ppage&quot;,=C2=A0 =C2=A0 GRUB_TERM_KEY_PPAGE},<br>
+=C2=A0 =C2=A0 {&quot;npage&quot;,=C2=A0 =C2=A0 GRUB_TERM_KEY_NPAGE},<br>
+=C2=A0 =C2=A0 {&quot;f1&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_F1}=
,<br>
+=C2=A0 =C2=A0 {&quot;f2&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_F2}=
,<br>
+=C2=A0 =C2=A0 {&quot;f3&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_F3}=
,<br>
+=C2=A0 =C2=A0 {&quot;f4&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_F4}=
,<br>
+=C2=A0 =C2=A0 {&quot;f5&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_F5}=
,<br>
+=C2=A0 =C2=A0 {&quot;f6&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_F6}=
,<br>
+=C2=A0 =C2=A0 {&quot;f7&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_F7}=
,<br>
+=C2=A0 =C2=A0 {&quot;f8&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_F8}=
,<br>
+=C2=A0 =C2=A0 {&quot;f9&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0GRUB_TERM_KEY_F9}=
,<br>
+=C2=A0 =C2=A0 {&quot;f10&quot;,=C2=A0 =C2=A0 =C2=A0 GRUB_TERM_KEY_F10},<br=
>
+=C2=A0 =C2=A0 {&quot;f11&quot;,=C2=A0 =C2=A0 =C2=A0 GRUB_TERM_KEY_F11},<br=
>
+=C2=A0 =C2=A0 {&quot;f12&quot;,=C2=A0 =C2=A0 =C2=A0 GRUB_TERM_KEY_F12},<br=
>
+=C2=A0 =C2=A0 {&quot;insert&quot;,=C2=A0 =C2=A0GRUB_TERM_KEY_INSERT},<br>
+=C2=A0 =C2=A0 {&quot;center&quot;,=C2=A0 =C2=A0GRUB_TERM_KEY_CENTER},<br>
+=C2=A0 =C2=A0 {&quot;esc&quot;,=C2=A0 =C2=A0 =C2=A0 GRUB_TERM_ESC},<br>
+=C2=A0 =C2=A0 {&quot;tab&quot;,=C2=A0 =C2=A0 =C2=A0 GRUB_TERM_TAB},<br>
+=C2=A0 =C2=A0 {&quot;bspace&quot;,=C2=A0 =C2=A0GRUB_TERM_BACKSPACE},<br>
+=C2=A0 =C2=A0 {&quot;space&quot;,=C2=A0 =C2=A0 32},<br>
+};<br>
+<br>
+static<br>
+grub_err_t parse_keycode_name(const char *type,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const char *input,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int *keycode)<br>
+{<br>
+=C2=A0 =C2=A0 if (grub_strcmp(type, &quot;code&quot;) =3D=3D 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 *keycode =3D grub_strtol(input, 0, 10);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_errno) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error(grub_errno, N_=
(&quot;`%s` is not a number&quot;), input);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 } else if (grub_strcmp(type, &quot;char&quot;) =3D=3D 0) {<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_strlen(input) &lt;=3D 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error(<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_ERR_BAD_ARGUM=
ENT,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Cannot ac=
cept an empty string as character for mapping&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 *keycode =3D input[0];<br>
+=C2=A0 =C2=A0 } else if (grub_strcmp(type, &quot;name&quot;) =3D=3D 0) {<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 const int n =3D sizeof(key_mapping) / sizeof(k=
ey_mapping[0]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 for (int i =3D 0; i &lt; n; ++i) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_strcmp(input, key_mappi=
ng[i].name) =3D=3D 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *keycode =3D key_m=
apping[i].keycode;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NO=
NE;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error(<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_ERR_BAD_ARGUMENT,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;`%s` is not a correct k=
ey name&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 input);<br>
+=C2=A0 =C2=A0 } else {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error(<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_ERR_BAD_ARGUMENT,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;`%s` is not a correct k=
eycode mapping type&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 type);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+#define ASSERT_ARGC(argc, N)=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
+=C2=A0 =C2=A0 do {=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (argc &lt; N) {=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0\<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error(=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_ERR_BAD_ARGUM=
ENT,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Expected =
at least %d arguments&quot;),=C2=A0 =C2=A0\<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N);=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>
+=C2=A0 =C2=A0 } while(0)<br>
+<br>
+static grub_err_t<br>
+grub_cmd_gamepad_btn(grub_command_t cmd __attribute__((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0int argc, char **args)<br>
+{<br>
+=C2=A0 =C2=A0 ASSERT_ARGC(argc, 3);<br>
+<br>
+=C2=A0 =C2=A0 long button_number =3D grub_strtol(args[0], 0, 10);<br>
+=C2=A0 =C2=A0 if (grub_errno) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error(<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_errno,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Expected button number.=
 `%s` is not a number.&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 args[0]);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 if (!(0 &lt;=3D button_number &amp;&amp; button_number &lt; =
4)) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error(<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_ERR_BAD_ARGUMENT,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Button number should be=
 within the range of 0-3.&quot;));<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 int keycode =3D 0;<br>
+=C2=A0 =C2=A0 grub_err_t err =3D parse_keycode_name(args[1], args[2], &amp=
;keycode);<br>
+=C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 button_mapping[button_number] =3D keycode;<br>
+<br>
+=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_cmd_gamepad_dpad(grub_command_t cmd __attribute__((unused)),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 int argc, char **args)<br>
+{<br>
+=C2=A0 =C2=A0 ASSERT_ARGC(argc, 3);<br>
+<br>
+=C2=A0 =C2=A0 dir_t dpad_dir =3D 0;<br>
+=C2=A0 =C2=A0 grub_err_t err =3D parse_dir_by_name(args[0], &amp;dpad_dir)=
;<br>
+=C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 int keycode =3D 0;<br>
+=C2=A0 =C2=A0 err =3D parse_keycode_name(args[1], args[2], &amp;keycode);<=
br>
+=C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 dpad_mapping[dpad_dir] =3D keycode;<br>
+<br>
+=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_cmd_gamepad_sided(grub_command_t cmd, int argc, char **args)<br>
+{<br>
+=C2=A0 =C2=A0 side_t side =3D<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 cmd-&gt;name[8] =3D=3D &#39;l&#39;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ? SIDE_LEFT<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 : SIDE_RIGHT;<br>
+<br>
+=C2=A0 =C2=A0 dir_t dir =3D DIR_CENTERED;<br>
+=C2=A0 =C2=A0 int keycode =3D 0;<br>
+=C2=A0 =C2=A0 grub_err_t err =3D GRUB_ERR_NONE;<br>
+<br>
+=C2=A0 =C2=A0 switch (cmd-&gt;name[9]) {<br>
+=C2=A0 =C2=A0 case &#39;b&#39;: {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ASSERT_ARGC(argc, 2);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D parse_keycode_name(args[0], args[1], &=
amp;keycode);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 bumper_mapping[side] =3D keycode;<br>
+=C2=A0 =C2=A0 } break;<br>
+<br>
+=C2=A0 =C2=A0 case &#39;t&#39;: {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ASSERT_ARGC(argc, 2);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D parse_keycode_name(args[0], args[1], &=
amp;keycode);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 trigger_mapping[side] =3D keycode;<br>
+=C2=A0 =C2=A0 } break;<br>
+<br>
+=C2=A0 =C2=A0 case &#39;s&#39;: {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 ASSERT_ARGC(argc, 3);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_strcmp(args[0], &quot;P&quot;) =3D=3D=
 0) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D parse_keycode_name(args[=
1], args[2], &amp;keycode);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 stick_press_mapping[side] =3D ke=
ycode;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D parse_dir_by_name(args[0=
], &amp;dir);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D parse_keycode_name(args[=
1], args[2], &amp;keycode);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 stick_mapping[side][dir] =3D key=
code;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 } break;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static grub_err_t<br>
+grub_cmd_gamepad_options(grub_command_t cmd, int argc, char **args)<br>
+{<br>
+=C2=A0 =C2=A0 ASSERT_ARGC(argc, 2);<br>
+<br>
+=C2=A0 =C2=A0 int keycode =3D 0;<br>
+=C2=A0 =C2=A0 grub_err_t err =3D parse_keycode_name(args[0], args[1], &amp=
;keycode);<br>
+=C2=A0 =C2=A0 if (err) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return err;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 if (cmd-&gt;name[8] =3D=3D &#39;b&#39;) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 options_mapping[SIDE_LEFT] =3D keycode;<br>
+=C2=A0 =C2=A0 } else if (cmd-&gt;name[8] =3D=3D &#39;s&#39;) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 options_mapping[SIDE_RIGHT] =3D keycode;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+}<br>
+<br>
+static struct grub_usb_attach_desc attach_hook =3D<br>
+{<br>
+=C2=A0 =C2=A0 .class =3D GRUB_USB_CLASS_HID,<br>
+=C2=A0 =C2=A0 .hook =3D grub_usb_gamepad_attach<br>
+};<br>
+<br>
+struct command_proto {<br>
+=C2=A0 =C2=A0 const char *name;<br>
+=C2=A0 =C2=A0 grub_command_func_t func;<br>
+=C2=A0 =C2=A0 const char *summary;<br>
+=C2=A0 =C2=A0 const char *description;<br>
+};<br>
+<br>
+static struct command_proto cmds_proto[] =3D {<br>
+=C2=A0 =C2=A0 {&quot;gamepad_dpad&quot;,grub_cmd_gamepad_dpad,N_(&quot;&lt=
;dpad-direction&gt;<br>
&lt;key&gt;&quot;),N_(&quot;Map gamepad dpad direction to a key&quot;)},<br=
>
+=C2=A0 =C2=A0 {&quot;gamepad_btn&quot;,grub_cmd_gamepad_btn,N_(&quot;&lt;b=
utton-number&gt;<br>
&lt;key&gt;&quot;),N_(&quot;Map gamepad button to a key&quot;)},<br>
+=C2=A0 =C2=A0 {&quot;gamepad_lb&quot;,grub_cmd_gamepad_sided,N_(&quot;&lt;=
key&gt;&quot;),N_(&quot;Map gamepad<br>
Left Bumper to a key&quot;)},<br>
+=C2=A0 =C2=A0 {&quot;gamepad_rb&quot;,grub_cmd_gamepad_sided,N_(&quot;&lt;=
key&gt;&quot;),N_(&quot;Map gamepad<br>
Right Bumper to a key&quot;)},<br>
+=C2=A0 =C2=A0 {&quot;gamepad_lt&quot;,grub_cmd_gamepad_sided,N_(&quot;&lt;=
key&gt;&quot;),N_(&quot;Map gamepad<br>
Left Trigger to a key&quot;)},<br>
+=C2=A0 =C2=A0 {&quot;gamepad_rt&quot;,grub_cmd_gamepad_sided,N_(&quot;&lt;=
key&gt;&quot;),N_(&quot;Map gamepad<br>
Right Trigger to a key&quot;)},<br>
+=C2=A0 =C2=A0 {&quot;gamepad_ls&quot;,grub_cmd_gamepad_sided,N_(&quot;&lt;=
direction|P&gt;<br>
&lt;key&gt;&quot;),N_(&quot;Map gamepad Left Stick Action to a key&quot;)},=
<br>
+=C2=A0 =C2=A0 {&quot;gamepad_rs&quot;,grub_cmd_gamepad_sided,N_(&quot;&lt;=
direction|P&gt;<br>
&lt;key&gt;&quot;),N_(&quot;Map gamepad Right Stick Action to a key&quot;)}=
,<br>
+=C2=A0 =C2=A0 {&quot;gamepad_back&quot;,grub_cmd_gamepad_options,N_(&quot;=
&lt;key&gt;&quot;),N_(&quot;Map<br>
gamepad Back button to a key&quot;)},<br>
+=C2=A0 =C2=A0 {&quot;gamepad_start&quot;,grub_cmd_gamepad_options,N_(&quot=
;&lt;key&gt;&quot;),N_(&quot;Map<br>
gamepad Start button to a key&quot;)}<br>
+};<br>
+<br>
+static grub_command_t cmds[ARRAY_SIZE(cmds_proto)];<br>
+<br>
+GRUB_MOD_INIT(usb_gamepad)<br>
+{<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;usb_gamepad&quot;, &quot;Usb_Gamepad modu=
le loaded\n&quot;);<br>
+<br>
+=C2=A0 =C2=A0 for (grub_size_t i =3D 0; i &lt; ARRAY_SIZE(cmds); ++i) {<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 cmds[i] =3D grub_register_command(<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cmds_proto[i].name,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cmds_proto[i].func,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cmds_proto[i].summary,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cmds_proto[i].description);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 grub_usb_register_attach_hook_class(&amp;attach_hook);<br>
+}<br>
+<br>
+GRUB_MOD_FINI(usb_gamepad)<br>
+{<br>
+=C2=A0 =C2=A0 for (grub_size_t i =3D 0; i &lt; ARRAY_SIZE(cmds); ++i) {<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_unregister_command(cmds[i]);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 for (grub_size_t i =3D 0; i &lt; ARRAY_SIZE(gamepads); ++i) =
{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!gamepads[i].data) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_usb_gamepad_data *data =3D gamepad=
s[i].data;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (data-&gt;transfer) {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_usb_cancel_transfer(data-&g=
t;transfer);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_term_unregister_input(&amp;gamepads[i]);<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free((char *) gamepads[i].name);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 gamepads[i].name =3D NULL;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_free(gamepads[i].data);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 gamepads[i].data =3D NULL;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 =C2=A0 grub_usb_unregister_attach_hook_class (&amp;attach_hook);<br=
>
+<br>
+=C2=A0 =C2=A0 grub_dprintf(&quot;usb_gamepad&quot;, &quot;usb_gamepad fini=
-ed\n&quot;);<br>
+}<br>
--<br>
2.19.2<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000004d7dfd0593c2f494--

