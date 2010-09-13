Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ov7WA-0005A4-Nx
	for mharc-grub-devel@gnu.org; Mon, 13 Sep 2010 07:48:14 -0400
Received: from [140.186.70.92] (port=51575 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ov7W4-00056C-BC
	for grub-devel@gnu.org; Mon, 13 Sep 2010 07:48:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1Ov7W0-0004SA-8U
	for grub-devel@gnu.org; Mon, 13 Sep 2010 07:48:08 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:60328)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1Ov7Vz-0004Rz-VB
	for grub-devel@gnu.org; Mon, 13 Sep 2010 07:48:04 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id B1FC5CE4FED
	for <grub-devel@gnu.org>; Mon, 13 Sep 2010 11:48:01 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id 4A24F720059
	for <grub-devel@gnu.org>; Mon, 13 Sep 2010 13:48:01 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id DA4LrYGg19o9 for <grub-devel@gnu.org>;
	Mon, 13 Sep 2010 13:48:01 +0200 (CEST)
Received: from port7.iol.cz (unknown [192.168.30.97])
	by antivir6.iol.cz (Postfix) with ESMTP id 0531E72005C
	for <grub-devel@gnu.org>; Mon, 13 Sep 2010 13:48:01 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AjcMAOGrjUxVRnXk/2dsb2JhbAAHgxOBActwkQ+BIoMqdASJPw
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port7.iol.cz with ESMTP; 13 Sep 2010 13:48:00 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <1284312512.5714.83.camel@pracovna>
References: <4C7519E8.90907@gmail.com> <20100826230527.GA26246@pina.cat>
	<4C76F58D.6020304@gmail.com> <1282995082.14285.4.camel@pracovna>
	<4C7AF2BB.2040606@gmail.com>  <4C7AF7E1.7020204@gmail.com>
	<1283551348.27688.89.camel@pracovna>
	<1283621655.4824.25.camel@pracovna>
	<1284312512.5714.83.camel@pracovna>
Content-Type: text/plain; charset=utf-8
Date: Mon, 13 Sep 2010 13:47:59 +0200
Message-Id: <1284378479.13334.53.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: [PATCH] USB issues - kbdlayouts branch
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
X-List-Received-Date: Mon, 13 Sep 2010 11:48:13 -0000

Hi,

today I discovered some small problem related to my last patch described
in e-mail below, point 7. The problem is:

The first (and only first) connection of USB device to root hub port is
not properly recognized or handled, any other subsequent connection is
OK.
It looks like it is the same on OHCI and UHCI, so maybe it is related to
common part (usbhub.c) or device initialization.
I am now investigating what is wrong...

Regards
Ales

Ale=C5=A1 Nesrsta wrote:
> Hi Vladimir (and, of course, possibly others...),
>=20
> there is patch which (perhaps) solves some bugs I found in kbdlayouts
> branch.
>=20
> It includes:
> 0. Previously sent patch for UHCI low speed problem.
> 1. UHCI transfer error evaluation
> 2. OHCI cdata de-allocation
> 3. OHCI proper previous TD unchaining
> 4. OHCI EDs quantity
> 5. "Simplified" OHCI driver
> 6. Non-root hub "multiple reset"
> 7. OHCI/UHCI port reset handling
>=20
> Patch is done against kbdlayouts branch version 2424.
> I did not commit changes into branch repository.
>=20
> Please test it on Yeelong and possible other machines, it contains
> significant changes (mainly points 5,6,7).
>=20
>=20
> Details about points:
>=20
> ad 0.
> Unfortunately, I still don't have progress with low-speed keyboard -
> interrupt (bulk) transfer is not working on UHCI nor OHCI. This patch
> solves control transfer only and I still don't know why.
>=20
> ad 1.
> More than one bit can be set in register at the end of transfer and old
> evaluation of error code was wrong. Now it is better but probably still
> not totally exact - but GRUB does not have so much different USB error
> codes currently, so it probably makes not sense.
>=20
> ad 2.
> I did not find de-allocation of cdata in OHCI, so I added it into
> finish_transfer.
>=20
> ad 3.
> I found some small mistake in OHCI TD unchaining of last (not processed=
)
> TD which sometimes resulted in bad toggle value.
>=20
> ad 4.
> Increased possible number of connected devices or unplug/plug cycles fo=
r
> OHCI driver - I wrote approx. two/three months ago about such expected
> simple change.
>=20
> ad 5.
> I removed interrupt-like processing of transfers from OHCI driver. I
> decided it is unnecessarily complex to implement proper handling of
> donehead when "non-single thread execution" of transfer is used
> (different cdata).
> Only "bad OHCI" code is now in driver (in fact it is your old original
> idea/algorithm with some hazards removed and little bit improved).
> It should work - I tested it on my OHCI machine and it works well.
>=20
> ad 6.
> There was one big trouble - if I connected into PC hub with two or more
> devices connected, usually none was working.
> It was caused by "multiple reset" - all devices connected on hub were
> reset in the same time, i.e. all devices become into default state with
> address 0 - USB specification does not allow such situation, only one
> device on one controller can have address 0 at the same time.
> I made some relative simple workaround via special flag in controller
> structure - it looks working.
>=20
> ad 7.
> I had problems with some devices to be evaluated - hotplugging changed
> timing of device detection and evaluation process, so I tried to change
> it into more proper way, according USB1.x/2.0, OHCI and UHCI
> specifications.
> There are three main things which are important:
> a. Wait for stable power and insertion procedure completion before issu=
e
> reset - at least 100ms, I found more safe it is 250ms
> b. Port reset and enable procedure and its timing (50ms reset signal an=
d
> after very small delay enable request)
> c. Reset recovery delay 10ms
>=20
> Point a. is little bit complicated by possible not stable "connected"
> signal - this problem I detected on my older computer with worse
> contacts and also on some very small (usually cheap) devices.
>=20
> Point b. is relative easy on OHCI and non-root hubs, because OHCI or hu=
b
> handles reset procedure timing by itself and port is automatically
> enabled after reset. But control of such procedure was not good on OHCI=
,
> I changed it to respect automatic functions of OHCI.
> On UHCI reset procedure is handled only via SW and we did not it
> properly - it was reason, why some my devices were working on non-root
> hub port and not on UHCI root port. I changed more things there, I was
> inspired by USB specification and uhci-hub.c from Linux (but code is
> different, I did not copy it). I am not sure what was more important -
> if timing or bit masking... But result is - now are working all my
> devices also on UHCI root port! Of course, I am not sure if it is fully
> compatible...
>=20
> Point c. is easy and it was included in portstatus before.
>=20
> The last thing is - I deleted disabling of port before resetting and
> enabling it - USB specification does not say it is necessary. But if
> there is really some reason to use it, why not - but in this case maybe
> some delay should be inserted between disable and enable, I not tested
> it yet.
>=20
> Regards
> Ales
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


