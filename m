Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKuoT-0007xN-Oh
	for mharc-grub-devel@gnu.org; Mon, 21 Jul 2008 08:48:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKuoS-0007vn-3d
	for grub-devel@gnu.org; Mon, 21 Jul 2008 08:48:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKuoQ-0007u3-BD
	for grub-devel@gnu.org; Mon, 21 Jul 2008 08:48:23 -0400
Received: from [199.232.76.173] (port=49128 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKuoQ-0007ty-8E
	for grub-devel@gnu.org; Mon, 21 Jul 2008 08:48:22 -0400
Received: from smtp-vbr8.xs4all.nl ([194.109.24.28]:1245)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KKuoP-0000bN-RC
	for grub-devel@gnu.org; Mon, 21 Jul 2008 08:48:22 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.8/8.13.8) with ESMTP id m6LCmHn0097963
	for <grub-devel@gnu.org>; Mon, 21 Jul 2008 14:48:18 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080703001716.13881.1754.stgit@dv.roinet.com>
	<87lk0i6cxo.fsf@xs4all.nl> <1215118211.2734.8.camel@dv>
	<871w2927ia.fsf@xs4all.nl>
	<20080704130732.xtvmz0baecc04wc8-cebfxv@webmail.spamcop.net>
	<87iqv0idwz.fsf@xs4all.nl> <1216585492.14762.9.camel@dv>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 21 Jul 2008 14:49:09 +0200
In-Reply-To: <1216585492.14762.9.camel@dv> (Pavel Roskin's message of "Sun, 20
	Jul 2008 16:24:52 -0400")
Message-ID: <87ej5n9zcq.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] Enable writing to ATA devices, fix several bugs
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
X-List-Received-Date: Mon, 21 Jul 2008 12:48:24 -0000

Pavel Roskin <proski@gnu.org> writes:

> On Sun, 2008-07-20 at 20:55 +0200, Marco Gerards wrote:
>> Pavel Roskin <proski@gnu.org> writes:
>
>> > I know.  That's why I'll write it from specifications or maybe I'll
>> > take it from the GNU/Hurd code.
>> 
>> Taking it from Specifications will be better.
>> 
>> I think the ATA driver of GNU Mach comes from Linux 2.0 or so.  So
>> that won't change anything for us ;(.
>
> I don't think choosing consistent names could be interpreted as a
> copyright violation (except by companies like SCO, but then all bets are
> off).

No, you are right.  But it means that you have a look at the Linux ATA
code.  If you copy Linux names into our code, people could claim that
we looked at Linux and based our code on it.

> Anyway, if I ever have a chance to touch the GRUB ATA code again, I'll
> use FreeBSD as a reference.  Using specification is probably not the
> best idea because we need GRUB to work on the real life hardware, and we
> need to be prepared to handle known quirks in popular hardware.

We were talking about not looking at copyrighted code as a
reference...  But looking at FreeBSD would be better than looking at
Linux if we want to avoid possible copyright problems.

--
Marco




