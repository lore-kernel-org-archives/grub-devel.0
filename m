Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CE2fR-0001cE-LZ
	for mharc-grub-devel@gnu.org; Sun, 03 Oct 2004 05:28:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CE2fP-0001c2-Iy
	for grub-devel@gnu.org; Sun, 03 Oct 2004 05:28:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CE2fP-0001bq-A9
	for grub-devel@gnu.org; Sun, 03 Oct 2004 05:28:31 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CE2fP-0001bn-4A
	for grub-devel@gnu.org; Sun, 03 Oct 2004 05:28:31 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CE2Yn-0007Tu-F0
	for grub-devel@gnu.org; Sun, 03 Oct 2004 05:21:41 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 06ACA8D1D
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 11:21:41 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 15432-01 for <grub-devel@gnu.org>;
	Sun,  3 Oct 2004 11:21:39 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 4EE9F8C85
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 11:21:39 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 19FF1C045
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 11:21:39 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <Pine.LNX.4.44.0410012051570.11723-100000@localhost.localdomain>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 03 Oct 2004 09:21:51 +0000
In-Reply-To: <Pine.LNX.4.44.0410012051570.11723-100000@localhost.localdomain>
	(Hollis
	Blanchard's message of "Fri, 1 Oct 2004 20:59:12 -0500 (CDT)")
Message-ID: <87oejkf974.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] support SCSI disks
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
X-List-Received-Date: Sun, 03 Oct 2004 09:28:31 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> This patch allows grub2 to find SCSI disks. Please apply.
>
> 2004-10-01	Hollis Blanchard	<hollis@penguinppc.org>
>
> 	* disk/powerpc/ieee1275/ofdisk.c (grub_ofdisk_iterate):
> 	call grub_children_iterate for device nodes of type `scsi'.
> 	(grub_ofdisk_open): remove manual device alias resolution.
> 	Fix memory leak when device cannot be opened.
> 	Fix error checking after grub_ieee1275_get_property.
> 	* include/grub/powerpc/ieee1275/ieee1275.h 
> 	(grub_children_iterate): new prototype.
> 	* kern/powerpc/ieee1275/openfw.c (grub_children_iterate):
> 	new function.


Isn't it possible to make this a bit more generic?  So not iterating
over only scsi but also over `ide' when it is available, for example?
That way it is more likely the code will work on other machines as
well.

Or is this idea just silly?

Thanks,
Marco



