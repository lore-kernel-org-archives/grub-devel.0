Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C43sh-0002md-SQ
	for mharc-grub-devel@gnu.org; Sun, 05 Sep 2004 16:44:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C43sf-0002mY-Qk
	for grub-devel@gnu.org; Sun, 05 Sep 2004 16:44:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C43sd-0002mL-9y
	for grub-devel@gnu.org; Sun, 05 Sep 2004 16:44:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C43sd-0002mI-7K
	for grub-devel@gnu.org; Sun, 05 Sep 2004 16:44:55 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C43nJ-0006Mi-5l
	for grub-devel@gnu.org; Sun, 05 Sep 2004 16:39:25 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 2807A9AB7
	for <grub-devel@gnu.org>; Sun,  5 Sep 2004 22:39:24 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 25733-01 for <grub-devel@gnu.org>;
	Sun,  5 Sep 2004 22:39:22 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 1D42B9AB1
	for <grub-devel@gnu.org>; Sun,  5 Sep 2004 22:39:22 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id CD859C048
	for <grub-devel@gnu.org>; Sun,  5 Sep 2004 22:39:21 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org>
	<87acwafjfc.fsf@marco.marco-g.com>
	<A329F3C8-FD5F-11D8-9CDE-000A95A0560C@penguinppc.org>
	<87k6v9xdu4.fsf@marco.marco-g.com>
	<A1A36924-FF74-11D8-A573-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 05 Sep 2004 20:39:24 +0000
In-Reply-To: <A1A36924-FF74-11D8-A573-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Sun, 5 Sep 2004 14:49:00 -0500")
Message-ID: <87n004wiv7.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Open Firmware: claiming and mapping memory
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
X-List-Received-Date: Sun, 05 Sep 2004 20:44:58 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Ah. The trouble may be that there are two "claim" words. One is
> generic, and one is a method of of the MMU package. I suspect the
> MMU's claim will both reserve and map the region requested. I'll try
> this out later, or maybe tomorrow...

Perhaps I mixed up those two.  But because the current code works for
me, that means claim does map the memory.

I just assumed that was the expected behavior.

Thanks,
Marco



