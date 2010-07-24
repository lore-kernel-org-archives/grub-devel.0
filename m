Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcjFt-0004jH-7r
	for mharc-grub-devel@gnu.org; Sat, 24 Jul 2010 14:15:25 -0400
Received: from [140.186.70.92] (port=42681 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcjFp-0004j0-34
	for grub-devel@gnu.org; Sat, 24 Jul 2010 14:15:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OcjFn-0003B7-Nt
	for grub-devel@gnu.org; Sat, 24 Jul 2010 14:15:20 -0400
Received: from smtp-out3.iol.cz ([194.228.2.91]:56380)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OcjFn-0003Am-CI
	for grub-devel@gnu.org; Sat, 24 Jul 2010 14:15:19 -0400
Received: from antivir5.iol.cz (unknown [192.168.30.212])
	by smtp-out3.iol.cz (Postfix) with ESMTP id C5150BC834D
	for <grub-devel@gnu.org>; Sat, 24 Jul 2010 18:15:16 +0000 (UTC)
Received: from localhost (antivir5.iol.cz [127.0.0.1])
	by antivir5.iol.cz (Postfix) with ESMTP id B3E131E8031
	for <grub-devel@gnu.org>; Sat, 24 Jul 2010 20:15:16 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir5.iol.cz ([127.0.0.1])
	by localhost (antivir5.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id BQIJ2Sx9Mr-c for <grub-devel@gnu.org>;
	Sat, 24 Jul 2010 20:15:16 +0200 (CEST)
Received: from port5.iol.cz (unknown [192.168.30.95])
	by antivir5.iol.cz (Postfix) with ESMTP id 893951E802F
	for <grub-devel@gnu.org>; Sat, 24 Jul 2010 20:15:16 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AjACAL/KSkxVRnXk/2dsb2JhbAAHhA7bWYU2BA
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port5.iol.cz with ESMTP; 24 Jul 2010 20:15:16 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <AANLkTikjgeEWMbcdmxFM6MU7blFf9H_Xm1T0qEpUxd6L@mail.gmail.com>
References: <AANLkTinNa5Z14lEDVGlQzrQErNNrfD1saC_KBELung2q@mail.gmail.com>
	<4C2E1FCA.2000300@gmail.com> <1278350082.4721.23.camel@pracovna>
	<AANLkTin2uxCW8DljqN4VzXER9jzvzelf_gECviyGPprF@mail.gmail.com>
	<1278359918.4721.131.camel@pracovna>
	<AANLkTikqCyoC25wUWw3IaLxNiyMkHfqg1cs9KPh6an8a@mail.gmail.com>
	<AANLkTikjgeEWMbcdmxFM6MU7blFf9H_Xm1T0qEpUxd6L@mail.gmail.com>
Content-Type: text/plain
Date: Sat, 24 Jul 2010 20:15:14 +0200
Message-Id: <1279995315.4817.134.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: USB Driver uhci.c legacy mode
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 24 Jul 2010 18:15:22 -0000

Hi, I am sorry to be late with answer, unfortunately, I have few time
during our school holidays...
To Your questions, chronologically:

> how would i surely know that grub usb driver would not work on this
> platform?

None of current USB drivers will work if Your PC is EHCI-only PC. One
way how to find it I described before (via lspci). But You have to be
sure You have properly set USB part in BIOS (or You should try all
possible USB BIOS configurations etc. ...).
Another way is for example to find detailed specification of Your laptop
HW. I tried shortly to find something on Internet but there are
specifications like "USB 2.0 compatible" etc. and the same
specifications are often used also for controllers which includes
OHCI/UHCI USB 1.0 too - so, I am not sure.

Definitely You can find it by check of HCSPARAMS register of EHCI.
According EHCI specification, this 32-bit register should be at USBBASE
+ 08h (USBBASE pointer should be in PCI configuration registers at PCI
base + 10h).
Bits 15:12 of HCSPARAMS should be nonzero. If You find zero there, You
have EHCI-only controller (without OHCI/UHCI companion controllers) in
Your PC, i.e., Your USB controller is currently not directly supported
by GRUB :-(


> jonatan perry wrote:
> i have another question regarding grub usb ehci support - is such
> support under development? is such support are planned to be? what is
> the current status?

Hm, I am not the right person to answer these questions properly, I am
not coordinator... Maybe Vladimir Serbinenko will answer it better.

From my point of view:
- Development of EHCI is planned.
- Current status of EHCI driver development - probably 0%. AFAIK, nobody
is currently working on EHCI support. But I could be wrong and it can
change at any time.

I was asked some months ago by Vladimir, if I am interesting also in
EHCI. I answered "no" originally - because I thought that all EHCI
controllers have also companion OHCI/EHCI controllers and speed of USB
1.0/1.1 devices is not critical for GRUB (because it is "only"
bootloader...).
I changed point of view from some reasons short time ago. I wanted, at
least, find why some devices are not working on my EHCI/UHCI port - it
looks like problem is on powering of ports (but UHCI has no power
control of its ports - or, at least, it is not written in UHCI
specification...). I think that this problem is maybe somewhere in EHCI,
so I want to start some experiments with EHCI.

But:
- GRUB USB development is currently focused on enhancement and debugging
of current USB drivers and related code - for example hot-plugging and
hub support. I want to help with these things first before doing
something new (and generate new bugs...).
- EHCI is different and more complex than OHCI/UHCI
- it looks like I will too busy in next weeks/months. So, if EHCI
support will depend only on me, it will take very long time... Maybe
somebody else will start development of EHCI driver sooner (or maybe it
is started?)...?

With regards
Ales




