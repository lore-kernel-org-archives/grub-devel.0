Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O4Jpq-0000Eh-J2
	for mharc-grub-devel@gnu.org; Tue, 20 Apr 2010 16:14:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O4Jpn-0000EO-WC
	for grub-devel@gnu.org; Tue, 20 Apr 2010 16:14:16 -0400
Received: from [140.186.70.92] (port=57695 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O4Jpl-0000Dl-Qs
	for grub-devel@gnu.org; Tue, 20 Apr 2010 16:14:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1O4Jpj-000557-CN
	for grub-devel@gnu.org; Tue, 20 Apr 2010 16:14:13 -0400
Received: from smtp-out3.iol.cz ([194.228.2.91]:47454)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1O4Jpj-00054q-3f
	for grub-devel@gnu.org; Tue, 20 Apr 2010 16:14:11 -0400
Received: from antivir5.iol.cz (unknown [192.168.30.212])
	by smtp-out3.iol.cz (Postfix) with ESMTP id 6FFAABC89E0
	for <grub-devel@gnu.org>; Tue, 20 Apr 2010 20:14:08 +0000 (UTC)
Received: from localhost (antivir5.iol.cz [127.0.0.1])
	by antivir5.iol.cz (Postfix) with ESMTP id 5D5142812B
	for <grub-devel@gnu.org>; Tue, 20 Apr 2010 22:14:08 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir5.iol.cz ([127.0.0.1])
	by localhost (antivir5.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id 4fh78bPnImDG for <grub-devel@gnu.org>;
	Tue, 20 Apr 2010 22:14:08 +0200 (CEST)
Received: from port4.iol.cz (unknown [192.168.30.94])
	by antivir5.iol.cz (Postfix) with ESMTP id 3758228129
	for <grub-devel@gnu.org>; Tue, 20 Apr 2010 22:14:08 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AnUEAF+ozUtVRnXk/2dsb2JhbAAHgw2BAsRmkWKBKoJ3bgQ
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port4.iol.cz with ESMTP; 20 Apr 2010 22:14:07 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <4BC892C3.3090507@gmail.com>
References: <1268605383.2839.26.camel@homenes1> <4BB657BB.60801@gmail.com>
	<1270669741.2732.129.camel@homenes1> <4BBCED68.3080900@gmail.com>
	<1270762038.2730.37.camel@homenes1>  <4BC892C3.3090507@gmail.com>
Content-Type: text/plain; charset=utf-8
Date: Tue, 20 Apr 2010 22:14:05 +0200
Message-Id: <1271794445.4221.93.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: [Patch] [bug #26237] multiple problems with usb devices
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 20 Apr 2010 20:14:16 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
...
> I discovered something. It looks like on Yeeloong the problem is caused
> by the skipped step of initialising of timings and power management.
> Quick and dirty fix:
...

Hello,

first of all sorry about delay - I am little bit busy now.


1.
I fully agree with power enable fix (via register ...RHUBA) - it is
simple and probably sufficiently universal.


2.
The second fix, related to FRAME_INTERVAL (FSMPS part) and
PERIODIC_START - where you get the fixed values?
I have little bit another suggestion:

According to PERIODIC_START:
OHCI specification says "The value is calculated roughly as 10% off from
HcFrameInterval. A typical value will be 3E67h."
I think "typical value 3E67h" is some mistake - because it is greater
than default frame interval value (11999=3D2EDFh) ! - and it should be
probably 2A2Fh=3D2EDF*9/10.
So I suggest calculation of PERIODIC_START like this: ((frame_interval &
0x3fff) * 9) / 10.

According to FSMPS part of FRAME_INTERVAL (high part of register):
OHCI specification says this: "...FMPS is calculated by subtracting from
FrameInterval the maximum number of bit times needed for EOF processing,
then multiplying the result by 6/7..."
In example in specification is "maximum number of bit times needed for
EOF processing" set to 210 - I don't know why, probably it is related to
USB1.1 specification.
So, the FSMPS default value should be (11999-210) *6 / 7 =3D 10104 =3D277=
8h,
ie. it is the value in your patch - but only in case if low part of
frame interval register really contains default value 11999=3D2EDFh. I
think better will be to calculate it because frame interval can have
another default value.

There is also question, why actually to change FSMPS ?
I think, if we take into frame_interval previous valid value from
FRAME_INTERVAL register, this part should be correct.
Maybe it is not always true - specification says that this value should
be calculated by driver. So, if Yeeloong has no BIOS, probably nobody
calculate and set this field and it is not set by OHCI HW itself. On
another machines it is probably set by BIOS - at least on my machine
with OHCI only :-) - but maybe it is done only in case if "Legacy USB
support" is selected in BIOS (or similar USB setting).

Additionally, specification says that bit 31 (FIT) should be set to one
if any change of FRAME_INTERVAL occurs - but I think it is necessary
only if OHCI is in operational state - which is not in our case.

Finally it can look like this (not optimal code :-), not tested yet):
>    grub_dprintf ("ohci", "OHCI reset\n");
> =20
>    /* Restore the frame interval register.  */
> +  frame_interval =3D (frame_interval & 0x3fff) | (((((frame_interval &=
 0x3fff) - 210) * 6) / 7) << 16);
>    grub_ohci_writereg32 (o, GRUB_OHCI_REG_FRAME_INTERVAL, frame_interva=
l);
> =20
> +  /* Set periodic start reg. - it is necessary only after HW reset, bu=
t it is probably our case */
> +  grub_ohci_writereg32 (o, GRUB_OHCI_REG_PERIODIC_START, ((frame_inter=
val & 0x3fff) * 9) / 10);
> +
>    /* Setup the HCCA.  */
> -  grub_ohci_writereg32 (o, GRUB_OHCI_REG_HCCA, (grub_uint32_t) o->hcca=
);
> +  grub_ohci_writereg32 (o, GRUB_OHCI_REG_HCCA, (grub_uint32_t) o->hcca=
);
>    grub_dprintf ("ohci", "OHCI HCCA\n");
> =20
>    /* Enable the OHCI.  */


3.
I tested your patch usb.diff from previous e-mail - it works fine.


4.
I cannot test OHCI on my second machine as I promised - the second
machine has no OHCI-EHCI, but UHCI-EHCI, I was wrong...
But I tried to test UHCI on this second machine - and it was not
working.
I had no time to debug why it is not working - I suspect BIOS (which
supports booting from USB) is doing something bad in background, maybe.
I will check the BIOS settings and I will try test it once again. But
first I have to add disk drive with Linux to this machine to be able
make some debugging experiments with GRUB (I have only WinXP there
currently).


Best regards
Ales




