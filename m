Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CaGs2-0008U9-8E
	for mharc-grub-devel@gnu.org; Fri, 03 Dec 2004 12:05:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CaGrz-0008Rq-UJ
	for grub-devel@gnu.org; Fri, 03 Dec 2004 12:05:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CaGrz-0008R6-4v
	for grub-devel@gnu.org; Fri, 03 Dec 2004 12:05:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CaGry-0008Qu-Uo
	for grub-devel@gnu.org; Fri, 03 Dec 2004 12:05:23 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CaGi5-00056w-As
	for grub-devel@gnu.org; Fri, 03 Dec 2004 11:55:09 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP
	id DA255B072; Fri,  3 Dec 2004 17:14:39 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 29344-06; Fri,  3 Dec 2004 17:14:38 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 22619B024; Fri,  3 Dec 2004 17:14:38 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id C75DDC04A; Fri,  3 Dec 2004 17:14:37 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: Johan Rydberg <jrydberg@night.trouble.net>
References: <20041203053646.GA22463@miracle>
	<87mzwvlf4o.fsf@marco.marco-g.com> <87fz2ntrtc.fsf@night.trouble.net>
	<87acsvlb8y.fsf@marco.marco-g.com> <877jnztnx2.fsf@night.trouble.net>
	<87653jl86n.fsf@marco.marco-g.com> <87r7m7s70b.fsf@night.trouble.net>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 03 Dec 2004 16:13:29 +0000
In-Reply-To: <87r7m7s70b.fsf@night.trouble.net> (Johan Rydberg's message of
	"Fri, 03 Dec 2004 17:04:20 +0100")
Message-ID: <87wtvzjr6e.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [ppc patch] grub-mkimage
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
X-List-Received-Date: Fri, 03 Dec 2004 17:05:24 -0000

Johan Rydberg <jrydberg@night.trouble.net> writes:

> Marco Gerards <metgerards@student.han.nl> writes:
>
>> Isn't that impossible because GRUB has its own GOT?  I mean: GRUB has
>> to lookup all symbols itself, etc.  If I am wrong, I have no idea how
>> to do it.
>
> As I said to you off-line, the GOT-track might not be worth even
> exploring.  Instead, at least in my opinion, move the modules within
> the calling range of the "b" insn ; thus eliminating chances of
> overflows.

Right, but that is quite difficult.

grubof is loaded by open firmware.  The module is loaded to malloc'ed
memory which can be completely somewhere else.  But I will think about
how to get those in each other's reach.

Thanks,
Marco



