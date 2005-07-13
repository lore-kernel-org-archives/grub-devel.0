Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DskMX-00006L-9S
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 12:45:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DskMN-0008VR-8f
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:45:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DskMH-0008TS-As
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:45:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DskMH-0008TC-3p
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:45:17 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DskRv-0003ef-IV
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:51:07 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 277408C93
	for <grub-devel@gnu.org>; Wed, 13 Jul 2005 18:43:00 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 09490-02 for <grub-devel@gnu.org>;
	Wed, 13 Jul 2005 17:49:30 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 13DDE8C7A
	for <grub-devel@gnu.org>; Wed, 13 Jul 2005 18:42:58 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id D4005C045
	for <grub-devel@gnu.org>; Wed, 13 Jul 2005 18:42:57 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42B36238.8040204@inma.ucl.ac.be> <42B426C7.5010002@list.ru>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 13 Jul 2005 18:42:58 +0200
In-Reply-To: <42B426C7.5010002@list.ru> (Serbinenko Vladimir's message of
	"Sat, 18 Jun 2005 15:51:03 +0200")
Message-ID: <87oe968xnx.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Ext2fs support bug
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
X-List-Received-Date: Wed, 13 Jul 2005 16:45:26 -0000

Serbinenko Vladimir <serbinenko.vova@list.ru> writes:

> And from /home/vova/grub:
> qemu -fda ./grub.img
> And I recieve:
> Welcome to GRUB
>
> unaligned pointer 0x7fef8
>
> When I reformat my image file like fat and replace ext2 with fat it
> works fine so I suppose it's ext2fs bug.

There was a bug in mm.c, perhaps it was related.  Can you check if
this was the problem by trying with current CVS?  Otherwise, please
send me the floppy image.

Thanks,
Marco



