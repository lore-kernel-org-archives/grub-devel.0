Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VGOP1-0004C4-0T
	for mharc-grub-devel@gnu.org; Mon, 02 Sep 2013 03:18:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56465)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGOOs-00046G-Ab
	for grub-devel@gnu.org; Mon, 02 Sep 2013 03:18:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGOOl-0001fV-6k
	for grub-devel@gnu.org; Mon, 02 Sep 2013 03:18:14 -0400
Received: from weald.air.saab.se ([136.163.212.3]:55245)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGOOk-0001fP-RD
	for grub-devel@gnu.org; Mon, 02 Sep 2013 03:18:07 -0400
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r827I5JV011389
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Mon, 2 Sep 2013 09:18:06 +0200
Received: from corpappl743.corp.saab.se ([136.163.101.18])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id r827I0Mn004221
	for <grub-devel@gnu.org>; Mon, 2 Sep 2013 09:18:00 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.137]) by
	corpappl743.corp.saab.se ([136.163.101.18]) with mapi id 14.03.0158.001;
	Mon, 2 Sep 2013 09:18:00 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH] Re: Missing USB devices.
Thread-Topic: [PATCH] Re: Missing USB devices.
Thread-Index: Ac6TQeSPsiRvd5OnQnWx8mdmtClr3gANiLaAACPQaiAARYXFAAAIRQKAA3ZfHzAADpMkgAAaL+HAAKpr7AAAAB4/gAAGOYiAAEtsTOA=
Date: Mon, 2 Sep 2013 07:17:59 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C599@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1420D64F@corpappl747.corp.saab.se>
	<20130807201137.08332daf@opensuse.site>
	<BBCDB0B9B472124D9EED8CB900AA04CA1420D68D@corpappl747.corp.saab.se>
	<520534A0.4030009@volny.cz> <52056C1F.5070003@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C30C@corpappl747.corp.saab.se>
	<521D0A45.5000407@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C35E@corpappl747.corp.saab.se>
	<522231B0.8080106@volny.cz> <5222327B.7090103@volny.cz>
	<52225C41.2080509@volny.cz>
In-Reply-To: <52225C41.2080509@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r827I0Mn004221
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.793, required 5, PB_NE_FROMS 1.00,
	RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1378711080.9271@Ca2nm0wFFaBt6ng+RLCHbg
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Mon, 02 Sep 2013 09:18:06 +0200 (CEST)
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
X-List-Received-Date: Mon, 02 Sep 2013 07:18:21 -0000

Yes. My patch looked exactly like that. Minus the comment changes. ;)
I can not see any harm from this while running. Maybe this needs to be test=
ed more?
Linux looks like it has it as default.
linux-3.10/drivers/usb/host/pci-quirks.c. Looks like it hands over from BIO=
S and disable the ehci-controller in preparation for the EHCI driver.

Regards,
Christian

> -----Original Message-----
> From: grub-devel-bounces+christian.melki=3Dsaabgroup.com@gnu.org
> [mailto:grub-devel-bounces+christian.melki=3Dsaabgroup.com@gnu.org] On
> Behalf Of Ale=B9 Nesrsta
> Sent: den 31 augusti 2013 23:13
> To: The development of GNU GRUB
> Subject: [PATCH] Re: Missing USB devices.
>=20
> Hmmm, today is not a good day - I sent wrong patch with mistake, sorry...=
 :-(
>=20
> I hope attached patch is finally OK...
>=20
> BR,
> Ales
>=20
> > Sorry, I missed the patch... :-)
> > There it is.
> >
> >> 28.8.2013 08:59, Melki Christian (consultant) wrote:
> >>> I'm thinking of the EHCI hand-over. In the case of EHCI handover
> >>> beeing successful within the timeout, you never clear the
> >>> USBLEGCTLSTS register (SMI's). You do that in the other cases
> >>> however. Why? I can not think of any case of a successful handover
> >>> with SMI's still enabled. To what purpose? A buggy BIOS would maybe
> >>> act upon such stuff? Maybe thats a case for lost devices etc?
> >> Ok, I made a short look into Linux USB source code and I saw there is
> >> USBLEGCTLSTS register reset in any case.
> >> (What is maybe more interesting, Linux driver DOES NOT handover on
> >> some
> >> (broken) devices, only reset SMI...)
> >>
> >> So I prepared simple "SMI" patch (attached).
> >>
> >> BR,
> >> Ales
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >

