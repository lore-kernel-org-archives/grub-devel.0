Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mqxwb-000227-Mr
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2009 19:41:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqxwZ-00021c-3u
	for grub-devel@gnu.org; Thu, 24 Sep 2009 19:41:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqxwT-00021E-IM
	for grub-devel@gnu.org; Thu, 24 Sep 2009 19:41:45 -0400
Received: from [199.232.76.173] (port=41435 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqxwT-00021B-Cf
	for grub-devel@gnu.org; Thu, 24 Sep 2009 19:41:41 -0400
Received: from fmailhost02.isp.att.net ([207.115.11.52]:36511)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hansolofalcon@worldnet.att.net>) id 1MqxwT-0003cK-1K
	for grub-devel@gnu.org; Thu, 24 Sep 2009 19:41:41 -0400
Received: from who8 (h-67-101-28-100.nycmny83.dynamic.covad.net[67.101.28.100])
	by worldnet.att.net (frfwmhc02) with SMTP
	id <20090924234111H0200rvvbhe>; Thu, 24 Sep 2009 23:41:11 +0000
X-Originating-IP: [67.101.28.100]
From: "Gregg C Levine" <hansolofalcon@worldnet.att.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Thu, 24 Sep 2009 19:41:09 -0400
Message-ID: <E319F08B9DF44CB2947D73602323C934@who8>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6838
Importance: Normal
In-Reply-To: <20090924202146.GA16412@thorin>
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.5579
Thread-Index: Aco9VMVK6vnDyjJISNCYUzQ6832IlgAFSlwg
X-Message-Flag: This e-mail is protected by the Force. No other methods of
	protection are needed.
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: RE: grub-0.97: btrfs multidevice  support [PATCH]
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 24 Sep 2009 23:41:47 -0000

Hello!
Robert I tend to agree with your statements except for these:
"At least not by us; we've deprecated it in favour of GRUB 2. It is also
being abandoned by distributors, so I wouldn't recommend that you put =
any
effort in developing for it."

Edward this simply means that your efforts here are only being commented
about. Robert is indeed correct. We are indeed shifting our directions
towards the next generation of GRUB now called GRUB 2. Outside of the =
Debian
family of distributions, I am not at all sure if any of the others are
indeed switching. For example Slackware still ships with it in their =
extras
directories. (But only for the 12.2 and 13.0 releases and of course just =
for
the regular 32 bit processors. It may be using GRUB 2 for booting IA64 =
bit
versions of Slackware.)

Ideally if you feel that this is necessary, then go ahead and do so, =
also
check with your distribution's management team and see if they are
interested with your work. This might also include those who do indeed =
use
BTRFS for their work as well.

This is the nature and the wonder of the open source world remember. It =
can
be fun, it certainly is surprising.
--
Gregg C Levine hansolofalcon@worldnet.att.net
"The Force will be with you always." Obi-Wan Kenobi
=A0=20


> -----Original Message-----
> From: grub-devel-bounces+hansolofalcon=3Dworldnet.att.net@gnu.org
[mailto:grub-devel-
> bounces+hansolofalcon=3Dworldnet.att.net@gnu.org] On Behalf Of Robert =
Millan
> Sent: Thursday, September 24, 2009 4:22 PM
> To: The development of GRUB 2
> Cc: Ric Wheeler; Chris Mason; The development of BTRFS
> Subject: Re: grub-0.97: btrfs multidevice support [PATCH]
>=20
>=20
> Hi Edward,
>=20
> I'm sorry but GRUB Legacy is not maintained.  At least not by us;  =
we've
> deprecated it in favour of GRUB 2.
>=20
> It is also being abandoned by distributors, so I wouldn't recommend =
that
you
> put any effort in developing for it.
>=20
> --
> Robert Millan
>=20
>   The DRM opt-in fallacy: "Your data belongs to us. We will decide =
when
(and
>   how) you may access your data; but nobody's threatening your =
freedom: we
>   still allow you to remove your data and not access it at all."
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



