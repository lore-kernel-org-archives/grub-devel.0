Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CFGd7-00025u-1s
	for mharc-grub-devel@gnu.org; Wed, 06 Oct 2004 14:35:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CFGd5-00025o-KB
	for grub-devel@gnu.org; Wed, 06 Oct 2004 14:35:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CFGd5-00025c-7Y
	for grub-devel@gnu.org; Wed, 06 Oct 2004 14:35:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CFGd5-00025Z-5M
	for grub-devel@gnu.org; Wed, 06 Oct 2004 14:35:11 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CFGVr-0007Uz-Mi
	for grub-devel@gnu.org; Wed, 06 Oct 2004 14:27:43 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 2ECEE8735
	for <grub-devel@gnu.org>; Wed,  6 Oct 2004 20:27:43 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 08531-07 for <grub-devel@gnu.org>;
	Wed,  6 Oct 2004 20:27:41 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 377248637
	for <grub-devel@gnu.org>; Wed,  6 Oct 2004 20:27:41 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id EA7A4C047
	for <grub-devel@gnu.org>; Wed,  6 Oct 2004 20:27:40 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <Pine.LNX.4.44.0410031347460.22703-100000@localhost.localdomain>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 06 Oct 2004 18:27:54 +0000
In-Reply-To: <Pine.LNX.4.44.0410031347460.22703-100000@localhost.localdomain>
	(Hollis
	Blanchard's message of "Sun, 3 Oct 2004 13:59:38 -0500 (CDT)")
Message-ID: <877jq38zx1.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] Old World Mac booting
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
X-List-Received-Date: Wed, 06 Oct 2004 18:35:11 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> This patch allows GRUB to boot via quik's stage1. Marco doesn't believe we 
> should depend on quik for a stage1 long-term, but for now it's working 
> great.

Right.  A stage1 would be something for the todo list.  Do you want to
work on that?

> There are still other patches needed to GRUB functional on Old World,
> notably claiming memory for memory management, and using grub_of_flags in
> ofdisk.c (after the SCSI patch is committed). But this gets us closer.
> Please apply.

Ok.  I will apply this patch ASAP.  Can you send us a changelog entry?

> Index: include/grub/powerpc/ieee1275/ieee1275.h
> ===================================================================
> RCS file: /cvsroot/grub/grub2/include/grub/powerpc/ieee1275/ieee1275.h,v
> retrieving revision 1.5
> diff -u -r1.5 ieee1275.h
> --- include/grub/powerpc/ieee1275/ieee1275.h	3 Oct 2004 09:19:10 -0000	1.5
> +++ include/grub/powerpc/ieee1275/ieee1275.h	3 Oct 2004 18:43:40 -0000
> @@ -44,6 +44,11 @@
>  typedef intptr_t grub_ieee1275_phandle_t;
>  
>  extern intptr_t (*grub_ieee1275_entry_fn) (void *);
> +extern grub_uint32_t grub_of_flags;

I would prefer the prefix "grub_ieee1275_", so better use
"grub_ieee1275_flags" or so.

Thanks,
Marco





