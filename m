Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C3tRQ-0006YJ-9C
	for mharc-grub-devel@gnu.org; Sun, 05 Sep 2004 05:36:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C3tRO-0006YE-Pj
	for grub-devel@gnu.org; Sun, 05 Sep 2004 05:36:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C3tRO-0006Y2-95
	for grub-devel@gnu.org; Sun, 05 Sep 2004 05:36:06 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C3tRO-0006Xz-2M
	for grub-devel@gnu.org; Sun, 05 Sep 2004 05:36:06 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C3tLv-0004dF-2e
	for grub-devel@gnu.org; Sun, 05 Sep 2004 05:30:27 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id A031A8F88
	for <grub-devel@gnu.org>; Sun,  5 Sep 2004 11:30:26 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 32170-04 for <grub-devel@gnu.org>;
	Sun,  5 Sep 2004 11:30:24 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id BD7DB8F39
	for <grub-devel@gnu.org>; Sun,  5 Sep 2004 11:30:24 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 80532C046
	for <grub-devel@gnu.org>; Sun,  5 Sep 2004 11:30:24 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <5E93E1B4-FBD5-11D8-806D-000A95A0560C@penguinppc.org>
	<87acwafjfc.fsf@marco.marco-g.com>
	<A329F3C8-FD5F-11D8-9CDE-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 05 Sep 2004 09:30:27 +0000
In-Reply-To: <A329F3C8-FD5F-11D8-9CDE-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Thu, 2 Sep 2004 23:13:40 -0500")
Message-ID: <87k6v9xdu4.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Open Firmware: search devalias children for disks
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
X-List-Received-Date: Sun, 05 Sep 2004 09:36:07 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Sep 1, 2004, at 4:05 AM, Marco Gerards wrote:
>>
>> Absolutely!  Have you tested the linux loader, BTW?
>
> I'm pleased to report that I just got Linux 2.6 booted via grub2 on
> Old World Macintosh. I was having trouble with a 2.2.19 kernel before
> that (yes, I haven't touched this box in that long), but 2.6 did the
> trick. :D

Nice!  Congrats!

I am not sure if I was able to boot linux 2.2.  I think I have not
tried.

Perhaps the problem is that not all the claimed memory other than that
of the loader is released.

> I removed the BAT mappings from cmain.c and instead used OF's "map"
> method to map in the kernel. Strangely enough, "claim" does not create
> mappings (this is explicitly stated in IEEE1275). Avoiding BATs may
> not be necessary at the moment, but it's worth pointing out that
> POWER4 and POWER5 chips lack BAT translation registers...

Ok.  Johan's code already contained the BAT mappings.  I am not even
sure what they do.  If you can replace them and things keep working it
is fine for me.  I hope Johan can comment on this.

> FYI, the linux loader didn't need any modifications other than adding
> a "map" call-method in addition to the current "claim".

Perhaps it would be better to change claim so it checks for a buggy
claim.  What do you think about that?

Thanks,
Marco



