Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CsLPM-0002ZJ-K2
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2005 08:34:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CsLMu-000215-Pz
	for grub-devel@gnu.org; Sat, 22 Jan 2005 08:32:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CsLMk-0001vK-R3
	for grub-devel@gnu.org; Sat, 22 Jan 2005 08:31:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CsLMh-0001pW-T1
	for grub-devel@gnu.org; Sat, 22 Jan 2005 08:31:47 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CsKtp-0007zo-Pg
	for grub-devel@gnu.org; Sat, 22 Jan 2005 08:01:58 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 6AEF4A344
	for <grub-devel@gnu.org>; Sat, 22 Jan 2005 14:01:56 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 10770-08 for <grub-devel@gnu.org>;
	Sat, 22 Jan 2005 14:01:55 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 554F9A2F8
	for <grub-devel@gnu.org>; Sat, 22 Jan 2005 14:01:55 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 09A60C047
	for <grub-devel@gnu.org>; Sat, 22 Jan 2005 14:01:55 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <D956D30E-6C42-11D9-9A0A-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 22 Jan 2005 13:01:43 +0000
In-Reply-To: <D956D30E-6C42-11D9-9A0A-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Sat, 22 Jan 2005 00:57:15 -0600")
Message-ID: <87fz0t7h3c.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: iterate return values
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
X-List-Received-Date: Sat, 22 Jan 2005 13:34:30 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> I'm having trouble seeing my Apple-partitioned disk with pc.mod
> loaded. The trouble seems to be a misunderstanding about how iterate
> methods should return.
>
> When a hook is passed to grub_partition_iterate, it is applied to
>  partmap->iterate. However, the partition map's iterate functions can
> return non-zero in case of error (such as "not a PC partition
> map"). Non-zero is then propagated back to grub_partition_map_iterate,
> and the iteration stops. In that case we should clearly keep going to
> try another partition map type.

Right.  Normally iterate functions in GRUB return 1 when the iteration
should stop.  For the iterate function of partition maps this is not
the case, but this is how grub_partition_iterate tries to work.  You
can even see the return type of grub_err_t is directory returned as
int, this is a bug.

> However, the other case is that the hook itself returned non-zero,
> indicating it wishes to stop the iteration. As far as I can see there
> is no way to distinguish this from the above case. Or are there
> actually any hooks that want to stop iteration? If not, the test in
> grub_partition_map_iterate can go. (But that doesn't seem to fix my
> problem either... sigh.)

Right.  I think grub_partition_iterate and the iterate functions for
the partition maps should be changed so they work like an iterate
function and return 0 or 1, the value returned by the hook.

I think it would be easier to add a function to the partition maps to
test if the disk has this kind of partition map.  This will make
things a lot easier and cleaner.

What do you think?

Thanks,
Marco



