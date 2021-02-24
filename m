Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lEnww-0006Mt-1I
	for mharc-grub-devel@gnu.org; Wed, 24 Feb 2021 01:47:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45736)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1lEnwu-0006MU-1l
 for grub-devel@gnu.org; Wed, 24 Feb 2021 01:47:04 -0500
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a]:40557)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <patrick.rudolph@9elements.com>)
 id 1lEnwr-00027L-PR
 for grub-devel@gnu.org; Wed, 24 Feb 2021 01:47:03 -0500
Received: by mail-oi1-x22a.google.com with SMTP id 18so1405871oiz.7
 for <grub-devel@gnu.org>; Tue, 23 Feb 2021 22:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=9elements.com; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=dYuSkI8i0Mihozk4L6jrJkGzlmHgC0E+XA/yfmu5Y28=;
 b=ghFgltSMXhv+BpgB1wvw9EUmNr9z3o7oySbwuA8JUE8tCq66RbCYZEWYcuAmCcxMO4
 J4qVKAkGKDjY7y4zd1r2OvtVJC+xG0/DZxwFTY8iCz41UFtWUXEOt0Nj1A000urC+ksP
 uZxqECYGO0mlublOZMADcV8zWswmV1Wm5OQeDUAEZAzCKinOfRPXZPfCUWYYbOHG44qU
 dThvOriBs+iaM4TQ3vcZRk9krUY486ovWA5iskJTkAtQZ+85QzUT8o/J4sE8Z5DCu5V4
 QBqSylcVTNP9yql75jSVNxvSghQjXfg9Rl93x1uFK8HbhJVdEwQAFSVKpPK3mxcXKSCV
 vebg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=dYuSkI8i0Mihozk4L6jrJkGzlmHgC0E+XA/yfmu5Y28=;
 b=TxN4BeHxxjU4PcFxW/3jyySrH9lkjSjIQTRYg9Zvmq6ZdIGQsbKY5ZTSupxjKxMULi
 PN7VZIBEW2mdr3m7LARnK6cfiookSLg2npAAjEHAcHO2m6KJUJ8NxpJA7Y0Y1klmSbkZ
 fKlQR6aE6rxLWlTdZP3ing8TiiAArQ7SKtakyJnzC/6x2hFfavDGuSUs+9yfVlAdqTk/
 jVqbETxCr9epYiOAfzHXRfeMTtYFA5LC18TRdhOhj5TNc7h2eMSgeNvP4pm4N4to6CI9
 mzp58Wp1foBFHO4+plMTrWDCzVdAyMHdZBZ0abipG50iwnNSF96Wxb1tg6iuFSq6CKcQ
 OIDw==
X-Gm-Message-State: AOAM531sum0n+qm4lYZA6s3YuwCLwS6Ktk5WIX96b6osCpwj56LshWMc
 x5OIOLxm334gZth/xsUkHtBesIMvScLF2BqYEmEeCw==
X-Google-Smtp-Source: ABdhPJyjUhA6Ad/ua/QSDSSo62oL/FYOjv6lUxuVVhkeICLR1UIsE8dHFxjr56S7juNtxpMJBMSfrUkLKkZo5jfULAA=
X-Received: by 2002:a05:6808:140a:: with SMTP id
 w10mr1813059oiv.146.1614149219271; 
 Tue, 23 Feb 2021 22:46:59 -0800 (PST)
MIME-Version: 1.0
References: <20201207074127.59286-1-patrick.rudolph@9elements.com>
 <20210219121139.3b1064ca@crass-HP-ZBook-15-G2>
In-Reply-To: <20210219121139.3b1064ca@crass-HP-ZBook-15-G2>
From: Patrick Rudolph <patrick.rudolph@9elements.com>
Date: Wed, 24 Feb 2021 07:46:48 +0100
Message-ID: <CALNFmy0t4vH8vvhEg06GBb3qa0VfLQvidf7WEmvZ4U6ub0NSsQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/7] Add xHCI USB support
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::22a;
 envelope-from=patrick.rudolph@9elements.com; helo=mail-oi1-x22a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Wed, 24 Feb 2021 06:47:04 -0000

Hi Glenn,
yes it's the same patch series, but has been cleaned and improved a lot.
I've addressed most of the comments received earlier.

As stated in the commit message, USB 3.1 and USB 3.2 are not
tested, as I lack hardware to test this. I'm not going to look into this
any further into this as it works fine with USB 3.0 compliant xhci controllers.

I'l fix the remaining issues and publish a new patch series.

Kind regards,
Patrick Rudolph

On Fri, Feb 19, 2021 at 7:11 PM Glenn Washburn
<development@efficientek.com> wrote:
>
> Hi Patrick,
>
> Thanks for the contribution. I think this would be a great addition to
> GRUB. However, there are a few issues I see at the moment.
>
> On Mon,  7 Dec 2020 08:41:20 +0100
> Patrick Rudolph <patrick.rudolph@9elements.com> wrote:
>
> > Add basic support for xHCI USB controllers and non root xHCI hubs.
> > The motivation is to use this code on platforms that do not provide
> > user input by runtime services (like BIOS or UEFI platform) do.
> > This is the case when GRUB is used as coreboot payload for example.
> >
> > The code is based on seabios implementation, but has been heavily
> > modified to match grubs internals.
>
> Are these the same changes as in https://github.com/Nitrokey/grub.git
> referenced in a previous email? I'm asking because there were some
> comments that were unaddressed. So, if it is, could you please address
> Thomas's email (I haven't checked to see if they are still relevant if
> so)? (see: https://marc.info/?l=grub-devel&m=159769164332293)
>
> Searching in the mailing list, I found this attempt in early 2017.
> Having not looked at the code at all, could this help in addressing
> some of Thomas's concerns?
> https://github.com/bjornfor/grub/tree/add-coreboot-xhci-driver-2nd-attempt-v2
>
> I've run your code through the GitLab CI I've configured, and there was
> a build failure on x86_64-efi. Looks like some implicit type casting
> issues. I believe it failed for both gcc 8.1 and 10.1. Here is the
> error log when using gcc 10.1:
> https://gitlab.com/gwashburn/grub/-/jobs/1025317154#L594
>
> Also, I think that any xhci support should be accompanied by passing
> make check tests.  See uhci_test for an example of how this might be
> done. Since you've already tested on qemu, I think you're 90% of the
> way there in making some tests. Both of the ones listed before would be
> nice. If you'd like some guidance or help, let me know.
>
> Glenn
>
> > Changes done in version 2:
> >  * Code cleanup
> >  * Code style fixes
> >  * Don't leak memory buffers
> >  * Compile without warnings
> >  * Add more defines
> >  * Add more helper functions
> >  * Don't assume a 1:1 virtual to physical mapping
> >  * Flush cachelines after writing buffers
> >  * Don't use hardcoded page size
> >  * Proper scratchpad register setup
> >  * xHCI bios ownership handoff
> >
> > Changes done in version 3:
> >  * Several bug fixes for real hardware
> >  * Fixed a race condition detecting events, which doesn't appear on
> >    qemu based xHCI controllers
> >  * Don't accidently disable USB3.0 devices after first command
> >  * Support arbitrary protocol speed IDs
> >  * Coding style cleanup
> >  * Support for non root SuperSpeed hubs
> >
> > Changes Tested:
> >  * Qemu system x86_64
> >    * virtual USB HID keyboard (usb-kbd)
> >    * virtual USB HID mass storage (usb-storage)
> >  * Intel C246 integrated xHCI (Supermicro X11SSH-F)
> >    * iKVM HID keyboard
> >    * USB3 HID mass storage (controller root port)
> >    * External USB HID keyboard
> >
> > TODO:
> >  * Test on more hardware
> >  * Test on USB3 hubs
> >  * Support for USB 3.1 and USB 3.2 controllers
> >
> > Patrick Rudolph (7):
> >   grub-core/bus/usb: Parse SuperSpeed companion descriptors
> >   usb: Add enum for xHCI
> >   usbtrans: Set default maximum packet size
> >   grub-core/bus/usb: Add function pointer for attach/detach events
> >   grub-core/bus/usb/usbhub: Add new private fields for xHCI controller
> >   grub-core/bus/usb: Add xhci support
> >   grub-core/bus/usb/usbhub: Add xHCI non root hub support
> >
> >  Makefile.am                       |    2 +-
> >  grub-core/Makefile.core.def       |    7 +
> >  grub-core/bus/usb/ehci.c          |    2 +
> >  grub-core/bus/usb/ohci.c          |    2 +
> >  grub-core/bus/usb/serial/common.c |    2 +-
> >  grub-core/bus/usb/uhci.c          |    2 +
> >  grub-core/bus/usb/usb.c           |   44 +-
> >  grub-core/bus/usb/usbhub.c        |   95 +-
> >  grub-core/bus/usb/usbtrans.c      |    6 +-
> >  grub-core/bus/usb/xhci-pci.c      |  195 +++
> >  grub-core/bus/usb/xhci.c          | 2496
> > +++++++++++++++++++++++++++++ grub-core/commands/usbtest.c      |
> > 2 +- grub-core/disk/usbms.c            |    2 +-
> >  grub-core/term/usb_keyboard.c     |    2 +-
> >  include/grub/usb.h                |   18 +-
> >  include/grub/usbdesc.h            |   12 +-
> >  include/grub/usbtrans.h           |    4 +
> >  17 files changed, 2852 insertions(+), 41 deletions(-)
> >  create mode 100644 grub-core/bus/usb/xhci-pci.c
> >  create mode 100644 grub-core/bus/usb/xhci.c
> >

