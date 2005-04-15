Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DMXck-0003ma-Lj
	for mharc-grub-devel@gnu.org; Fri, 15 Apr 2005 16:41:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DMXcf-0003lV-T4
	for grub-devel@gnu.org; Fri, 15 Apr 2005 16:41:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DMXcc-0003jJ-9t
	for grub-devel@gnu.org; Fri, 15 Apr 2005 16:41:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DMXca-0003fF-R9
	for grub-devel@gnu.org; Fri, 15 Apr 2005 16:41:00 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DMXUo-0008E7-8I
	for grub-devel@gnu.org; Fri, 15 Apr 2005 16:32:58 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id A931290CB
	for <grub-devel@gnu.org>; Fri, 15 Apr 2005 22:30:45 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 26636-10 for <grub-devel@gnu.org>;
	Fri, 15 Apr 2005 22:30:40 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 1154A9CD9
	for <grub-devel@gnu.org>; Fri, 15 Apr 2005 22:24:34 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id CAD55C045
	for <grub-devel@gnu.org>; Fri, 15 Apr 2005 22:24:33 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050414023823.GA24293@miracle>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 15 Apr 2005 22:24:35 +0200
In-Reply-To: <20050414023823.GA24293@miracle> (Hollis Blanchard's message of
	"Wed, 13 Apr 2005 21:38:23 -0500")
Message-ID: <87br8fkcu4.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [patch] set prefix on PPC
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
X-List-Received-Date: Fri, 15 Apr 2005 20:41:07 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Marco, I believe I addressed all your comments in my mail on 23 Feb
> 2005. I have implemented your suggestions, with the exception of
> checking the device node property lengths, as this requires modifying
> many callers elsewhere in the code.
>
> I will commit this in a couple days if I don't hear any complaints.

There is a problem with the patch, so please don't.  When booting on
the pegasosII I see the following problem:

grub> set
prefix=(/pci@80000000/ide@C,1/disk@0,0,3)

That is when I am booting using `boot hd:4 grub)'.

The prefix contains an OF device name which will not work in GRUB,
mainly because of the comma's.  Would it be possible to lookup the OF
path in /aliases and set the prefix to the alias?  That will be
something that will work and is more user friendly I think.

Another thing we could do, but which is a bit more ugly, is creating
an alias.  I am not sure if it is possible to create an OF alias from
GRUB, but I assume it will be.

Shouldn't the prefix end with a `/' like you mentioned in one of your
other emails.  So in this case:

prefix=(/pci@80000000/ide@C,1/disk@0,0,3)/


Thanks,
Marco



