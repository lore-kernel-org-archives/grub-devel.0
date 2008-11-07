Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KyTs4-0007dS-To
	for mharc-grub-devel@gnu.org; Fri, 07 Nov 2008 11:07:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KyTs3-0007cu-2C
	for grub-devel@gnu.org; Fri, 07 Nov 2008 11:07:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KyTs2-0007cS-7a
	for grub-devel@gnu.org; Fri, 07 Nov 2008 11:07:38 -0500
Received: from [199.232.76.173] (port=57744 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KyTs2-0007cL-0U
	for grub-devel@gnu.org; Fri, 07 Nov 2008 11:07:38 -0500
Received: from willie.n0ano.com ([64.66.241.76]:46017 helo=xolotl.n0ano.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <n0ano@n0ano.com>) id 1KyTs1-0008Ms-EF
	for grub-devel@gnu.org; Fri, 07 Nov 2008 11:07:37 -0500
Received: from xolotl.n0ano.com (xolotl.n0ano.com [127.0.0.1])
	by xolotl.n0ano.com (8.13.4/8.13.4) with ESMTP id mA7G7PI3031328;
	Fri, 7 Nov 2008 09:07:25 -0700
Received: (from n0ano@localhost)
	by xolotl.n0ano.com (8.13.4/8.13.4/Submit) id mA7G7PdO031327;
	Fri, 7 Nov 2008 09:07:25 -0700
From: n0ano@n0ano.com
X-Authentication-Warning: xolotl.n0ano.com: n0ano set sender to
	n0ano@n0ano.com using -f
Date: Fri, 7 Nov 2008 09:07:25 -0700
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081107160725.GD17223@xolotl.n0ano.com>
References: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
	<20081104153950.GB8894@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B23048085@orsmsx501.amr.corp.intel.com>
	<20081105095850.GB12677@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B231B721E@orsmsx501.amr.corp.intel.com>
	<20081106150212.GC24460@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C08F@orsmsx501.amr.corp.intel.com>
	<20081106160641.GA26883@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C1AF@orsmsx501.amr.corp.intel.com>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C29D@orsmsx501.amr.corp.intel.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <B27EBC40D200ED48A3F4CC2EBEABAE0B2331C29D@orsmsx501.amr.corp.intel.com>
User-Agent: Mutt/1.4.2.1i
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Cc: Russell King <rmk+lkml@arm.linux.org.uk>, Theodore Tso <tytso@mit.edu>
Subject: Re: [PATCH] PCI serial card support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 07 Nov 2008 16:07:39 -0000

Bad news, I heard back from the two people who wrote the PCI serial
code for Linux (Russell King & Ted Tso) and they both agree that,
no matter how the ambiguity got into the Linux source files, their
intent was that the code was GPL v2 only.

That being the case, we can't use the code and I don't want to try
and re-write it from scratch so we're back to having the user manually
specify the I/O port address but at least I can create a PCI ID table
to map the base baud.

On Thu, Nov 06, 2008 at 09:00:22AM -0800, Dugger, Donald D wrote:
> Hmm, I just realized that the word `either' is interesting, it could
> mean that the intent was to use either v2 or v3 and the v3 part got
> dropped by mistake.  I'll ask for a clarification on the LKML to see
> for sure.
> 
> --
> Don Dugger
> "Censeo Toto nos in Kansa esse decisse." - D. Gale
> Donald.D.Dugger@intel.com
> Ph: (303)443-3786 
> 
> >-----Original Message-----
> >From: grub-devel-bounces+donald.d.dugger=intel.com@gnu.org 
> >[mailto:grub-devel-bounces+donald.d.dugger=intel.com@gnu.org] 
> >On Behalf Of Dugger, Donald D
> >Sent: Thursday, November 06, 2008 9:30 AM
> >To: The development of GRUB 2
> >Subject: RE: [PATCH] PCI serial card support
> >
> >To quote from the driver, `drivers/serial/8250_pci.c':
> >
> >/*
> > *  linux/drivers/char/8250_pci.c
> > *
> > *  Probe module for 8250/16550-type PCI serial ports.
> > *
> > *  Based on drivers/char/serial.c, by Linus Torvalds, Theodore Ts'o.
> > *
> > *  Copyright (C) 2001 Russell King, All Rights Reserved.
> > *
> > * This program is free software; you can redistribute it and/or modify
> > * it under the terms of the GNU General Public License as published by
> > * the Free Software Foundation; either version 2 of the License.
> > */
> >
> >Looks like version 2 to me.
> >
> >--
> >Don Dugger
> >"Censeo Toto nos in Kansa esse decisse." - D. Gale 
> >Donald.D.Dugger@intel.com
> >Ph: (303)443-3786 
> >
> >>-----Original Message-----
> >>From: grub-devel-bounces+donald.d.dugger=intel.com@gnu.org
> >>[mailto:grub-devel-bounces+donald.d.dugger=intel.com@gnu.org]
> >>On Behalf Of Robert Millan
> >>Sent: Thursday, November 06, 2008 9:07 AM
> >>To: The development of GRUB 2
> >>Subject: Re: [PATCH] PCI serial card support
> >>
> >>On Thu, Nov 06, 2008 at 07:28:57AM -0800, Dugger, Donald D wrote:
> >>> The Linux driver has over 600
> >>> lines of customized code for over 100 different devices to do this 
> >>> task.  Trying to duplicate that code from scratch is rather 
> >>> unfeasible.
> >>
> >>Before we continue, did you check if that code in particular is GPLv2 
> >>only or "or later"?  I think most drivers in Linux are in fact "or 
> >>later".
> >>
> >>--
> >>Robert Millan
> >>
> >>  The DRM opt-in fallacy: "Your data belongs to us. We will 
> >decide when 
> >>(and
> >>  how) you may access your data; but nobody's threatening your
> >>freedom: we
> >>  still allow you to remove your data and not access it at all."
> >>
> >>
> >>_______________________________________________
> >>Grub-devel mailing list
> >>Grub-devel@gnu.org
> >>http://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >
> >_______________________________________________
> >Grub-devel mailing list
> >Grub-devel@gnu.org
> >http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

-- 
Don Dugger
"Censeo Toto nos in Kansa esse decisse." - D. Gale
n0ano@n0ano.com
Ph: 303/443-3786


