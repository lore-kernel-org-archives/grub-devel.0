Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NB329-0004yT-F4
	for mharc-grub-devel@gnu.org; Thu, 19 Nov 2009 04:10:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NB327-0004xi-K2
	for grub-devel@gnu.org; Thu, 19 Nov 2009 04:10:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NB323-0004tW-0a
	for grub-devel@gnu.org; Thu, 19 Nov 2009 04:10:31 -0500
Received: from [199.232.76.173] (port=41250 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NB322-0004tN-Si
	for grub-devel@gnu.org; Thu, 19 Nov 2009 04:10:26 -0500
Received: from smtp1.hro.nl ([145.24.129.3]:55890)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <r.r.arends@hro.nl>) id 1NB322-0006TX-E9
	for grub-devel@gnu.org; Thu, 19 Nov 2009 04:10:26 -0500
Received: from localhost (localhost [127.0.0.1])
	by smtp1.hro.nl (Postfix) with ESMTP id 1A0147C4560
	for <grub-devel@gnu.org>; Thu, 19 Nov 2009 10:10:26 +0100 (CET)
X-Virus-Scanned: amavisd-new at hro.nl
Received: from smtp1.hro.nl ([145.24.129.3])
	by localhost (smtp1.hro.nl [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id XT3+KwL+1eA9 for <grub-devel@gnu.org>;
	Thu, 19 Nov 2009 10:10:21 +0100 (CET)
Received: from hermes01.hro.nl (hermes01.hro.nl [145.24.129.171])
	by smtp1.hro.nl (Postfix) with ESMTP id 696AE7C456D
	for <grub-devel@gnu.org>; Thu, 19 Nov 2009 10:10:21 +0100 (CET)
Received: from IADOM1-MTA by hermes01.hro.nl
	with Novell_GroupWise; Thu, 19 Nov 2009 10:10:21 +0100
Message-Id: <4B05198C.7FDC.0010.0@hro.nl>
X-Mailer: Novell GroupWise Internet Agent 7.0.3 
Date: Thu, 19 Nov 2009 10:10:17 +0100
From: "Arends, R.R." <r.r.arends@hro.nl>
To: "Robert Millan" <rmh@aybabtu.com>,
	"Thomas Miletich" <thomas.miletich@gmail.com>
References: <4AFDEB81.7050507@gmail.com>
	<422fdd8a0911140615n5e16d736l7462dfcf968e2f23@mail.gmail.com>
	<4AFED378.3020908@gmail.com> <20091114173849.GA23651@thorin>
	<422fdd8a0911141003j3839662dm30489e08e87da90e@mail.gmail.com>
In-Reply-To: <422fdd8a0911141003j3839662dm30489e08e87da90e@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	etherboot-developers@lists.sourceforge.net
Subject: Re: [Etherboot-developers] gPXE and GRUB2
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
X-List-Received-Date: Thu, 19 Nov 2009 09:10:31 -0000

Hi Thomas,

I had the same issue after following that wiki and loading the grub2pxe =
from gpxe.=20

You can fix it by renaming the grub2pxe file to grub2pxe.0, then the =
pxestack of gpxe stays intact and it will try to load the needed mod's =
from your tftp server (next-server).
I didn't manage to get grub loadings its files over gpxe http yet tho... =
So if anyone else managed that, i would like to know how :D.=20

Best regards,

Rene Arends

>>> On 14-11-2009 at 19:03, in message
<422fdd8a0911141003j3839662dm30489e08e87da90e@mail.gmail.com>, Thomas =
Miletich
<thomas.miletich@gmail.com> wrote:
> On Sat, Nov 14, 2009 at 6:38 PM, Robert Millan <rmh@aybabtu.com> wrote:
>> If he followed the instructions in http://grub.enbug.org/PXEBOOT it is
>> to be expected that GRUB only starts in rescue mode, because that's =
what
>> the selection of modules in that page provides.
>>
>> I don't think there's anything wrong in either gPXE or GRUB; perhaps =
the
>> wiki page :-)
>=20
> Loading the same GRUB 2 file that fails with gPXE works with a vendor
> PXE rom. GRUB tries to fetch the file normal.mod over tftp, which gPXE
> does. It fails to load normal.mod and goes to rescue mode then. It
> doesn't fall back to rescue mode with a vendor PXE.
> There are more details in the follow-up mails to
> http://etherboot.org/pipermail/gpxe/2009-November/000008.html=20
>=20
> Thomas
>=20
>> --
>> Robert Millan
>>
>=20
> -------------------------------------------------------------------------=
-----
> Let Crystal Reports handle the reporting - Free Crystal Reports 2008 =
30-Day=20
> trial. Simplify your report design, integration and deployment - and =
focus on=20
>=20
> what you do best, core application coding. Discover what's new with
> Crystal Reports now.  http://p.sf.net/sfu/bobj-july=20
> _______________________________________________
> Etherboot-developers mailing list
> Etherboot-developers@lists.sourceforge.net=20
> https://lists.sourceforge.net/lists/listinfo/etherboot-developers



