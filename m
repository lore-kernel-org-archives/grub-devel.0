Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BjklW-0006lm-Pp
	for mharc-grub-devel@gnu.org; Sun, 11 Jul 2004 16:17:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BjklV-0006lV-B8
	for grub-devel@gnu.org; Sun, 11 Jul 2004 16:17:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BjklT-0006lC-QY
	for grub-devel@gnu.org; Sun, 11 Jul 2004 16:17:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BjklT-0006l9-O7
	for grub-devel@gnu.org; Sun, 11 Jul 2004 16:17:35 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Bjkhj-00033o-Lu
	for grub-devel@gnu.org; Sun, 11 Jul 2004 16:13:43 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 39A7B8B70
	for <grub-devel@gnu.org>; Sun, 11 Jul 2004 22:13:43 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 21862-08 for <grub-devel@gnu.org>;
	Sun, 11 Jul 2004 22:13:41 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 4AF2E8C56
	for <grub-devel@gnu.org>; Sun, 11 Jul 2004 22:13:41 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 38AD1C048
	for <grub-devel@gnu.org>; Sun, 11 Jul 2004 21:13:41 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87vfgyjzp4.fsf@yahoo.it> <871xjmmb81.fsf@marco.marco-g.com>
	<87pt75o4r4.fsf@yahoo.it>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 11 Jul 2004 22:13:53 +0200
In-Reply-To: <87pt75o4r4.fsf@yahoo.it> (Maurizio Boriani's message of "Fri,
	09 Jul 2004 12:26:55 +0200")
Message-ID: <87zn66qp32.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: PPC porting status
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
X-List-Received-Date: Sun, 11 Jul 2004 20:17:37 -0000

Maurizio Boriani <baux@member.fsf.org> writes:

>     Marco> So feel free to pick a task or suggestion something
>     Marco> yourself.  What will help me the most is the module loading
>     Marco> support because I will not do that in short term.  But
>     Marco> whatever you do, please tell us before you start and keep
>     Marco> us informed about the progress.
>
> ok :) I'd like to have a look to linux loader and when it'll work 
> (if I'll be able to do so :) ) try to use for booting a little dummy kernel and 
> dummy modules for chailoader development.

The load I wrote was for PUPA.  I just thrown it in the CVS checkout
of GRUB 2 I have here.  It appears to work fine.  It loads linux and
shows an error about passing init= to the kernel.

That seems fine because I don't set up arguments and the incorrect
root partition is used.  So it seems the linux loader does not have
the bug that it had before.

I think I can better work on linux loading myself because it seems to
work now (for unknown reasons, I guess because of some other bugfixes)
and it is almost finished.  I hope you don't mind and the other tasks
were clear to you so you can focus on another part of the port.

thanks,
Marco



