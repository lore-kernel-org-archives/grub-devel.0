Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dsk2b-0002hh-Am
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 12:24:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dsk17-0002S6-HT
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:23:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dsk0n-0002H2-SW
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:23:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dsk0m-0002Dr-8w
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:23:04 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DsjzQ-0001CY-Fh
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:21:40 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 5164B8CA4
	for <grub-devel@gnu.org>; Wed, 13 Jul 2005 18:13:33 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 07478-03 for <grub-devel@gnu.org>;
	Wed, 13 Jul 2005 17:20:03 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id DA9398B7A
	for <grub-devel@gnu.org>; Wed, 13 Jul 2005 18:13:30 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 9F048C046
	for <grub-devel@gnu.org>; Wed, 13 Jul 2005 18:13:30 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D26452.3010706@yahoo.fr> <200507121258.40668.okuji@enbug.org>
	<42D3B827.4090103@yahoo.fr> <87hdf0p4jy.fsf@student.han.nl>
	<42D3C877.3040607@yahoo.fr>
	<5b8d0feefaf6717dc015cc834de2da1b@penguinppc.org>
	<877jfwowlo.fsf@student.han.nl> <42D41013.4040601@yahoo.fr>
	<d27594e0ba2eaadbd0015b792c7a1bc5@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 13 Jul 2005 18:13:31 +0200
In-Reply-To: <d27594e0ba2eaadbd0015b792c7a1bc5@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 12 Jul 2005 20:01:14 -0500")
Message-ID: <87k6juadlg.fsf@student.han.nl>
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
X-List-Received-Date: Wed, 13 Jul 2005 16:24:56 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> This patch is loosely based on Vincent's Sparc patches. It changes the
> IEEE1275 code to use a new type, grub_ieee1275_cell_t. This is
> necessary because OpenBoot on Sparc requires the cell size to be 64
> bits, while Open Firmware on PowerPC requires it to be 32 bits.

Thanks for your patch, it should make things easier for Vincent
because he has no PPC.  I don't have any problems with this patch.
Sometimes you include <grub/machine/kernel.h> while it was not
included before.  Sometimes you add and sometimes you remove
<grub/ieee1275/ieee1275.h>, I do not understand it.

Please write a changelog so we can apply this ASAP.  I assume there
were no additional warnings because of this patch.

Thanks,
Marco



