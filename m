Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dt0aH-0002Jd-Mr
	for mharc-grub-devel@gnu.org; Thu, 14 Jul 2005 06:04:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dt0a5-00029O-6X
	for grub-devel@gnu.org; Thu, 14 Jul 2005 06:04:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dt0ZG-0001TL-Se
	for grub-devel@gnu.org; Thu, 14 Jul 2005 06:03:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dt0ZF-0001Be-1F
	for grub-devel@gnu.org; Thu, 14 Jul 2005 06:03:45 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dt0ZJ-0004bI-GK
	for grub-devel@gnu.org; Thu, 14 Jul 2005 06:03:49 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id E42F08961
	for <grub-devel@gnu.org>; Thu, 14 Jul 2005 11:55:31 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 03912-04 for <grub-devel@gnu.org>;
	Thu, 14 Jul 2005 11:02:07 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 95FFD89B9
	for <grub-devel@gnu.org>; Thu, 14 Jul 2005 11:55:28 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 5D3A6C046
	for <grub-devel@gnu.org>; Thu, 14 Jul 2005 11:55:28 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr> <200507121258.40668.okuji@enbug.org>
	<42D3B827.4090103@yahoo.fr> <87hdf0p4jy.fsf@student.han.nl>
	<42D3C877.3040607@yahoo.fr>
	<5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org>
	<877jfwowlo.fsf@student.han.nl> <42D41013.4040601@yahoo.fr>
	<d27594e0ba2eaadbd0015b792c7a1bc5@penguinppc.org>
	<87k6juadlg.fsf@student.han.nl>
	<7f2f3597952c64ba8bb70f54ca34379f@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 14 Jul 2005 11:55:30 +0200
In-Reply-To: <7f2f3597952c64ba8bb70f54ca34379f@penguinppc.org> (Hollis
	Blanchard's message of "Wed, 13 Jul 2005 22:38:12 -0500")
Message-ID: <87u0ix7lv1.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: common ieee1275 code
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
X-List-Received-Date: Thu, 14 Jul 2005 10:04:47 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> I did update the patch slightly (attached). If this is acceptable,
> please check in the patch for me, as I will be travelling for a couple
> weeks and it will be difficult to work on GRUB during this time. If it
> is not acceptable, please fix it for me. :)

Sure!  Have fun next weeks!

> I will note that one related file is still left:
> kern/powerpc/ieee1275/openfw.c. That file contains some
> PowerPC-specific code, such as grub_map, grub_reboot, and
> grub_halt. However, it also contains code that I think will be
> generally useful, such as device tree path parsing and
> grub_devalias_iterate. I will leave it to others to determine how to
> split that up.

Why won't those functions work on the usparc?  I hope Vincent can test
those commands.

Thanks,
Marco



