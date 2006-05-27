Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fjuql-00061n-NG
	for mharc-grub-devel@gnu.org; Sat, 27 May 2006 05:12:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fjuqk-00061B-0c
	for grub-devel@gnu.org; Sat, 27 May 2006 05:12:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fjuqi-00060r-TD
	for grub-devel@gnu.org; Sat, 27 May 2006 05:12:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fjuqi-00060o-QR
	for grub-devel@gnu.org; Sat, 27 May 2006 05:12:44 -0400
Received: from [212.27.42.29] (helo=smtp3-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fjuvn-0002F3-P7
	for grub-devel@gnu.org; Sat, 27 May 2006 05:17:59 -0400
Received: from yoda (std93-4-82-229-216-106.fbx.proxad.net [82.229.216.106])
	by smtp3-g19.free.fr (Postfix) with ESMTP id 25BC9489E9
	for <grub-devel@gnu.org>; Sat, 27 May 2006 11:12:42 +0200 (CEST)
From: =?iso-8859-1?Q?Eric_Salom=E9?= <esalome@ctx.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Sat, 27 May 2006 11:12:42 +0200
Message-ID: <001d01c6816d$b59929d0$0b00a8c0@yoda>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.2627
In-Reply-To: <20060526155713.GA12992@coresystems.de>
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.2869
Importance: Normal
Subject: RE : Roboot's BOF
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
X-List-Received-Date: Sat, 27 May 2006 09:12:46 -0000

> > Let's call it "Roboot".
>=20
> Something very similar exists already. Its called OpenBIOS. See
> www.openbios.org for more details.
>=20
> Stefan

I've glanced over the Internet looking for OpenBIOS and other software.=20
I've found an OpenBIOS version 1.1 that fullfills well its goals.=20
(Can't open www.openbios.org on my PC :-( so I don't know what's new).

Using Forth at boot time isn't a fresh new idea, but I believe (as you
do) it's a very good one.

As a start, I thought it might be interesting to have a Forth engine
make use of the Grub 2's commands.=20
Let's say it can be thought of as a script helper for situations that
won't be handled by the scripting language of Grub 2.

Well, it's done.

But there is more than that. In fact my belief is there is a life before
booting OS, and a life after the OS gives up (on user=92s request or =
when
it can=92t go on any more (windows=92 blue screen)). A life full of many
things to do:
-         boot an (other) OS
-         connect to the net to request for Roboot=92s Web assistance
-         partition disks and other flavours
-         examine current configuration, diagnostic misfits
-         add a new OS in the PC=20
-         advertise central server of boot events
-         look for email incoming and decide not to boot if there=92s
nothing new
-         have a calculator, play cards, etc.

You might be interested in ?=20

I don't know what Marco, Yoshinori and others would like to do for Grub
3 to X, so I just ask.

Even if it happens to be two different projects, I kind of believe one
will gain from the other.

_________________________________________
Eric Salom=E9 - Paris - France






