Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VEHbR-0005d9-0p
	for mharc-grub-devel@gnu.org; Tue, 27 Aug 2013 07:38:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52887)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VEHbI-0005c9-BT
	for grub-devel@gnu.org; Tue, 27 Aug 2013 07:38:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VEHb9-0005Vg-Gk
	for grub-devel@gnu.org; Tue, 27 Aug 2013 07:38:20 -0400
Received: from weald.air.saab.se ([136.163.212.3]:59066)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VEHb9-0005Kr-63
	for grub-devel@gnu.org; Tue, 27 Aug 2013 07:38:11 -0400
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r7RBbxbC005567
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 27 Aug 2013 13:37:59 +0200
Received: from corpappl743.corp.saab.se ([136.163.101.18])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id r7RBbOBL018058
	for <grub-devel@gnu.org>; Tue, 27 Aug 2013 13:37:24 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.137]) by
	corpappl743.corp.saab.se ([136.163.101.18]) with mapi id 14.03.0158.001;
	Tue, 27 Aug 2013 13:37:23 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: Missing USB devices.
Thread-Topic: Missing USB devices.
Thread-Index: Ac6TQeSPsiRvd5OnQnWx8mdmtClr3gANiLaAACPQaiAARYXFAAAIRQKAA3ZfHzA=
Date: Tue, 27 Aug 2013 11:37:23 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C30C@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1420D64F@corpappl747.corp.saab.se>
	<20130807201137.08332daf@opensuse.site>
	<BBCDB0B9B472124D9EED8CB900AA04CA1420D68D@corpappl747.corp.saab.se>
	<520534A0.4030009@volny.cz> <52056C1F.5070003@volny.cz>
In-Reply-To: <52056C1F.5070003@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r7RBbOBL018058
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=2.67, required 5, BAYES_50 0.80,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79, TW_UH 0.08)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1378208247.58311@FJAddSL+yIRuHDOBr5zEiw
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Tue, 27 Aug 2013 13:37:59 +0200 (CEST)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 136.163.212.3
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
X-List-Received-Date: Tue, 27 Aug 2013 11:38:27 -0000

Hi Ales.

Sorry that I have not replied yet. I've been busy doing other stuff.
Actually, life seems a little bit brighter with the patch. Not as many lost=
 devices anyway.
Im running it now and it does not seem to cause any problems anyway, so I t=
hink it should be comitted?

Regarding the latest stuff with nativedisk etc (which I don't like...).
It should not matter how I load modues or when I load them. They are hook-b=
ased and only thing
that happens is that the refcounter goes up if I load them more than one ti=
me.
If GRUB determines that it needs some module early, that's fine with me. I =
don't really care that it loads modules that it think it needs.
I have also removed bios-fw-disk disabling from all usb-drivers.
I think it's just stupid to assume that because you load usb you are doing =
mass storage and thus need nativedisk.
Im doing perfectly fine without nativedisk and with usb-support enabled.
I prefer going all native or just keeping the ata and ahci out of the way u=
ntil you really need them.
Native disk switching is really slow and so is the disk access in some case=
s.
Disabling bios support for disk access and going native is probably going t=
o break a couple of cases of exotic hardware too.

Regards,
C
> -----Original Message-----
> From: grub-devel-bounces+christian.melki=3Dsaabgroup.com@gnu.org
> [mailto:grub-devel-bounces+christian.melki=3Dsaabgroup.com@gnu.org] On
> Behalf Of Ale=B9 Nesrsta
> Sent: den 10 augusti 2013 00:25
> To: The development of GNU GRUB
> Subject: Re: Missing USB devices.
>=20
> Hi,
> I forgot one important thing - try to use "nativedisk" command instead of
> separate loading ehci&uhci modules.
> BR,
> Ales
>=20
> Dne 9.8.2013 20:27, Ale=B9 Nesrsta napsal(a):
> > Hi,
> >
> > please send output of
> > lspci -vvv
> > lsusb -vvv
> > Run it as root or via sudo.
> >
> > Some general advices:
> >
> > 1.
> > Do not include "insmod usb_keyboard" - this module should be loaded
> > automatically from usb module.
> >
> > 2.
> > If Your keyboard is connected to USB controller via hub (it can be
> > internal, integrated in PC), try my patch which I sent in thread
> > "[PATCH] Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image
> > generation." (sent at 18.7.2013 18:10 CET).
> > AFAIK, this patch is not included in trunk yet (I didn't commit it yet
> > - and probably nobody else) - it may help (if it is Your case).
> >
> > BR,
> > Ales
> >
> > Dne 8.8.2013 09:22, Melki Christian (consultant) napsal(a):
> >>>> Hi.
> >>>>
> >>>> I'm running trunk version 5079 on a rather normal PC. EHCI + UHCI
> >>> controller.
> >>>
> >>> Did it work in earlier versions?
> >>
> >> I made a rather big jump...
> >> from a backported usb stack on 1.99 to trunk. :( Anyway, I solved
> >> both my problems.
> >> I solved them both with letting devices settle before using them.
> >> Don't know why, and I don't like the solution either (letting devices
> >> settle that is...) The keyboard seems just to take a while to get
> >> identified properly.
> >> So I do a sleep interruptible to drive the getkey -> usb_poll and let
> >> the devices get detected.
> >>
> >> If I just do:
> >>
> >> insmod ehci
> >> insmod uhci
> >> insmod usb_keyboard
> >>
> >> <use getkey here in some program>
> >>
> >> things just break... and I get stalls forever from grub when it is
> >> trying to talk to the keyboard.
> >>
> >> If I insert a sleep -i  5 before using it and look at the debug from
> >> the keyboards I can see that the keyboards get initialized (takes a
> >> while) and then it is perfectly fine to use it.
> >>
> >> This is ugly, I don't like it and there is atleast one bug or an
> >> archtectural problem somewhere.
> >> Btw, normal sleep should do the same as interruptible?
> >> Just do the same and throw away the getkey result.
> >> I don't get why they are assymetrical? There is no halt or
> >> powersaving anyway.
> >> Normal sleep just stops processing anything since grub is driven from
> >> the term layer.
> >> That's just annoying.
> >>
> >>>
> >>>> I load all USB drivers including OHCI. Now with this latest version
> >>>> GRUB
> >>> doesn't seem to want to talk to my keyboard anymore.
> >>>> If I replug the device and reload usb_keyboard then it might work,
> >>>> but not
> >>> right off the bat.
> >>>> I also have a CCID smartcard reader and it is the same story there.
> >>>> A normal keyboard plugged while running seems to work just fine
> though.
> >>>> All devices are listed with the "usb" command. It looks like it can
> >>>> do control transfers but not real transfers. (lost configuration,
> >>>> reset
> >>>> device?) I
> >>> noticed that Ales had a similar problem with the fuloong device with
> >>> OHCI. I don't run OHCI so...
> >>>>
> >>>> I am a little bit lost
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

