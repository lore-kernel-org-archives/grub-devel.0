Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7FWU-0000LB-Qc
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 11:47:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7FWT-0000L4-Mc
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:47:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7FWS-0000Ke-QU
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:47:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7FWS-0000KU-Ml
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:47:12 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7FQl-0006uU-V3
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:41:20 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id C8EDB97CB
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:34:10 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 06210-08 for <grub-devel@gnu.org>;
	Tue, 14 Sep 2004 17:34:08 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id DDF78979F
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:34:08 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 99241C048
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:34:08 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <0DAD4FE3-05EC-11D9-8F77-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 14 Sep 2004 15:34:10 +0000
In-Reply-To: <0DAD4FE3-05EC-11D9-8F77-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Mon, 13 Sep 2004 20:18:58 -0500")
Message-ID: <87y8jcq2z1.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] fix grub_ofconsole_cls on Old World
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
X-List-Received-Date: Tue, 14 Sep 2004 15:47:14 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Echoing ^L to the console unfortunately doesn't seem to clear the
> screen on my Old World system. This works around that using the "clear
> screen" ANSI code, followed by gotoxy(0,0).
>
> I also needed to correct a bug in grub_ofconsole_gotoxy before that
> would work. ANSI rows/columns are 1-based, so gotoxy(0, 0) should go
> to ANSI row 1 column 1.

Right.  I will apply this.

> 	(grub_ofconsole_cls): instead of ^L, use an ANSI escape sequence and
> 	grub_gotoxy(0,0) manually.

What I did is correct according to IEEE 1275, IIRC.  I assume you are
using a terminal emulator that connects to your mac using a serial
line.  So in this case we are fixing GRUB to behave like what your
terminal emulator expects, instead of the ANSI subset used by IEEE
1275.  Am I correct?

It would be better to have something like a simple termcap database in
GRUB.  It could be very simple, I think.  If it is not easy to
implement this using simple termcaps, for example when it is not
possible to move the cursor directly and only relatively (I can think
of the possibility such terminal exists) we should work with modules.

In that case you will have a module called `ansi.mod' which has all
the functions required for a terminal.  And a special function should
exist so the termcap plugin can call the putchar function for a
specific driver.

Having such generic system is important I think.  It avoids doing
double work and there are a lot of terminals around.  for example the
ANSI subset IEE1275 uses, VT100 (for serial lines) and I am sure we
will encounter more.

This is on my todo list already.  I will work on this when I will
port the serial driver from GRUB.

Is this idea I have crazy and is there another way to do this?

Thanks,
Marco



