Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQKIA-0000Ru-JU
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 07:01:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQKI8-0000Rl-8i
	for grub-devel@gnu.org; Tue, 05 Aug 2008 07:01:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQKI5-0000RZ-F8
	for grub-devel@gnu.org; Tue, 05 Aug 2008 07:01:22 -0400
Received: from [199.232.76.173] (port=52573 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQKI5-0000RW-8h
	for grub-devel@gnu.org; Tue, 05 Aug 2008 07:01:21 -0400
Received: from smtp-vbr8.xs4all.nl ([194.109.24.28]:4702)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KQKI4-0004ck-Qf
	for grub-devel@gnu.org; Tue, 05 Aug 2008 07:01:21 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.8/8.13.8) with ESMTP id m75B1Jca092151
	for <grub-devel@gnu.org>; Tue, 5 Aug 2008 13:01:20 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <7B9B6F61B189D94CA8CEE58A449BF3A903338727@de01ex02.GLOBAL.JHCN.NET>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 05 Aug 2008 13:03:57 +0200
In-Reply-To: <7B9B6F61B189D94CA8CEE58A449BF3A903338727@de01ex02.GLOBAL.JHCN.NET>
	(Lampersperger Andreas's message of "Mon, 7 Jul 2008 09:46:58 +0200")
Message-ID: <874p5zg1uq.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] Test for files with ls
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
X-List-Received-Date: Tue, 05 Aug 2008 11:01:25 -0000

Hi,

Lampersperger Andreas <lampersperger.andreas@heidenhain.de> writes:

> I have there a small patch to commands/ls.c, whichs makes the
> ls-command return an error for non existing fils (as the bash ls
> command).
>
> With this patch, one can have in the grub.cfg files statements like:
>
> if ls /boot/grub/grub.cfg.gfx ; then
>     source /boot/grub/grub.cfg.gfx
> fi
>
> I would be glad if you accept the patch or give me comments to improve
> the patch.

It would be better to add a "test" command.  I have one sitting on my
harddisk, waiting for me to finish it... :-/

--
Marco



