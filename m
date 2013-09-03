Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VGkU2-000730-UM
	for mharc-grub-devel@gnu.org; Tue, 03 Sep 2013 02:53:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33965)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGkTu-00071a-Uk
	for grub-devel@gnu.org; Tue, 03 Sep 2013 02:53:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGkTn-0005Mc-NZ
	for grub-devel@gnu.org; Tue, 03 Sep 2013 02:52:54 -0400
Received: from weald.air.saab.se ([136.163.212.3]:41308)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGkTn-0005ML-DG
	for grub-devel@gnu.org; Tue, 03 Sep 2013 02:52:47 -0400
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r836qjs6027793
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 3 Sep 2013 08:52:45 +0200
Received: from corpappl740.corp.saab.se ([136.163.101.15])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id r836qLoI007360
	for <grub-devel@gnu.org>; Tue, 3 Sep 2013 08:52:29 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.137]) by
	corpappl740.corp.saab.se ([136.163.101.15]) with mapi id 14.03.0158.001;
	Tue, 3 Sep 2013 08:52:21 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: USB controller hand-back (original thread: Missing USB devices.)
Thread-Topic: USB controller hand-back (original thread: Missing USB devices.)
Thread-Index: AQHOqCQqKEQcrdS4k0KI15wkyVxL1Zmzi84w
Date: Tue, 3 Sep 2013 06:52:20 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C665@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1420D64F@corpappl747.corp.saab.se>
	<20130807201137.08332daf@opensuse.site>
	<BBCDB0B9B472124D9EED8CB900AA04CA1420D68D@corpappl747.corp.saab.se>
	<520534A0.4030009@volny.cz> <52056C1F.5070003@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C30C@corpappl747.corp.saab.se>
	<521D0A45.5000407@volny.cz> <521D1C4E.3060503@gmail.com>
	<522117AC.4050401@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C568@corpappl747.corp.saab.se>
	<5225042F.50906@volny.cz>
In-Reply-To: <5225042F.50906@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r836qLoI007360
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=2.593, required 5, BAYES_50 0.80,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1378795950.84373@ifvyzlSIxiwrGQ8RXze+rQ
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Tue, 03 Sep 2013 08:52:45 +0200 (CEST)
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
X-List-Received-Date: Tue, 03 Sep 2013 06:53:02 -0000

> 2.9.2013 09:01, Melki Christian (consultant) wrote:
> > Exactly.
> > The EHCI handback is provided by the EHCI spec handover state machine.
> Problem is, most BIOS:es don't implement it, or just screw it up trying.
> > The scenario is like this:
> > Load grub2 with EHCI usb.
> > Grub2 loads windows 7 or something.
> > Windows 7 goes b0rk and requests input (diskcheck etc).
> > User only has USB-keyboard.
> > Eeep, can't enter anything because windows 7 has not loaded usb-stuff
> yet.
>=20
> It is surprising for me that Windows does not load USB drivers in such ca=
se
> and the above described situation can happen.
> I never saw such situation in Linux, but in fact it can probably also hap=
pen in
> some (badly) customized kernels/images etc.
>=20
> > I've played with setting the correct smi-bits and then just flip the
> > OS_OWNED flag. This should make the BIOS take over control again. I
> > did it in the fini-hook and that function gets run when the loader
> > starts running. Patch attach. It is just for toying, not final work or
> > anything. :) The patch works for some BIOS:es. Most of the time it
> > does nothing to help. Some BIOS:es screw it up when trying to reclaim
> > ownership however. :(
>=20
> Interesting. According to results of your experiments it looks like reall=
y black
> magic... But maybe it is correct even if we will possibly don't like it -=
 see
> next...
>=20
> Your patch fits exactly the EHCI specification.
> Maybe the patch should include some loop with timeout - waiting for finis=
h
> of "reverse" handover (or, as you say - hand-back).
> (And possibly there should be some cosmetic changes related to GRUB
> coding etc., but don't care yet...)

That would not work. Because the SMI interrupts take the CPU out of GRUB co=
ntrol and into the BIOS.
Unless you have another interrupt source to bring you back somehow, you are=
 in the mercy of the BIOS code to complete.
That's why for the most of the time OS developers (especially realtime guys=
), HATE SMI's. :)
The last pci-write take the control out of GRUB context and execution can h=
ang there, never returning from a buggy BIOS, atleast in GRUB's case.

> But, anyway, the patch should work in the case when BIOS is correctly
> following EHCI specification "OS Ownership State Machine" in reverse
> direction (OS -> BIOS) together with restarting of legacy USB support.
> So, there is question for the Vladimir, if GRUB will take care about "han=
d-
> back". If yes, something like that should be implemented also into OHCI a=
nd
> UHCI driver.
>=20
> But, there are at least two questions:
> - What happens if BIOS doesn't work correctly during hand-back? Can it
> freeze/crash PC in some way, make it unstable etc.? Can this situation
> prevent ownership handover in driver of booted OS?

One machine took endlessly long time to enumerate USB (3 minutes before han=
ding back control to GRUB).
The same machine also crashed in windows loading like 50% of the time, most=
 probably to screwed USB somehow (I am not a windows guy).
I would still say that's probably a windows bug, The BIOS beeing slow to re=
-enumerate is a BIOS bug.

> - As I don't know details about BIOSes and SMM etc., I am little bit afra=
id of
> one thing: couldn't happen something wrong with loaded OS kernel when
> BIOS takes ownership of USB controller? I mean e.g. if in the case of han=
d-
> back cannot happen some memory collision between BIOS and
> loaded/booted kernel/image etc.

I don't understand. A normal procedure would be to give it back to BIOS.
And then as OS loads, do the same handover procedure as you would normally =
do.
But since BIOS'es are far to buggy in this regard, I would not trust this m=
echanism at all as any default.

> Additionally, EHCI specification doesn't say that BIOS (SMM) really must
> implement hand-back and immediately start again legacy support - EHCI
> specifies only handover mechanism. So, in fact, BIOS which does nothing i=
n
> the hand-back case is probably correct - at least according to EHCI
> specification...
>=20
> If hand-back could be dangerous in some way or could have some
> unexpected/unwanted behavior in some cases, I expect it will be better to
> don't implement it (or implement it only as some very special option for
> experts - but I have no idea in which way...).

Exactly. This code might still be preferred by some targets shipping custom=
 systems.
So maybe not include this code at all as default, but somehow present it as=
 option to integrators of systems who know how their BIOS'es behave?
It's still a neat option to have if you know it works correctly on your sys=
tem.

> What is Vladimir's opinion?
>=20
> BR,
> Ales
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

