Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hl4Uy-0007Id-5j
	for mharc-grub-devel@gnu.org; Mon, 07 May 2007 10:47:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hl4Uw-0007Bf-Aq
	for grub-devel@gnu.org; Mon, 07 May 2007 10:47:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hl4Us-0006tD-3b
	for grub-devel@gnu.org; Mon, 07 May 2007 10:47:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hl4Ur-0006sH-S6
	for grub-devel@gnu.org; Mon, 07 May 2007 10:47:29 -0400
Received: from 245.red-80-24-127.staticip.rima-tde.net ([80.24.127.245]
	helo=manazas.ensanjose.net) by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <adrian15@raulete.net>) id 1Hl4Nr-00023R-9j
	for grub-devel@gnu.org; Mon, 07 May 2007 10:40:16 -0400
Received: from localhost (manazas.ensanjose.net [127.0.0.1])
	by manazas.ensanjose.net (Postfix) with ESMTP id 243DED4551
	for <grub-devel@gnu.org>; Mon,  7 May 2007 16:39:59 +0200 (CEST)
Received: from manazas.ensanjose.net ([127.0.0.1])
	by localhost (manazas.ensanjose.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 05878-01 for <grub-devel@gnu.org>;
	Mon, 7 May 2007 16:39:59 +0200 (CEST)
Received: by manazas.ensanjose.net (Postfix, from userid 33)
	id F2739D4568; Mon,  7 May 2007 16:39:58 +0200 (CEST)
Received: from 193.144.12.226 (SquirrelMail authenticated user adrian15)
	by correo.ensanjose.net with HTTP;
	Mon, 7 May 2007 16:39:58 +0200 (CEST)
Message-ID: <46859.193.144.12.226.1178548798.squirrel@correo.ensanjose.net>
In-Reply-To: <200705061558.l46Fw22b030347@correoredir01.dinaserver.com>
References: <200705061558.l46Fw22b030347@correoredir01.dinaserver.com>
Date: Mon, 7 May 2007 16:39:58 +0200 (CEST)
From: "adrian15" <adrian15@raulete.net>
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.4
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3 (Normal)
Importance: Normal
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: Linux 2.4-2.6
Subject: Re: pretty colors in gfxterm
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
X-List-Received-Date: Mon, 07 May 2007 14:47:34 -0000

> Ah yes, I forgot to mention we're planning a big migration :-).  Here a=
re
> the
> details:
>
>   http://wiki.debian.org/GrubTransition
>
> --
> Robert Millan

>
>CDROM support. Not really important since Debian isn't using GRUB for CD
>boot atm, but it might be an interesting option for lenny.
>
>    * 64-bit detection on x86: needed for multi-arch DVDs.

  In my opinnion Grub2 should be also used for cd boot. To boot from cd I
mean. This will make Grub2 the live cd standard boot loader and would
led us to find more bugs that only the ones that appear when you boot
from a hard disk.

  As long as I know Grub2 boot from a cd is not being developed yet (see
http://lists.gnu.org/archive/html/grub-devel/2007-04/msg00053.html )

  We will have to wait for it or code it. :)

adrian15


