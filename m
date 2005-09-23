Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EIo4u-0005Z7-Ny
	for mharc-grub-devel@gnu.org; Fri, 23 Sep 2005 09:59:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EIo4m-0005Wl-TX
	for grub-devel@gnu.org; Fri, 23 Sep 2005 09:58:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EIo4h-0005UZ-S0
	for grub-devel@gnu.org; Fri, 23 Sep 2005 09:58:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EIo4h-00053r-CB
	for grub-devel@gnu.org; Fri, 23 Sep 2005 09:58:51 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EInsp-0004p2-BZ
	for grub-devel@gnu.org; Fri, 23 Sep 2005 09:46:35 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 1E14288F7
	for <grub-devel@gnu.org>; Fri, 23 Sep 2005 15:46:26 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 04177-10 for <grub-devel@gnu.org>;
	Fri, 23 Sep 2005 15:46:25 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 57D458668
	for <grub-devel@gnu.org>; Fri, 23 Sep 2005 15:46:25 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 0A0E1C045
	for <grub-devel@gnu.org>; Fri, 23 Sep 2005 15:46:25 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050922224335.39699.qmail@web35308.mail.mud.yahoo.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 23 Sep 2005 15:46:25 +0200
In-Reply-To: <20050922224335.39699.qmail@web35308.mail.mud.yahoo.com> (Ruslan
	Nikolaev's message of "Thu, 22 Sep 2005 15:43:35 -0700 (PDT)")
Message-ID: <87k6h7dhhq.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: 2Marco Gerards (important info)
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
X-List-Received-Date: Fri, 23 Sep 2005 13:59:00 -0000

Ruslan Nikolaev <nruslan_devel@yahoo.com> writes:

> Just want to inform you about other problems.
>  
> Please note that all other testings (expect for OBJCOPY) during
> configure _MUST_ BE DONE in 64-bit mode compiling. Otherwise I had
> problems with Linux w/o 32-bit support (there are problems with
> building because I haven't 32-bit libraries and so on).
>  
> OBJCOPY test can be done in 32-bit mode compiling. Otherwise i386 test
> will fail. There is no problems. It compiles properly in 32-bit mode
> even if you haven't 32-bit libraries.
>  
> FOR MORE INFO SEE MY PATCH. IT OVERRIDES CC and keep original value in
> CC_ARCH (for building utilities as 64-bit files) !!!!!!! AFTER ALL
> TESTINGS EXPECT "OBJCOPY test".

Most tests just test if it compiles.  AFAIK only the REGPARAM_BUG test
checks if it runs.  We can test for that.  But this is a bug not just
related to the AMD64, it is also the case when cross-compiling, I
think?  So this bug already exists, this is just one scenario that
triggers this bug, right?

> !!!!! It's really too hard to make patch without saving and restoring
> CC and LD because you also need to make configure tests for x86_64
> separately and more routine works.  That is why my patch just
> overrides settings and then restores settings for building utilities.

I am not sure about that yet.

I will check in my patch later this evening.  After that I will have a
look at the REGPARAM issue.  I will try to test if it will build on a
system without 32 bits libraries installed.

--
Marco



