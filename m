Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CU0JC-0006KB-0W
	for mharc-grub-devel@gnu.org; Tue, 16 Nov 2004 05:11:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CU0J9-0006Js-9n
	for grub-devel@gnu.org; Tue, 16 Nov 2004 05:11:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CU0J8-0006Je-HV
	for grub-devel@gnu.org; Tue, 16 Nov 2004 05:11:30 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CU0J6-0006JY-FT
	for grub-devel@gnu.org; Tue, 16 Nov 2004 05:11:30 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CU09v-0004Km-8y
	for grub-devel@gnu.org; Tue, 16 Nov 2004 05:01:59 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 3FF709057
	for <grub-devel@gnu.org>; Tue, 16 Nov 2004 11:01:46 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 12423-01 for <grub-devel@gnu.org>;
	Tue, 16 Nov 2004 11:01:43 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id A7B85920D
	for <grub-devel@gnu.org>; Tue, 16 Nov 2004 11:01:43 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 6A43DC045
	for <grub-devel@gnu.org>; Tue, 16 Nov 2004 11:01:43 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20041116045636.GA3896@miracle>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 16 Nov 2004 10:01:44 +0000
In-Reply-To: <20041116045636.GA3896@miracle> (Hollis Blanchard's message of
	"Mon, 15 Nov 2004 22:56:36 -0600")
Message-ID: <87k6sm9kon.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] setjmp/longjmp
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
X-List-Received-Date: Tue, 16 Nov 2004 10:11:31 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> I've implemented setjmp and longjmp for PowerPC. Annoyingly, because PPC
> still has no module support, files are compiled with -DGRUB_UTIL=1, and
> that causes include/grub/setjmp.h to redefine both functions. I guess
> that means we used to link in the libc setjmp/longjmp (which then failed
> miserably when one tried to run them).

Nice.  This evening I will try to fix that -DGRUB_UTIL thing and test
this code of yours.

>   * normal/powerpc/setjmp.S (grub_setjmp): New function.
>   (grub_longjmp): Likewise.

You can better say:

* normal/powerpc/setjmp.S: New file.

When you make a new file and you did not move old code there saying it
is a new file is sufficient.

> Index: conf/powerpc-ieee1275.rmk
...
> +	normal/powerpc/setjmp.S \

I don't see this change in your changelog entry.

Thanks,
Marco



