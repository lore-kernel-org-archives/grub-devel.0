Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NIVDZ-0005AS-FB
	for mharc-grub-devel@gnu.org; Wed, 09 Dec 2009 17:41:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NIVDX-00057j-Hp
	for grub-devel@gnu.org; Wed, 09 Dec 2009 17:41:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NIVDS-00052d-Fk
	for grub-devel@gnu.org; Wed, 09 Dec 2009 17:41:07 -0500
Received: from [199.232.76.173] (port=40506 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NIVDS-00052Q-A0
	for grub-devel@gnu.org; Wed, 09 Dec 2009 17:41:02 -0500
Received: from fmailhost06.isp.att.net ([207.115.11.56]:47282)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hansolofalcon@worldnet.att.net>) id 1NIVDR-0007q2-RR
	for grub-devel@gnu.org; Wed, 09 Dec 2009 17:41:02 -0500
Received: from who8
	(h-67-101-196-217.nycmny83.dynamic.covad.net[67.101.196.217])
	by worldnet.att.net (frfwmhc06) with SMTP
	id <20091209224058H0600ma26ve>; Wed, 9 Dec 2009 22:40:58 +0000
X-Originating-IP: [67.101.196.217]
From: "Gregg C Levine" <hansolofalcon@worldnet.att.net>
To: "'The development of GNU GRUB'" <grub-devel@gnu.org>
Date: Wed, 9 Dec 2009 17:40:56 -0500
Message-ID: <EF25D415E0AF4253AA989703A2797E7E@who8>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6856
Importance: Normal
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.5579
Thread-index: Acp5GtteBu7scL2bSH+cAP3dNQyQWgABSt8g
In-Reply-To: <20091209215827.GI7093@thorin>
X-Message-Flag: By seeing this message your computer has become one with the
	Force and is now a Dark Jedi!
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: RE: Easy grub2 installation for non Linux (Windows) systems?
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
X-List-Received-Date: Wed, 09 Dec 2009 22:41:07 -0000

Hello!
No disrespect towards Nando, or you of course Robert, but is it possible
that the author of this project may have made himself deliberately =
unaware
of the GPLv3 license, and wasn't aware that it became the licensing =
scheme
(or model) behind everything we do now?

For example Nando does it say when he got it started? Next question is =
of
course, Robert when did the GPLv3 license become fact? Ideally this =
would be
the reasoning, both mine and the author's.

--
Gregg C Levine hansolofalcon@worldnet.att.net
"The Force will be with you always." Obi-Wan Kenobi
=A0=20


> -----Original Message-----
> From: grub-devel-bounces+hansolofalcon=3Dworldnet.att.net@gnu.org
[mailto:grub-devel-
> bounces+hansolofalcon=3Dworldnet.att.net@gnu.org] On Behalf Of Robert =
Millan
> Sent: Wednesday, December 09, 2009 4:58 PM
> To: The development of GNU GRUB
> Subject: Re: Easy grub2 installation for non Linux (Windows) systems?
>=20
> On Wed, Dec 09, 2009 at 10:08:10PM +1100, Nando wrote:
> > Hi Grub2 Development team,
> >
> > I've worked with a colleague to successfully implement ICHxM SMBUS =
PLL
> > overclocking using grub2 as described here:
> > http://forum.notebookreview.com/showthread.php?p=3D5569693
> >
> > This is great as it means an overclocked CPU state from the =
bootloader,
> > providing a somewhat universal solution regardless of operating =
system
being
> > used. The module developed 'setfsb.mod' I presume must exist on a =
Linux
> > partition.
> >
> > For non Linux users, it is possible to load the grub2 package and
modules on
> > an ntfs filesystem? If so, is there some easy to follow instructions =
on
how
> > to go about doing that?
>=20
> Hi,
>=20
> Note that if you combine GRUB with GPLv2-only code, the resulting =
binaries
> aren't legally distributable.  If the copyright holders of this GPLv2 =
code
> did this on purpose to prevent GPLv3 programs from using it, there =
isn't
much
> that can be done.
>=20
> However, chances are they just didn't consider this situation, and =
it's
> probably no problem to them to have these files relicensed to
GPLv2-or-later.
>=20
> --
> Robert Millan



