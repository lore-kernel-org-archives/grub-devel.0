Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J4mX0-0007va-Uv
	for mharc-grub-devel@gnu.org; Tue, 18 Dec 2007 19:11:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J4mWz-0007rt-6l
	for grub-devel@gnu.org; Tue, 18 Dec 2007 19:11:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J4mWy-0007q6-Ax
	for grub-devel@gnu.org; Tue, 18 Dec 2007 19:11:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J4mWy-0007pi-4N
	for grub-devel@gnu.org; Tue, 18 Dec 2007 19:11:24 -0500
Received: from mtiwmhc11.worldnet.att.net ([204.127.131.115])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hansolofalcon@worldnet.att.net>) id 1J4mWx-0005BO-KQ
	for grub-devel@gnu.org; Tue, 18 Dec 2007 19:11:23 -0500
Received: from who8 (h-67-101-30-88.nycmny83.dynamic.covad.net[67.101.30.88])
	by worldnet.att.net (mtiwmhc11) with SMTP
	id <2007121900112211100halfme>; Wed, 19 Dec 2007 00:11:23 +0000
From: "Gregg C Levine" <hansolofalcon@worldnet.att.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Tue, 18 Dec 2007 19:11:20 -0500
Message-ID: <006b01c841d3$b5e6dd10$6401a8c0@who8>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6822
Thread-Index: AchBo/SlyzPjhIzFTku3iQR8aqz/awALI/wg
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.3198
In-Reply-To: <476811A8.4010007@nic.fi>
Importance: Normal
X-detected-kernel: by monty-python.gnu.org: NetCache Data OnTap 5.x
Subject: RE: Switching to git?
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
X-List-Received-Date: Wed, 19 Dec 2007 00:11:25 -0000

Hello!
That comment about Cygwin is decidedly not true.

The collection is unstable as designed. It is an evolving collection of
ports based within reason on the same framework we have on Linux, and =
yes on
the BSD family. The big problem is what it's sitting on, and that's why =
it
is a moving target. The groups behind it are continuing to update and =
revise
the compatibility layer behind it.

I am afraid it will continue to be unstable as it continues to be =
evolving.

I should also add that the people behind my distribution do not like git
much either, however but they also include it. I've used it a few times. =
I
also do not like it much either.

I also have ambivalent feelings behind SVN and CVS.=20

Both have their good points and their bad points.=20

Bazaar and mercurial I am not at all fond of.=20
--
Gregg C Levine hansolofalcon@worldnet.att.net
"The Force will be with you always." Obi-Wan Kenobi
=A0=20


> -----Original Message-----
> From: grub-devel-bounces+hansolofalcon=3Dworldnet.att.net@gnu.org
[mailto:grub-devel-
> bounces+hansolofalcon=3Dworldnet.att.net@gnu.org] On Behalf Of Vesa
J=E4=E4skel=E4inen
> Sent: Tuesday, December 18, 2007 1:30 PM
> To: The development of GRUB 2
> Subject: Re: Switching to git?
>=20
> Otavio Salvador wrote:
> > "Yoshinori K. Okuji" <okuji@enbug.org> writes:
> >> Ok, now about the git. As TomC!E! pointed out, the lack of =
portability
is
> >> regression from CVS. If you think, for example, grub4dos is =
important,
why
> >> can you choose git?
> >
> > Agree on that too.
> >
> > It's not that bad[1] and users can use git with cygwin or via
git-cvspserver.
> >
> > 1. http://git.or.cz/gitwiki/WindowsInstall
>=20
> Just leave cygwin out of the box... thank you!
>=20
> cygwin is one of the worst pieces of software that just does not work
> correctly. In my point-of-view portability means that you can use
> software natively on some platform and it does not include installing
> emulators or such to run software (like cygwin, wine).



