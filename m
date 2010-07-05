Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OVpFp-0006Rs-N1
	for mharc-grub-devel@gnu.org; Mon, 05 Jul 2010 13:14:49 -0400
Received: from [140.186.70.92] (port=44464 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OVpFl-0006OO-NC
	for grub-devel@gnu.org; Mon, 05 Jul 2010 13:14:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OVpFk-00023E-L2
	for grub-devel@gnu.org; Mon, 05 Jul 2010 13:14:45 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:51419)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1OVpFk-000239-96
	for grub-devel@gnu.org; Mon, 05 Jul 2010 13:14:44 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id D4976CE540D
	for <grub-devel@gnu.org>; Mon,  5 Jul 2010 17:14:43 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id BA9C0720057
	for <grub-devel@gnu.org>; Mon,  5 Jul 2010 19:14:43 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id NTIs7BWUVaPN for <grub-devel@gnu.org>;
	Mon,  5 Jul 2010 19:14:43 +0200 (CEST)
Received: from port7.iol.cz (unknown [192.168.30.97])
	by antivir6.iol.cz (Postfix) with ESMTP id 949EA720055
	for <grub-devel@gnu.org>; Mon,  5 Jul 2010 19:14:43 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AsIBAD+vMUxVRnXk/2dsb2JhbAAHhBfbLoUlBIdk
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port7.iol.cz with ESMTP; 05 Jul 2010 19:14:43 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4C2E1FCA.2000300@gmail.com>
References: <AANLkTinNa5Z14lEDVGlQzrQErNNrfD1saC_KBELung2q@mail.gmail.com>
	<4C2E1FCA.2000300@gmail.com>
Content-Type: text/plain
Date: Mon, 05 Jul 2010 19:14:41 +0200
Message-Id: <1278350082.4721.23.camel@pracovna>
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
X-List-Received-Date: Mon, 05 Jul 2010 17:14:46 -0000

> On 07/02/2010 12:30 PM, jonatan perry wrote:
> > Hi all,
> > I am using grub2 uhci.c usb driver for testing new hardware, on some
> > occuisions the UHCI signature test fails (can be found on the PCI
> > iteration routine), the driver thest if the controller founded by PCI
> > has a signature as uhci should have (0x0c0300), on some of my new
> > hardwares the signature is as EHCI (usb 2.0) means 0x0c0302, if i
> > change the signature that the driver searches the rest of the driver
> > fails, probably because i need to activate a legacy bit in the
> > configuration register in the EHCI Controller.
> EHCI is never alone. It must always have a companion controller (UHCI or
> OHCI). Also be sure to use either bzr trunk or usb branch.

Note:
Unfortunately, according to specification, EHCI can be installed alone
(without companion UHCI or OHCI controller(s)) but it is probably very
rare computer HW configuration.
Try command "lspci" in Linux and search for lines with "USB Controller"
- if You will find EHCI only, You really have "EHCI only" computer.
But You can have some bad BIOS setting (You should enable USB 1.1
controller(s) in BIOS.).

> > i have searched EHCI Specs for legacy mode and could not understand
> > how to configure legacy mode... and i hope some of you guy could help me.
> >
> > thanks!
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >   
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


