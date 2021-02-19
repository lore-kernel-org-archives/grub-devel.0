Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lDAFr-0004dT-WC
	for mharc-grub-devel@gnu.org; Fri, 19 Feb 2021 13:11:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57056)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lDAFq-0004cj-Gq
 for grub-devel@gnu.org; Fri, 19 Feb 2021 13:11:50 -0500
Received: from mail-qt1-x82f.google.com ([2607:f8b0:4864:20::82f]:33571)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lDAFk-0006pU-Jp
 for grub-devel@gnu.org; Fri, 19 Feb 2021 13:11:50 -0500
Received: by mail-qt1-x82f.google.com with SMTP id z6so4026938qts.0
 for <grub-devel@gnu.org>; Fri, 19 Feb 2021 10:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=MFVg8Mex52zF7A2LKeiDirWM0nAyuun1pwNDwI55eHk=;
 b=Sf6R0XVqphkW4QYm8ihdfmpLRi8lO420aNL6l//ZuCJtpGq1Xpczm2p2ckgC2RmBzB
 dk9ICSMzX62yf++rxoJISzUm476gEtO8ZyF9xlVE1Y1Ik+z2irCHtQAe5LUj0Q+H4QfD
 Ic8gMy4fKRlhRcgDFRzTG01/WYylSs8ClGGt4mVTlO5hCNCaHqw6IsgGTDMEmTHayIs3
 BbOFfHWI5sIrTMihC+Ae80FYkqwG8nwC2GMa4AqaBvaaJi5qlSUnyeI6KPMEdgN9Qf/J
 WdvjWYsmjzzSq8uoLav0Ryjqwru4nX6q3aO3c8VHAG1ovpPjqVaxcNDL6VX8sjsk1RLO
 jkFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=MFVg8Mex52zF7A2LKeiDirWM0nAyuun1pwNDwI55eHk=;
 b=DsStIgXjEXTeXHyiwcFNWwwsy6u2MUSsgmT7slcE419sTgAF1Cx6klCrgWn+Xyr9Q8
 c/Fw+m4mEIr+BYKbHilIE+/OxLrrNdkg0SJXCQ5uthHxfyi9Kabtk6zEpLwARqNuZ/td
 ZFVMZ5fF9ZJWQe91vVmVk7c/8WuX2as5/YjUJ7lQQJAh+NpPwxemxH6jQM2yj/whDgpQ
 lacVmZJWkfXS9ZUeTWJ5anY1JJ+6GGuoPEjSI9mZvsGGwMnEpiuXT0IqO+AF+edoT1cy
 vT9QTaDqOnqzkcSJt20TPZyAp27Mrl4TppS61wsJcIGN6f0/qac/Rtu35EkKGMEmnX1F
 T/LQ==
X-Gm-Message-State: AOAM533hcKPXtawi5RUbjHFJ8UhFTaf5yRNPF06CYLrbg9vykj5riI4A
 J6n30sk1RTUipx5X42cfSW73yQ==
X-Google-Smtp-Source: ABdhPJy2pSFsOMHMrZUehBGSCrOeEWlemhJtQ3nHdBhpdxUVhSshCwVHIBkMLdSt0eR6iI/HOTvsoQ==
X-Received: by 2002:aed:2c25:: with SMTP id f34mr9986646qtd.364.1613758303122; 
 Fri, 19 Feb 2021 10:11:43 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aac5:3700:a7ee:4e41:6ce8:a325])
 by smtp.gmail.com with ESMTPSA id 126sm6924574qkn.70.2021.02.19.10.11.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Feb 2021 10:11:43 -0800 (PST)
Date: Fri, 19 Feb 2021 12:11:39 -0600
From: Glenn Washburn <development@efficientek.com>
To: Patrick Rudolph <patrick.rudolph@9elements.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 0/7] Add xHCI USB support
Message-ID: <20210219121139.3b1064ca@crass-HP-ZBook-15-G2>
In-Reply-To: <20201207074127.59286-1-patrick.rudolph@9elements.com>
References: <20201207074127.59286-1-patrick.rudolph@9elements.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::82f;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 19 Feb 2021 18:11:50 -0000

Hi Patrick,

Thanks for the contribution. I think this would be a great addition to
GRUB. However, there are a few issues I see at the moment.

On Mon,  7 Dec 2020 08:41:20 +0100
Patrick Rudolph <patrick.rudolph@9elements.com> wrote:

> Add basic support for xHCI USB controllers and non root xHCI hubs.
> The motivation is to use this code on platforms that do not provide
> user input by runtime services (like BIOS or UEFI platform) do.
> This is the case when GRUB is used as coreboot payload for example.
>=20
> The code is based on seabios implementation, but has been heavily
> modified to match grubs internals.

Are these the same changes as in https://github.com/Nitrokey/grub.git
referenced in a previous email? I'm asking because there were some
comments that were unaddressed. So, if it is, could you please address
Thomas's email (I haven't checked to see if they are still relevant if
so)? (see: https://marc.info/?l=3Dgrub-devel&m=3D159769164332293)

Searching in the mailing list, I found this attempt in early 2017.
Having not looked at the code at all, could this help in addressing
some of Thomas's concerns?
https://github.com/bjornfor/grub/tree/add-coreboot-xhci-driver-2nd-attempt-=
v2

I've run your code through the GitLab CI I've configured, and there was
a build failure on x86_64-efi. Looks like some implicit type casting
issues. I believe it failed for both gcc 8.1 and 10.1. Here is the
error log when using gcc 10.1:
https://gitlab.com/gwashburn/grub/-/jobs/1025317154#L594

Also, I think that any xhci support should be accompanied by passing
make check tests.=C2=A0 See uhci_test for an example of how this might be
done. Since you've already tested on qemu, I think you're 90% of the
way there in making some tests. Both of the ones listed before would be
nice. If you'd like some guidance or help, let me know.

Glenn

> Changes done in version 2:
>  * Code cleanup
>  * Code style fixes
>  * Don't leak memory buffers
>  * Compile without warnings
>  * Add more defines
>  * Add more helper functions
>  * Don't assume a 1:1 virtual to physical mapping
>  * Flush cachelines after writing buffers
>  * Don't use hardcoded page size
>  * Proper scratchpad register setup
>  * xHCI bios ownership handoff
>=20
> Changes done in version 3:
>  * Several bug fixes for real hardware
>  * Fixed a race condition detecting events, which doesn't appear on
>    qemu based xHCI controllers
>  * Don't accidently disable USB3.0 devices after first command
>  * Support arbitrary protocol speed IDs
>  * Coding style cleanup
>  * Support for non root SuperSpeed hubs
>=20
> Changes Tested:
>  * Qemu system x86_64
>    * virtual USB HID keyboard (usb-kbd)
>    * virtual USB HID mass storage (usb-storage)
>  * Intel C246 integrated xHCI (Supermicro X11SSH-F)
>    * iKVM HID keyboard
>    * USB3 HID mass storage (controller root port)
>    * External USB HID keyboard
>=20
> TODO:
>  * Test on more hardware
>  * Test on USB3 hubs
>  * Support for USB 3.1 and USB 3.2 controllers
>=20
> Patrick Rudolph (7):
>   grub-core/bus/usb: Parse SuperSpeed companion descriptors
>   usb: Add enum for xHCI
>   usbtrans: Set default maximum packet size
>   grub-core/bus/usb: Add function pointer for attach/detach events
>   grub-core/bus/usb/usbhub: Add new private fields for xHCI controller
>   grub-core/bus/usb: Add xhci support
>   grub-core/bus/usb/usbhub: Add xHCI non root hub support
>=20
>  Makefile.am                       |    2 +-
>  grub-core/Makefile.core.def       |    7 +
>  grub-core/bus/usb/ehci.c          |    2 +
>  grub-core/bus/usb/ohci.c          |    2 +
>  grub-core/bus/usb/serial/common.c |    2 +-
>  grub-core/bus/usb/uhci.c          |    2 +
>  grub-core/bus/usb/usb.c           |   44 +-
>  grub-core/bus/usb/usbhub.c        |   95 +-
>  grub-core/bus/usb/usbtrans.c      |    6 +-
>  grub-core/bus/usb/xhci-pci.c      |  195 +++
>  grub-core/bus/usb/xhci.c          | 2496
> +++++++++++++++++++++++++++++ grub-core/commands/usbtest.c      |
> 2 +- grub-core/disk/usbms.c            |    2 +-
>  grub-core/term/usb_keyboard.c     |    2 +-
>  include/grub/usb.h                |   18 +-
>  include/grub/usbdesc.h            |   12 +-
>  include/grub/usbtrans.h           |    4 +
>  17 files changed, 2852 insertions(+), 41 deletions(-)
>  create mode 100644 grub-core/bus/usb/xhci-pci.c
>  create mode 100644 grub-core/bus/usb/xhci.c
>=20

