Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VGk17-0006hy-Re
	for mharc-grub-devel@gnu.org; Tue, 03 Sep 2013 02:23:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58052)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGk0y-0006f9-SH
	for grub-devel@gnu.org; Tue, 03 Sep 2013 02:23:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGk0r-00050s-Jv
	for grub-devel@gnu.org; Tue, 03 Sep 2013 02:23:00 -0400
Received: from weald.air.saab.se ([136.163.212.3]:39776)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VGk0r-00050I-7R
	for grub-devel@gnu.org; Tue, 03 Sep 2013 02:22:53 -0400
Received: from mailhub2.air.saab.se ([136.163.213.5])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id r836MpiE019084
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Tue, 3 Sep 2013 08:22:51 +0200
Received: from corpappl742.corp.saab.se ([136.163.101.17])
	by mailhub2.air.saab.se (8.13.8/8.13.8) with ESMTP id r836MgVB015649
	for <grub-devel@gnu.org>; Tue, 3 Sep 2013 08:22:42 +0200
Received: from CORPAPPL747.corp.saab.se ([169.254.4.137]) by
	corpappl742.corp.saab.se ([136.163.101.17]) with mapi id 14.03.0158.001;
	Tue, 3 Sep 2013 08:22:42 +0200
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: USB 1.0/1.1 devices on modern machines with only EHCI/XHCI.
Thread-Topic: USB 1.0/1.1 devices on modern machines with only EHCI/XHCI.
Thread-Index: Ac6khhy+4ZMkjubhSL6AzAk+3ww5eQBQC2eAAHy6cCAAErtDgAAaZLoA
Date: Tue, 3 Sep 2013 06:22:42 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C64E@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1F91C424@corpappl747.corp.saab.se>
	<522127F7.3050903@volny.cz>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F91C5C5@corpappl747.corp.saab.se>
	<5224EAB5.7090906@volny.cz>
In-Reply-To: <5224EAB5.7090906@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: r836MgVB015649
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=1.293, required 5, BAYES_00 -0.50,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1378794163.11922@g3fkmFhauoDO457JuxWuVA
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Tue, 03 Sep 2013 08:22:51 +0200 (CEST)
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
X-List-Received-Date: Tue, 03 Sep 2013 06:23:08 -0000

Ales,

Yep. The Dell works fine now. :)
I thought it had something to do with missing companion controller.
But it turned out to be the truncation bug.
The Broadcom 5880 works perfectly!

BR,
Christian

> 2.9.2013 10:49, Melki Christian (consultant) wrote:
> > Sorry Ales,
> >
> > Here is a lsusb -vvv dump of the E6430 machine.
> > I meant to include it the first time.
>=20
> According to this file, it looks like Smart card reader is connected in p=
ort 8 at
> internal USB2 hub Bus 002 Device 002: ID 8087:0024.
>=20
> Did you try it again with your patch in usbhub.c applied (grub_uint8_t
> -> grub_uint32_t)?
> I think it should work now (change bit of port 8 is located in second byt=
e of
> Hub and Port Status Change Bitmap DWORD, i.e. in part which was affected
> by the bug...).
>=20
> BR,
> Ales
>=20
> >
> > BR,
> > Christian
> >
> >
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

