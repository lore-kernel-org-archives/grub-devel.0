Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DuZYi-0003nv-90
	for mharc-grub-devel@gnu.org; Mon, 18 Jul 2005 13:37:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DuZYa-0003kO-NO
	for grub-devel@gnu.org; Mon, 18 Jul 2005 13:37:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DuZYT-0003hX-QD
	for grub-devel@gnu.org; Mon, 18 Jul 2005 13:37:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DuZYT-0003Zp-0n
	for grub-devel@gnu.org; Mon, 18 Jul 2005 13:37:25 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DuZQF-0002DW-Vw
	for grub-devel@gnu.org; Mon, 18 Jul 2005 13:28:56 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id E5C688B77
	for <grub-devel@gnu.org>; Mon, 18 Jul 2005 19:19:37 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 27316-09 for <grub-devel@gnu.org>;
	Mon, 18 Jul 2005 18:26:50 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id C10798B6D
	for <grub-devel@gnu.org>; Mon, 18 Jul 2005 19:19:35 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 82B30C046
	for <grub-devel@gnu.org>; Mon, 18 Jul 2005 19:19:35 +0200 (CEST)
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
Date: Mon, 18 Jul 2005 19:19:49 +0200
In-Reply-To: <7f2f3597952c64ba8bb70f54ca34379f@penguinppc.org> (Hollis
	Blanchard's message of "Wed, 13 Jul 2005 22:38:12 -0500")
Message-ID: <8764v8owui.fsf@student.han.nl>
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
X-List-Received-Date: Mon, 18 Jul 2005 17:37:36 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> I did update the patch slightly (attached). If this is acceptable,
> please check in the patch for me, as I will be travelling for a couple
> weeks and it will be difficult to work on GRUB during this time. If it
> is not acceptable, please fix it for me. :)

...

> 2005-07-13  Hollis Blanchard  <hollis@penguinppc.org>
>
>          * include/grub/powerpc/ieee1275/ieee1275.h: Move ...
>          * include/grub/ieee1275/ieee1275.h: ... to here.  All users
> updated.

This new file does not exist in your patch.  Can you please send it to
me or tell me how to reproduce it?

Thanks,
Marco



