Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1BJegt-00077D-SJ
	for mharc-grub-devel@gnu.org; Fri, 30 Apr 2004 16:32:59 -0400
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1BJegn-0006zx-Np
	for grub-devel@gnu.org; Fri, 30 Apr 2004 16:32:53 -0400
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1BJegG-0006YY-O6
	for grub-devel@gnu.org; Fri, 30 Apr 2004 16:32:51 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1BJegG-0006YF-EN
	for grub-devel@gnu.org; Fri, 30 Apr 2004 16:32:20 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id F1FF0832E
	for <grub-devel@gnu.org>; Fri, 30 Apr 2004 22:32:19 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 03321-07 for <grub-devel@gnu.org>;
	Fri, 30 Apr 2004 22:32:18 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 7D08E80E0
	for <grub-devel@gnu.org>; Fri, 30 Apr 2004 22:32:18 +0200 (CEST)
Received: from marco.marco-g.com (81.94.174.79.friaco.nl [81.94.174.79])
	by mail1.han.nl (Postfix) with ESMTP id 220AEC046
	for <grub-devel@gnu.org>; Fri, 30 Apr 2004 22:32:16 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87fzal46qt.wl@pc-jeroen.dekkers.cx>
	<87d65p44h2.wl@pc-jeroen.dekkers.cx>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 30 Apr 2004 22:34:12 +0200
In-Reply-To: <87d65p44h2.wl@pc-jeroen.dekkers.cx> (Jeroen Dekkers's message
	of "Fri, 30 Apr 2004 22:04:41 +0200")
Message-ID: <8765bh9pdn.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: PPC compiles fixes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 30 Apr 2004 20:32:55 -0000

Jeroen Dekkers <jeroen@dekkers.cx> writes:

> At Fri, 30 Apr 2004 21:15:38 +0200,
> Jeroen Dekkers wrote:
>  is a patch that should make the PPC port of GRUB 2 compile.
>> I made these changes on an iBook from someone else and since I don't
>> have PPC hardware I can't test it further.  I hope Marco can test it.
> <SNIP>
>
> Marco wanted a changelog entry, so here it is:

That is the normal procedure.  You know patches won't be committed
without changelog entry, and I do not have the time to write them for
everyone.

I've tested the patch and it works correctly.  Thanks for your
contribution.

Feel free to commit the patch.

Thanks,
Marco



