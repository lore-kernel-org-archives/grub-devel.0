Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RQ1Kc-0000YU-7j
	for mharc-grub-devel@gnu.org; Mon, 14 Nov 2011 13:32:34 -0500
Received: from eggs.gnu.org ([140.186.70.92]:57361)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1RQ1KY-0000Rh-If
	for grub-devel@gnu.org; Mon, 14 Nov 2011 13:32:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1RQ1KW-0002cl-Te
	for grub-devel@gnu.org; Mon, 14 Nov 2011 13:32:30 -0500
Received: from [178.17.94.131] (port=46677 helo=mail.generalnet.cz)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1RQ1KW-0002b1-IR
	for grub-devel@gnu.org; Mon, 14 Nov 2011 13:32:28 -0500
Received: from [192.168.4.2] (unknown [192.168.200.11])
	by mail.generalnet.cz (Postfix) with ESMTP id 77CE64BB
	for <grub-devel@gnu.org>; Mon, 14 Nov 2011 19:32:24 +0100 (CET)
Subject: RE: Stall due to babble when reading card ATR from CCID device
	using UHCI
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <337158B407DC184B80C1AAF740ABE8A701B457@corpappl747.corp.saab.se>
References: <337158B407DC184B80C1AAF740ABE8A701B2BD@corpappl747.corp.saab.se>
	<1320441689.19968.52.camel@pracovna>
	<337158B407DC184B80C1AAF740ABE8A701B457@corpappl747.corp.saab.se>
Content-Type: text/plain; charset="UTF-8"
Date: Mon, 14 Nov 2011 19:32:23 +0100
Message-ID: <1321295543.2766.60.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 178.17.94.131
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
X-List-Received-Date: Mon, 14 Nov 2011 18:32:31 -0000

Hi Johan,

support of companion controllers should work, it is included in driver.

But You need to load both modules - for EHCI and OHCI/UHCI.
Also order of drivers loading can be critical, I suggest first to load
EHCI and then OHCI/UHCI. In fact, also reverse order should work - but
EHCI probably resets USB devices configured by OHCI/UHCI driver
It works on my computer - I have EHCI with UHCI companion controllers.

But because my knowledges (and HW for testing, and time etc. ...) are
very limited, there could be some reasons why companion drivers will not
work. So, if it will not work for You even if You load right
EHCI/companion driver combination, it will be interesting to find the
reason. In this case, for the first look try to send to me outputs of
"lspci -vvv" and "lsusb -vvv" (from Linux command line, not from
GRUB :-) ).

If You will play with EHCI driver, don't forget known problems of EHCI
drivers which are still not fixed (details see in little bit older post
in thread "[PATCH] EHCI driver - USB 2.0 support") - I am unfortunately
too busy for long time to maintain it, sorry.

Best regards
Ales


Lenthamre Johan p=C3=AD=C5=A1e v Po 07. 11. 2011 v 13:09 +0000:
> Hi Ales,
>=20
> I'm fairly new to USB at this lower level, and I realized that I used t=
he wrong read API call. Since the ATR is of variable size I should've use=
 the grub_usb_bulk_read_extended() call. Reading less resulted in babble =
and reading too much in a timeout. Using read_extended() worked fine.
>=20
> Ales, I also downloaded your EHCI branch; any idea when/if it will supp=
ort companion controllers?
>=20
> Anyhow, thanks for your input!
>=20
> Regards,
>=20
> /Johan
>=20
> -----Original Message-----
> From: grub-devel-bounces+johan.lenthamre=3Dsaabgroup.com@gnu.org [mailt=
o:grub-devel-bounces+johan.lenthamre=3Dsaabgroup.com@gnu.org] On Behalf O=
f Ale=C5=A1 Nesrsta
> Sent: den 4 november 2011 22:21
> To: The development of GNU GRUB
> Subject: Re: Stall due to babble when reading card ATR from CCID device=
 using UHCI
>=20
> Hi,
>=20
> AFAIK, the babble is fatal bus error which should not normally occur, s=
o if You get it regularly, there is probably something wrong in protocol =
data / parameters / request sent into device.
> I expect that only reset of the device or some class-specific reset can=
 help in recovery. Try see into related CCID class specification or USB
> 1.1 specification for bubble recovery.
> Unfortunately I don't know USB CCID class device protocol (and I have n=
o time to study it yet...), so I cannot help You more.
>=20
> BR,
> Ales
>=20
> Lenthamre Johan p=C3=AD=C5=A1e v =C4=8Ct 03. 11. 2011 v 10:04 +0000:
> > Hi,
> >=20
> > When reading card ATR from a CCID device (RDR_to_PC_DataBlock), the b=
ulk-in endpoint is stalled due to babble. I still get the complete ATR th=
ough. I've successfully issued other commands, such as PC_to_RDR_GetSlotS=
tatus and read back the result ok. The reader is a 2.0 device plugged int=
o a 1.1 controller using GRUB's UHCI driver. The TD status is 0x18500009;=
 stall + babble. I am not really sure where to go from here or where to s=
tart looking. Any hints are appreciated.
> >=20
> > Clear halt doesn't solve the issue.
> >=20
> > BR
> >=20
> > /Johan
> >=20
> > ---------------------------------------
> > Johan Lenthamre
> > Software Engineer
> > Command and Control Systems Division
> > Security and Defence Solutions
> > Telephone: +46 8 5808 4818
> > Mobile: +46 73 437 4818
> > johan.lenthamre@saabgroup.com
> > Saab
> > Nettov=C3=A4gen 6
> > SE-175 88 J=C3=A4rf=C3=A4lla
> > www.saabgroup.com
> > ---------------------------------------
> > This e-mail is private and confidential between the sender and the ad=
dressee. In the event of misdirection, the recipient is prohibited from u=
sing, copying or disseminating it or any information in it. Please notify=
 the above of any such misdirection.
> >=20
> >=20
> >=20
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >=20
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



