Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1ClS2E-0002LZ-JT
	for mharc-grub-devel@gnu.org; Mon, 03 Jan 2005 08:14:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1ClS2B-0002Jz-I1
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:14:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1ClS29-0002Ii-9v
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:14:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1ClS29-0002IY-6e
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:14:05 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ClRqv-00059N-2p
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:02:29 -0500
Received: from vscan-ca.han.nl (mars.han.nl [145.74.129.116])
	by mail-cn.han.nl (Postfix) with ESMTP id 81EF08D21
	for <grub-devel@gnu.org>; Mon,  3 Jan 2005 13:54:30 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.51])
	by vscan-ca.han.nl (mars.han.nl [145.74.129.116]) (amavisd-new,
	port 10024) with LMTP id 17410-01-90 for <grub-devel@gnu.org>;
	Mon,  3 Jan 2005 13:54:27 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 9E9698CF5
	for <grub-devel@gnu.org>; Mon,  3 Jan 2005 13:54:27 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 607D4C050
	for <grub-devel@gnu.org>; Mon,  3 Jan 2005 13:54:27 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050102190204.GA27325@miracle> <87ekh3r17y.fsf@marco.marco-g.com>
	<F584CEB0-5D0C-11D9-96F9-000A95A0560C@penguinppc.org>
	<87acrrqwka.fsf@marco.marco-g.com>
	<11631365-5D32-11D9-96F9-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 03 Jan 2005 12:53:56 +0000
In-Reply-To: <11631365-5D32-11D9-96F9-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Sun, 2 Jan 2005 20:49:20 -0600")
Message-ID: <87mzvq7jx7.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-ca.han.nl
Subject: Re: Pentium II boot failure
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
X-List-Received-Date: Mon, 03 Jan 2005 13:14:08 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> I pulled a Pentium II out of the closet for testing, but unfortunately
> even stock CVS failed to boot to the GRUB prompt. I did a build, then
> 	./grub-mkimage -d . -o image *.mod
> 	dd if=image of=/dev/fd0
> 	reboot
> That should work, right? This system just hangs with nothing on the
> screen except for the last BIOS messages, and the floppy light goes
> off. The same thing happens when I use kernel.img without adding
> modules.

This sounds like a problem Vincent has.  Anyway, it does not matter
that much.  At least it compiles, I can test if it also works.

Thanks,
Marco



