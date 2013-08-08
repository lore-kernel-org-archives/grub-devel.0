Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V7KZG-0000gH-3Y
	for mharc-grub-devel@gnu.org; Thu, 08 Aug 2013 03:23:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39566)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1V7KZ5-0000eS-5J
	for grub-devel@gnu.org; Thu, 08 Aug 2013 03:23:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1V7KYw-0006x6-HB
	for grub-devel@gnu.org; Thu, 08 Aug 2013 03:23:19 -0400
Received: from weald.air.saab.se ([136.163.212.3]:44352)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1V7KYw-0006wt-6T
	for grub-devel@gnu.org; Thu, 08 Aug 2013 03:23:10 -0400
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r787N8NX023159
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Thu, 8 Aug 2013 09:23:08 +0200
Received: from corpappl742.corp.saab.se ([136.163.101.17])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id r787N0Er008520;
	Thu, 8 Aug 2013 09:23:00 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.133]) by
	corpappl742.corp.saab.se ([136.163.101.17]) with mapi id 14.03.0123.003;
	Thu, 8 Aug 2013 09:23:00 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: Missing USB devices.
Thread-Topic: Missing USB devices.
Thread-Index: Ac6TQeSPsiRvd5OnQnWx8mdmtClr3gANiLaAACPQaiA=
Date: Thu, 8 Aug 2013 07:22:59 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1420D68D@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1420D64F@corpappl747.corp.saab.se>
	<20130807201137.08332daf@opensuse.site>
In-Reply-To: <20130807201137.08332daf@opensuse.site>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r787N0Er008520
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.37, required 5, BAYES_00 -0.50,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79, TW_UH 0.08)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1376551380.86716@ag7EDYj/JJLkU0Gke/4R5A
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Thu, 08 Aug 2013 09:23:08 +0200 (CEST)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 08 Aug 2013 07:23:28 -0000

> > Hi.
> >
> > I'm running trunk version 5079 on a rather normal PC. EHCI + UHCI
> controller.
>=20
> Did it work in earlier versions?

I made a rather big jump...
from a backported usb stack on 1.99 to trunk. :(
Anyway, I solved both my problems.
I solved them both with letting devices settle before using them.
Don't know why, and I don't like the solution either (letting devices settl=
e that is...)
The keyboard seems just to take a while to get identified properly.
So I do a sleep interruptible to drive the getkey -> usb_poll and let the d=
evices get detected.

If I just do:

insmod ehci
insmod uhci
insmod usb_keyboard

<use getkey here in some program>

things just break... and I get stalls forever from grub when it is trying t=
o talk to the keyboard.

If I insert a sleep -i  5 before using it and look at the debug from the ke=
yboards I can see that
the keyboards get initialized (takes a while) and then it is perfectly fine=
 to use it.

This is ugly, I don't like it and there is atleast one bug or an archtectur=
al problem somewhere.
Btw, normal sleep should do the same as interruptible?
Just do the same and throw away the getkey result.
I don't get why they are assymetrical? There is no halt or powersaving anyw=
ay.
Normal sleep just stops processing anything since grub is driven from the t=
erm layer.
That's just annoying.

>=20
> > I load all USB drivers including OHCI. Now with this latest version GRU=
B
> doesn't seem to want to talk to my keyboard anymore.
> > If I replug the device and reload usb_keyboard then it might work, but =
not
> right off the bat.
> > I also have a CCID smartcard reader and it is the same story there.
> > A normal keyboard plugged while running seems to work just fine though.
> > All devices are listed with the "usb" command. It looks like it can do
> > control transfers but not real transfers. (lost configuration, reset de=
vice?) I
> noticed that Ales had a similar problem with the fuloong device with OHCI=
. I
> don't run OHCI so...
> >
> > I am a little bit lost

