Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CER2v-0000TS-RV
	for mharc-grub-devel@gnu.org; Mon, 04 Oct 2004 07:30:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CER2s-0000T0-Fk
	for grub-devel@gnu.org; Mon, 04 Oct 2004 07:30:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CER2s-0000So-21
	for grub-devel@gnu.org; Mon, 04 Oct 2004 07:30:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CER2r-0000Sl-T6
	for grub-devel@gnu.org; Mon, 04 Oct 2004 07:30:22 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CEQwE-0005G5-K2
	for grub-devel@gnu.org; Mon, 04 Oct 2004 07:23:30 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 1BF928F86
	for <grub-devel@gnu.org>; Mon,  4 Oct 2004 13:21:22 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 12204-09 for <grub-devel@gnu.org>;
	Mon,  4 Oct 2004 13:21:19 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 878768F89
	for <grub-devel@gnu.org>; Mon,  4 Oct 2004 13:21:19 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 47F22C04A
	for <grub-devel@gnu.org>; Mon,  4 Oct 2004 13:21:19 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <Pine.LNX.4.44.0410031802510.888-100000@localhost.localdomain>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 04 Oct 2004 11:21:32 +0000
In-Reply-To: <Pine.LNX.4.44.0410031802510.888-100000@localhost.localdomain>
	(Hollis
	Blanchard's message of "Sun, 3 Oct 2004 18:06:24 -0500 (CDT)")
Message-ID: <871xgeu3sz.fsf@marco.marco-g.com>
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
X-List-Received-Date: Mon, 04 Oct 2004 11:30:24 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

Some gcs things you can hopefully do next time.  I'll fix these before
applying the patch.

As far as I am concerned this patch can be committed.  So I will do
that when I have the time for that.

> 2004-10-01	Hollis Blanchard	<hollis@penguinppc.org>

Use only two spaces before and after your name.

>
> 	* disk/powerpc/ieee1275/ofdisk.c (grub_ofdisk_iterate):
> 	call grub_children_iterate for device nodes of type `scsi',
> 	`ide', or `ata'.

Please begin a sentence with a capital.

> 	Fix error checking after grub_ieee1275_get_property.

Better describe what was changed.

> +      else if ((! grub_strcmp (alias->type, "scsi"))
> +	       || (! grub_strcmp (alias->type, "ide"))
> +	       || (! grub_strcmp (alias->type, "ata")))

What I meant with my previous email was finding these aliases that
function as controller dynamically if possible.  But this is ok for
now.

> +      /* XXX: Don't use hardcoded path lengths.  */
> +      char childtype[64];
> +      char childpath[64];
> +      char childname[64];
> +      char fullname[64];

I assume you tested this length is sufficient.

Thanks,
Marco



