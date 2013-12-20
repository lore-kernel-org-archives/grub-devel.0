Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vtufm-0001h0-6R
	for mharc-grub-devel@gnu.org; Fri, 20 Dec 2013 02:39:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58908)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1Vtufc-0001gD-Kl
	for grub-devel@gnu.org; Fri, 20 Dec 2013 02:38:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VtufV-0006Kx-Fa
	for grub-devel@gnu.org; Fri, 20 Dec 2013 02:38:52 -0500
Received: from weald.air.saab.se ([136.163.212.3]:56890)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Christian.melki@saabgroup.com>) id 1VtufV-0006Kj-5A
	for grub-devel@gnu.org; Fri, 20 Dec 2013 02:38:45 -0500
Received: from mailhub1.air.saab.se ([136.163.213.4])
	by weald.air.saab.se (8.14.4/8.14.4) with ESMTP id rBK7chSV006208
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 20 Dec 2013 08:38:43 +0100
Received: from corpappl740.corp.saab.se ([136.163.101.15])
	by mailhub1.air.saab.se (8.13.8/8.13.8) with ESMTP id rBK7cQC3006683
	for <grub-devel@gnu.org>; Fri, 20 Dec 2013 08:38:26 +0100
Received: from CORPAPPL747.corp.saab.se ([169.254.4.221]) by
	corpappl740.corp.saab.se ([136.163.101.15]) with mapi id 14.03.0174.001;
	Fri, 20 Dec 2013 08:38:26 +0100
From: "Melki Christian (consultant)" <Christian.melki@saabgroup.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: RE: [PATCH]: xHCI/EHCI - Windows - BIOS bug interaction.
Thread-Topic: [PATCH]: xHCI/EHCI - Windows - BIOS bug interaction.
Thread-Index: Ac78n2jE0i0yH6muTUOJx/wkwYLbKwADmXxwABFzQAAAGCtIcA==
Date: Fri, 20 Dec 2013 07:38:26 +0000
Message-ID: <BBCDB0B9B472124D9EED8CB900AA04CA1F9688A1@corpappl747.corp.saab.se>
References: <BBCDB0B9B472124D9EED8CB900AA04CA1F9647AC@corpappl747.corp.saab.se>
	<BBCDB0B9B472124D9EED8CB900AA04CA1F9667D1@corpappl747.corp.saab.se>
	<52B35C26.3020009@volny.cz>
In-Reply-To: <52B35C26.3020009@volny.cz>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [139.58.76.39]
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-Saab-MailScanner-Information: Please contact the ISP for more information
X-Saab-MailScanner-ID: rBK7cQC3006683
X-Saab-MailScanner: Found to be clean
X-Saab-MailScanner-SpamCheck: not spam (whitelisted),
	SpamAssassin (not cached, score=2.593, required 5, BAYES_50 0.80,
	PB_NE_FROMS 1.00, RDNS_NONE 0.79)
X-Saab-MailScanner-From: christian.melki@saabgroup.com
X-Saab-MailScanner-Watermark: 1388129908.15364@oYLTV34XrmVctka+YpWXeg
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.2.7
	(weald.air.saab.se [136.163.212.3]);
	Fri, 20 Dec 2013 08:38:43 +0100 (CET)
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
X-List-Received-Date: Fri, 20 Dec 2013 07:39:00 -0000

Ale=B9,

You're right. The code was not meant to be final commit or anything.
Just a base for discussion.
I have added a filter for the chipset in question in my code, but I'm more =
curious about odd cases.
What happens if BIOS intentionally sets ports to USB 3.0 in the port routin=
g registers of said chipset?
Will all OS drivers handle that I have routed the ports to the EHCI control=
ler? Or will stuff break, but the other way around?
Linux does this on _shutdown_ which means that it assumes, that whatever BI=
OS does it will be beneficial for the OS booting.
We do this on boot, after BIOS, which means we could be breaking stuff inst=
ead.

Regards,
Christian


> -----Original Message-----
> From: grub-devel-bounces+christian.melki=3Dsaabgroup.com@gnu.org
> [mailto:grub-devel-bounces+christian.melki=3Dsaabgroup.com@gnu.org] On
> Behalf Of Ale=B9 Nesrsta
> Sent: den 19 december 2013 21:51
> To: The development of GNU GRUB
> Subject: Re: [PATCH]: xHCI/EHCI - Windows - BIOS bug interaction.
>=20
> Dne 19.12.2013 12:33, Melki Christian (consultant) napsal(a):
> >...
> > I'm not an USB expert. :)
> In this case we are two... :)
>=20
>=20
> According to your patch:
> Even if this patch looks good for me, I am afraid it is not good way to
> handle xHCI from EHCI module.
>=20
> From my point of view it is maybe little bit better to prepare some
> "empty" skeleton of xHCI module and include it in GRUB.
> Such "driver":
> - will do the thing of your patch only
> - will be loaded manually only if necessary (or automatically by some
> hardcoded dependency on EHCI module - ? In such case it probably should
> include also some Product/Vendor filter or whatever else...)
> - could be more easily substituted by real xHCI driver module
>=20
> My initial simple proposal of "empty" xHCI module, based on your e-mail
> and patch, is included.
> Note: This is proposal code only, I didn't compile it nor tested...
>=20
> BR,
> Ales

