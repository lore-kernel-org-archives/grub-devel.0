Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lFgN4-0005rh-I1
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2021 11:53:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:60064)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lFgN1-0005pB-5U
 for grub-devel@gnu.org; Fri, 26 Feb 2021 11:53:39 -0500
Received: from mail-oi1-x230.google.com ([2607:f8b0:4864:20::230]:33437)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lFgMx-0005Zi-LA
 for grub-devel@gnu.org; Fri, 26 Feb 2021 11:53:38 -0500
Received: by mail-oi1-x230.google.com with SMTP id a13so10401028oid.0
 for <grub-devel@gnu.org>; Fri, 26 Feb 2021 08:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=6SNSAT4PW1qqMSYFmxQ3xYMzZRvRxh7lA8QgFMQZNY0=;
 b=Kop0BXkWv9GdRenJthYN4KNATz4pNlOGJOXdykgJHVIiO6Sb1L6gOgoKltB2Msum2n
 vfRViw1iU4FJC0sUvaywWgZHWhtCDAAxcOLGmKEYjCfaEu3Dc9ppWgOWVPUaXTQG1q8n
 n94Mh3mKZZ8mH2iEBwlcPt+vjFlMWF30xQEC1j7NsBwZWyuBs14H4iE8TuPouxk6Dh9J
 zdHAFDpCYLT1SGo99hEvG1yx4qQltSKbzyNrG66ZjKuB8YNT58Wfn7v1nruN07LEU/NH
 aNk28/JD9Ebfrb0HD8X4bDZVxpdqaAtHmxOaOweh1neRlYC5KiAR641e9eYVIGKcJ0Sw
 SgVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=6SNSAT4PW1qqMSYFmxQ3xYMzZRvRxh7lA8QgFMQZNY0=;
 b=V/1mPzbGcboZogVzDazBP0nDUw8cHQHr6i38AbRyPtIT2HxbPiu9Qns1J2RbS49vyl
 yB8AvzAC9zXgJ8PXOfzWRSQjs5AHsdpI7cLizc+mSBvCO8BmkC21XJCns6UDqvZOKlvi
 S6gU1aOk1vhh1lk7MSvBLsMFA3qE9YKLZ0x6gJoC1AogSft5RdTHEtkkNq2G+pqyYpL+
 wnHkZwKHSw0g7O2gOlCPbV33wSiD5yWQ9Vc4yIlx5oG/0XcD4AuXteyw3+PWtSA/at17
 AUTKYSzL6hb+Rn//54ZDsqfWqkO77lMhZnBEIDsvJeBk72hrJJ31/aIOqflId1meOf2i
 /P1A==
X-Gm-Message-State: AOAM533Rk1EgEOgfW7O5lC4Jj1TRueyCMsfHsTmA/OjHLYdCyLN6OsXK
 c+RQCgSMXgGe4exLnEjM5E2+hUhvxBJnvA==
X-Google-Smtp-Source: ABdhPJxe4+tmhxl/K9OAY09/Fd/LiDtkkib+IyeyCWJMJpaJspuu4em/tFwdZu0FU3Rxrkr0YvWS5A==
X-Received: by 2002:a54:4511:: with SMTP id l17mr2632627oil.12.1614358413501; 
 Fri, 26 Feb 2021 08:53:33 -0800 (PST)
Received: from crass-HP-ZBook-15-G2
 (47-218-208-29.bcstcmtk03.res.dyn.suddenlink.net. [47.218.208.29])
 by smtp.gmail.com with ESMTPSA id f197sm16083oob.38.2021.02.26.08.53.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 26 Feb 2021 08:53:33 -0800 (PST)
Date: Fri, 26 Feb 2021 10:53:29 -0600
From: Glenn Washburn <development@efficientek.com>
To: Patrick Rudolph <patrick.rudolph@9elements.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 0/7] Add xHCI USB support
Message-ID: <20210226105329.336436c0@crass-HP-ZBook-15-G2>
In-Reply-To: <CALNFmy0t4vH8vvhEg06GBb3qa0VfLQvidf7WEmvZ4U6ub0NSsQ@mail.gmail.com>
References: <20201207074127.59286-1-patrick.rudolph@9elements.com>
 <20210219121139.3b1064ca@crass-HP-ZBook-15-G2>
 <CALNFmy0t4vH8vvhEg06GBb3qa0VfLQvidf7WEmvZ4U6ub0NSsQ@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::230;
 envelope-from=development@efficientek.com; helo=mail-oi1-x230.google.com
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
X-List-Received-Date: Fri, 26 Feb 2021 16:53:39 -0000

Good day Patrick,

On Wed, 24 Feb 2021 07:46:48 +0100
Patrick Rudolph <patrick.rudolph@9elements.com> wrote:

> Hi Glenn,
> yes it's the same patch series, but has been cleaned and improved a
> lot. I've addressed most of the comments received earlier.

I see that I implied that you hadn't and I didn't mean to. I only meant
to suggest that there were possible unaddressed issues. Glad to hear
those were already taken care of.

> As stated in the commit message, USB 3.1 and USB 3.2 are not
> tested, as I lack hardware to test this. I'm not going to look into
> this any further into this as it works fine with USB 3.0 compliant
> xhci controllers.
> 
> I'l fix the remaining issues and publish a new patch series.

Great. Are you thinking of adding in some tests? If not, I would
appreciate knowing the qemu opts used to create the virtual machine (I'm
unsure how to turn on xHCI in qemu).

Glenn

> 
> On Fri, Feb 19, 2021 at 7:11 PM Glenn Washburn
> <development@efficientek.com> wrote:
> >
> > Hi Patrick,
> >
> > Thanks for the contribution. I think this would be a great addition
> > to GRUB. However, there are a few issues I see at the moment.
> >
> > On Mon,  7 Dec 2020 08:41:20 +0100
> > Patrick Rudolph <patrick.rudolph@9elements.com> wrote:
> >
> > > Add basic support for xHCI USB controllers and non root xHCI hubs.
> > > The motivation is to use this code on platforms that do not
> > > provide user input by runtime services (like BIOS or UEFI
> > > platform) do. This is the case when GRUB is used as coreboot
> > > payload for example.
> > >
> > > The code is based on seabios implementation, but has been heavily
> > > modified to match grubs internals.
> >
> > Are these the same changes as in
> > https://github.com/Nitrokey/grub.git referenced in a previous
> > email? I'm asking because there were some comments that were
> > unaddressed. So, if it is, could you please address Thomas's email
> > (I haven't checked to see if they are still relevant if so)? (see:
> > https://marc.info/?l=grub-devel&m=159769164332293)
> >
> > Searching in the mailing list, I found this attempt in early 2017.
> > Having not looked at the code at all, could this help in addressing
> > some of Thomas's concerns?
> > https://github.com/bjornfor/grub/tree/add-coreboot-xhci-driver-2nd-attempt-v2
> >
> > I've run your code through the GitLab CI I've configured, and there
> > was a build failure on x86_64-efi. Looks like some implicit type
> > casting issues. I believe it failed for both gcc 8.1 and 10.1. Here
> > is the error log when using gcc 10.1:
> > https://gitlab.com/gwashburn/grub/-/jobs/1025317154#L594
> >
> > Also, I think that any xhci support should be accompanied by passing
> > make check tests.  See uhci_test for an example of how this might be
> > done. Since you've already tested on qemu, I think you're 90% of the
> > way there in making some tests. Both of the ones listed before
> > would be nice. If you'd like some guidance or help, let me know.
> >
> > Glenn
> >
> > > Changes done in version 2:
> > >  * Code cleanup
> > >  * Code style fixes
> > >  * Don't leak memory buffers
> > >  * Compile without warnings
> > >  * Add more defines
> > >  * Add more helper functions
> > >  * Don't assume a 1:1 virtual to physical mapping
> > >  * Flush cachelines after writing buffers
> > >  * Don't use hardcoded page size
> > >  * Proper scratchpad register setup
> > >  * xHCI bios ownership handoff
> > >
> > > Changes done in version 3:
> > >  * Several bug fixes for real hardware
> > >  * Fixed a race condition detecting events, which doesn't appear
> > > on qemu based xHCI controllers
> > >  * Don't accidently disable USB3.0 devices after first command
> > >  * Support arbitrary protocol speed IDs
> > >  * Coding style cleanup
> > >  * Support for non root SuperSpeed hubs
> > >
> > > Changes Tested:
> > >  * Qemu system x86_64
> > >    * virtual USB HID keyboard (usb-kbd)
> > >    * virtual USB HID mass storage (usb-storage)
> > >  * Intel C246 integrated xHCI (Supermicro X11SSH-F)
> > >    * iKVM HID keyboard
> > >    * USB3 HID mass storage (controller root port)
> > >    * External USB HID keyboard
> > >
> > > TODO:
> > >  * Test on more hardware
> > >  * Test on USB3 hubs
> > >  * Support for USB 3.1 and USB 3.2 controllers
> > >
> > > Patrick Rudolph (7):
> > >   grub-core/bus/usb: Parse SuperSpeed companion descriptors
> > >   usb: Add enum for xHCI
> > >   usbtrans: Set default maximum packet size
> > >   grub-core/bus/usb: Add function pointer for attach/detach events
> > >   grub-core/bus/usb/usbhub: Add new private fields for xHCI
> > > controller grub-core/bus/usb: Add xhci support
> > >   grub-core/bus/usb/usbhub: Add xHCI non root hub support
> > >
> > >  Makefile.am                       |    2 +-
> > >  grub-core/Makefile.core.def       |    7 +
> > >  grub-core/bus/usb/ehci.c          |    2 +
> > >  grub-core/bus/usb/ohci.c          |    2 +
> > >  grub-core/bus/usb/serial/common.c |    2 +-
> > >  grub-core/bus/usb/uhci.c          |    2 +
> > >  grub-core/bus/usb/usb.c           |   44 +-
> > >  grub-core/bus/usb/usbhub.c        |   95 +-
> > >  grub-core/bus/usb/usbtrans.c      |    6 +-
> > >  grub-core/bus/usb/xhci-pci.c      |  195 +++
> > >  grub-core/bus/usb/xhci.c          | 2496
> > > +++++++++++++++++++++++++++++ grub-core/commands/usbtest.c      |
> > > 2 +- grub-core/disk/usbms.c            |    2 +-
> > >  grub-core/term/usb_keyboard.c     |    2 +-
> > >  include/grub/usb.h                |   18 +-
> > >  include/grub/usbdesc.h            |   12 +-
> > >  include/grub/usbtrans.h           |    4 +
> > >  17 files changed, 2852 insertions(+), 41 deletions(-)
> > >  create mode 100644 grub-core/bus/usb/xhci-pci.c
> > >  create mode 100644 grub-core/bus/usb/xhci.c
> > >

