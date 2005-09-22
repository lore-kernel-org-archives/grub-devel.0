Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EIVpI-0007gs-6y
	for mharc-grub-devel@gnu.org; Thu, 22 Sep 2005 14:29:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EIVoz-0007ac-6w
	for grub-devel@gnu.org; Thu, 22 Sep 2005 14:29:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EIVos-0007Wn-9T
	for grub-devel@gnu.org; Thu, 22 Sep 2005 14:29:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EIVor-0007Pk-UF
	for grub-devel@gnu.org; Thu, 22 Sep 2005 14:29:18 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EIVcW-0000vH-Mj
	for grub-devel@gnu.org; Thu, 22 Sep 2005 14:16:33 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 4058F8AD6
	for <grub-devel@gnu.org>; Thu, 22 Sep 2005 20:16:31 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 31579-10 for <grub-devel@gnu.org>;
	Thu, 22 Sep 2005 20:16:25 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id D6C158995
	for <grub-devel@gnu.org>; Thu, 22 Sep 2005 20:16:24 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 8CF19C045
	for <grub-devel@gnu.org>; Thu, 22 Sep 2005 20:16:24 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050921231005.4190.qmail@web35308.mail.mud.yahoo.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 22 Sep 2005 20:16:24 +0200
In-Reply-To: <20050921231005.4190.qmail@web35308.mail.mud.yahoo.com> (Ruslan
	Nikolaev's message of "Wed, 21 Sep 2005 16:10:05 -0700 (PDT)")
Message-ID: <874q8d2cjr.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: 2Marco Gerards (new)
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
X-List-Received-Date: Thu, 22 Sep 2005 18:29:34 -0000

Ruslan Nikolaev <nruslan_devel@yahoo.com> writes:

Hi Ruslan,

> Because it requires to build 32-bit file. As I said before this patch
> will work even the OS can't load 32-bit executables at all. I'm not
> sure about compiling it as a 64-bit file because it generates another
> code; moreover x86_64 accepts regparam=6. Perhaps it would detect
> bug... but who knows?

Well, right.  If we can't test it, we should just assume the worst
case scenario.  That means we should assume the bug is there if we can
not test for it.

I can make this change and will commit my patch tomorrow.  Any further
improvements from that point on are more than welcome.  For me it is
just important that CVS works because I have some GRUB 2 trees here
that I want to test and all don't compile so it is making progress
from my side slow...

>> ...  But I am not sure if we want a 64 bits multiboot and what is
>> involved with changing multiboot that way. I leave that to Okuji.
>  
> I can't understand what you mean. If it is support for ELF64 multiboot
> then it already presents in GRUB (see multiboot.c file).  If it is
> ELF64 multiboot & switching to 64-bit mode then it is MISTAKE because
> it requires enabling paging and it's not clear at all.  If it is
> 64-bit version of GRUB utilities then my patch already provides it

What I mean is that multiboot is a standard.  I think we can not
modify GRUB without modifying the standard.  But perhaps I am just
mistaken because I do not know enough about the subject.

--
Marco



