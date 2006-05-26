Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Fjbsr-0006xI-J7
	for mharc-grub-devel@gnu.org; Fri, 26 May 2006 08:57:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Fjbsq-0006wk-Dr
	for grub-devel@gnu.org; Fri, 26 May 2006 08:57:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Fjbsp-0006wM-4V
	for grub-devel@gnu.org; Fri, 26 May 2006 08:57:40 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Fjbso-0006wJ-Ri
	for grub-devel@gnu.org; Fri, 26 May 2006 08:57:38 -0400
Received: from [212.27.42.27] (helo=smtp1-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Fjbxh-0006En-Th
	for grub-devel@gnu.org; Fri, 26 May 2006 09:02:42 -0400
Received: from yoda (std93-4-82-229-216-106.fbx.proxad.net [82.229.216.106])
	by smtp1-g19.free.fr (Postfix) with ESMTP id 6E6DC9A2FD
	for <grub-devel@gnu.org>; Fri, 26 May 2006 14:57:37 +0200 (CEST)
From: =?iso-8859-1?Q?Eric_Salom=E9?= <esalome@ctx.net>
To: <grub-devel@gnu.org>
Date: Fri, 26 May 2006 14:57:36 +0200
Message-ID: <000501c680c3$f6c4f9c0$0b00a8c0@yoda>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.2627
Importance: Normal
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.2869
Subject: Roboot's BOF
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
X-List-Received-Date: Fri, 26 May 2006 12:57:41 -0000

Roboot's birth of feather

Dear all,

I=92d like to talk about some ideas that came to me a few months ago =
when
I heard about Grub (legacy) and gave it a try on my PC (Linux +
Windows).
I thought (like others) Grub needed some enhancements and I see most of
them are already on their way with Grub 2.
Thoughts, ideas are like free software, they get better when shared, so
let=92s try this one :

Grub legacy=92s lack of scripting feature, but also a need for =
modularity,
expandability + a project I care for (and personal experience among
other things), mix that and it gets :=20
why not try Grub + Forth to see how it goes ?

Let=92s call it =93Roboot=94.

I=92ve spend some free time doing a =93thing that works for me=94 as a =
start.
Technically, It turns out as a boot loader (using Grub=92s stage1 =96
stage1.5) embedded with full ANSI Forth compiler/interpreter that calls
Grub=92s library routines to do keyboard/screen/disk input/output, etc.=20
Calling Grub=92s menu functions or any registered Grub C functions can =
be
mixed in Forth scripts to get powerful scripting features.=20
It computes 1 + 1 and it loads OS among other things.

Also works with underlying Linux OS on i386. And no, it doesn=92t
read/execute Fcode device drivers yet (if there is any sparc fan among
us).

All of current Grub 2 development sources will be useful to next
versions of =93Roboot=94 if any, including :
- better memory management
- modularity in supported input/output devices
- support for dynamic loading of C routines (Roboot already have Forth
modules dynamic loading)
- even scripting routines (though it won=92t be used the same)

I still had some spare time to see how it goes. So that I have a running
Grub 2 module, built on =93BigForth=94 by Bernd Paysan, that adds a =
Forth
engine to current version of Grub 2 development. It also runs on
grub-emu under i386-pc.
=09
I kind of believe that =93Roboot=94 tries might be useful to =
current/next
versions of Grub in some way. What=92s your opinion ?

Best Regards,

Eric Salom=E9 - Paris, France



