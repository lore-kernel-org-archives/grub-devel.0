Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Crgg1-00063x-Jm
	for mharc-grub-devel@gnu.org; Thu, 20 Jan 2005 13:05:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CrgZy-0004Pc-8G
	for grub-devel@gnu.org; Thu, 20 Jan 2005 12:58:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CrgZd-0004GY-QL
	for grub-devel@gnu.org; Thu, 20 Jan 2005 12:58:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CrgZd-0004CL-GD
	for grub-devel@gnu.org; Thu, 20 Jan 2005 12:58:25 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CrgIK-0001Bm-Fi
	for grub-devel@gnu.org; Thu, 20 Jan 2005 12:40:32 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 1C9F989DF
	for <grub-devel@gnu.org>; Thu, 20 Jan 2005 18:33:38 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 31726-10 for <grub-devel@gnu.org>;
	Thu, 20 Jan 2005 18:33:36 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 2247D8B8B
	for <grub-devel@gnu.org>; Thu, 20 Jan 2005 18:33:36 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id B8F33C048
	for <grub-devel@gnu.org>; Thu, 20 Jan 2005 18:33:35 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200410091742.27861.T.E.Baldwin99@members.leeds.ac.uk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 20 Jan 2005 17:33:22 +0000
In-Reply-To: <200410091742.27861.T.E.Baldwin99@members.leeds.ac.uk> (Timothy
	Baldwin's message of "Sat, 9 Oct 2004 17:42:20 +0100")
Message-ID: <87zmz4t38d.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [patch] Dynamic Loader Bugs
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
X-List-Received-Date: Thu, 20 Jan 2005 18:05:00 -0000

Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:

> 2004-10-09  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>
>
>         * include/grub/dl.h (GRUB_MOD_INIT): Changed __attribute__ ((unused)) 
>         to __attribute__ ((used)).
>         (GRUB_MOD_FINI): Likewise.
>         * kern/dl.c (grub_dl_load_file): Fix null pointer dereference.
>         * genmk.rb (PModule): Assign space to common symbols when
>           linking modules. 

Sorry, I almost forgot about this patch.  I've applied it now.

Thanks,
Marco



