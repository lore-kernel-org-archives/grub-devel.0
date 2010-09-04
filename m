Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OrwdI-0002qN-H1
	for mharc-grub-devel@gnu.org; Sat, 04 Sep 2010 13:34:28 -0400
Received: from [140.186.70.92] (port=39411 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OrwdD-0002oi-5C
	for grub-devel@gnu.org; Sat, 04 Sep 2010 13:34:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1Orwd8-0008V3-Ux
	for grub-devel@gnu.org; Sat, 04 Sep 2010 13:34:22 -0400
Received: from smtp-out4.iol.cz ([194.228.2.92]:34556)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <starous@volny.cz>) id 1Orwd8-0008Uw-K8
	for grub-devel@gnu.org; Sat, 04 Sep 2010 13:34:18 -0400
Received: from antivir6.iol.cz (unknown [192.168.30.215])
	by smtp-out4.iol.cz (Postfix) with ESMTP id 0586DCE43DD
	for <grub-devel@gnu.org>; Sat,  4 Sep 2010 17:34:17 +0000 (UTC)
Received: from localhost (antivir6.iol.cz [127.0.0.1])
	by antivir6.iol.cz (Postfix) with ESMTP id E7EC1720057
	for <grub-devel@gnu.org>; Sat,  4 Sep 2010 19:34:16 +0200 (CEST)
X-Virus-Scanned: amavisd-new at iol.cz
Received: from antivir6.iol.cz ([127.0.0.1])
	by localhost (antivir6.iol.cz [127.0.0.1]) (amavisd-new, port 10224)
	with LMTP id axqg2g0LsScl for <grub-devel@gnu.org>;
	Sat,  4 Sep 2010 19:34:16 +0200 (CEST)
Received: from port5.iol.cz (unknown [192.168.30.95])
	by antivir6.iol.cz (Postfix) with ESMTP id B3845720055
	for <grub-devel@gnu.org>; Sat,  4 Sep 2010 19:34:16 +0200 (CEST)
X-SBRS: None
X-SBRS-none: None
X-RECVLIST: MTA-OUT-IOL
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-Anti-Spam-Result: AisLACIggkxVRnXk/2dsb2JhbAAHgxGBAcckkSuBIoMndASJLw
Received: from 228.117.broadband3.iol.cz (HELO [192.168.6.160])
	([85.70.117.228])
	by port5.iol.cz with ESMTP; 04 Sep 2010 19:34:16 +0200
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <1283551348.27688.89.camel@pracovna>
References: <4C7519E8.90907@gmail.com> <20100826230527.GA26246@pina.cat>
	<4C76F58D.6020304@gmail.com> <1282995082.14285.4.camel@pracovna>
	<4C7AF2BB.2040606@gmail.com>  <4C7AF7E1.7020204@gmail.com>
	<1283551348.27688.89.camel@pracovna>
Content-Type: text/plain; charset=utf-8
Date: Sat, 04 Sep 2010 19:34:14 +0200
Message-Id: <1283621655.4824.25.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
Subject: Re: Plans on 1.99 release - USB issues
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
X-List-Received-Date: Sat, 04 Sep 2010 17:34:27 -0000

Hi Vladimir,

in fact nothing important changed from my previous e-mail, I have only
few information what I did.

I still have no progress with low-speed keyboard problem as I wrote in
last e-mail. Control transfers are working fine but interrupt transfer
fails even if I tried to send Clear Halt on interrupt pipe - it is not
possible, Clear Feature Halt returns STALL, i.e. Request Error as
described in USB specification.

USB specification says that low speed devices can communicate only via
control and interrupt pipes.
UHCI specification does not specify any difference between bulk and
interrupt TD - with one exception: "The software must schedule low speed
control transfers such that they are guaranteed to complete within the
current frame.". And, additionally, QH with interrupt transfers should
be placed in schedule as the first immediately after isochronous
transfer TDs.
But even I tried to place low speed interrupt transfer to QH with index
0, which is surely executed as the first QH in schedule, I had no
success.
I don't understand why it is not working, there must be something what I
am missing...


There is only one small positive information - probably thanks to your
changes it is now working one of USB mass storage devices which was not
working on UHCI root hub port (but worked on OHCI or non-root hub
connected to UHCI).


Unfortunately I have to cancel testing now because I must go out of home
for approx. two next weeks.

Regards
Ales

> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
> > > The issue was that we were using getStatus every time we polled for=
 new
> > > devices which suposedly (I fixed few other bugs in the code I used =
at
> > > the time so, I'm not sure) drove hub in my USB keyboard crazy. The
> > > correct way is to poll interrupt pipe.
> > >  =20
> > Just to be clear: polling interrupt pipe on hub is what I have
> > implemented in keylayouts, just so you don't implement it again
> > > Another thing I added is the ability to do background transfers. It=
 is
> > > important for USB keyboard support because otherwise we lose messag=
es on
> > > keyboard interrupt pipe. It triggered a bug in uhci module. Now the=
re
> > > are 2 issues:
> > > 1) code is new or modified. Needs testing.
> > > 2) On yeeloong the data read from mass storage is sometimes corrupt=
ed.
> > > Happens in mainline, not sure about other branches. It seems that i=
t
> > > wasn't the case before. It's either a regression (perhaps from my c=
ode
> > > for partial transfers) or cache issues (some cache isn't correctly =
flushed)
> > >  =20
> > >> Could I help You with it - at least with testing ?
> > >>  =20
> > >>    =20
> > > Yes, a test run of keylayouts branch on your hardware would be help=
ful.
> > > Especially I'm interested if USB data corruption happens in your ca=
se too.
>=20
> Hi Vladimir,
>=20
> I made some tests on machine with UHCI with kbdlayouts branch (rev.
> 2424).
> I did not notice any evident data corruption. But there were some
> another odd results:
>=20
> 1.
> My USB keyboard is low speed device (Genius KB-06XE, model no. K639).
> Low speed device transfer was not properly handled - I made some simple
> patch - see attachment, I did not commit it into repository.
> Control type transfer with keyboard is working with this patch, but bul=
k
> (interrupt) transfer returns always err=3D7 and in UHCI TD status&contr=
ol
> are set bits "CRC/Time Out Error" (bit 18) and "Stalled" (bit 22). It i=
s
> the same behavior as some normal full speed mass-storage devices do als=
o
> (I reported it in some previous e-mails). I have some idea right now -
> probably there is bad handling of UHCI transfer status in uhci.c when
> more than one bit is set - GRUB_USB_ERR_TIMEOUT is returned instead of
> GRUB_USB_ERR_STALL. I will try to play with this part during weekend an=
d
> I will report to You if some success happens...
>=20
> 2.
> Next bad thing is some problem with device attachment detection or
> handling of newly attached device on non-root hubs. Behavior of this
> problem looks little bit randomly and probably depends also on used por=
t
> of hub - some ports are often working, some not (but all hub ports are
> working normally in Linux/Windows). I did not find reason yet.
>=20
> 3.
> Sometimes partitions of USB mass storage devices were not properly
> detected - maybe disk cache problem again?
> Maybe it is data corruption which is reported by you - but I never
> detected data corruption when I read data from files.
>=20
> ---
> I am not sure if interrupt transfers can be handled via bulk queue on
> OHCI - according specification, it should be handled via interrupt
> pointers table which is currently not implemented in ohci.c. Did you
> test background polling of interrupt pipe on some PC with OHCI?
>=20
> ---
> At the end some maybe bad idea - if I am not wrong, two simultaneous
> transfers can happen (be active in UHCI/OHCI) with current background
> bulk/interrupt transfer. There is question if are all related functions
> fully reentrant ? I.e., is correct handling of some shared data ?
> For the first look I don't see such problem - with one exception:
> donehead interrupt can be probably incorrectly handled in ohci.c - it
> can be detected and misinterpreted by wrong call of
> grub_ohci_check_transfer. The first aid in this case can be forcing of
> OHCI driver into "bad OHCI" mode, i.e. donehead interrupt ignoring - in
> this mode it should work properly.
>=20
> Regards
> Ales
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


