Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CIPWe-00020B-Ok
	for mharc-grub-devel@gnu.org; Fri, 15 Oct 2004 06:41:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CIPWd-0001zq-9R
	for grub-devel@gnu.org; Fri, 15 Oct 2004 06:41:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CIPWc-0001zR-J2
	for grub-devel@gnu.org; Fri, 15 Oct 2004 06:41:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CIPWc-0001zO-Ay
	for grub-devel@gnu.org; Fri, 15 Oct 2004 06:41:30 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CIPPB-0002QR-Kk
	for grub-devel@gnu.org; Fri, 15 Oct 2004 06:33:49 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id EADF28F5F
	for <grub-devel@gnu.org>; Fri, 15 Oct 2004 12:31:40 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 09442-05 for <grub-devel@gnu.org>;
	Fri, 15 Oct 2004 12:31:38 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 74DB58F43
	for <grub-devel@gnu.org>; Fri, 15 Oct 2004 12:31:37 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 53AEEC046
	for <grub-devel@gnu.org>; Fri, 15 Oct 2004 12:31:30 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20041015035419.GA7139@miracle>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 15 Oct 2004 10:31:24 +0000
In-Reply-To: <20041015035419.GA7139@miracle> (Hollis Blanchard's message of
	"Thu, 14 Oct 2004 22:54:19 -0500")
Message-ID: <87pt3k1ddv.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] fix Old World disk access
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
X-List-Received-Date: Fri, 15 Oct 2004 10:41:31 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> 2004-10-14  Hollis Blanchard  <hollis@penguinppc.org>
>
> 	* disk/powerpc/ieee1275/ofdisk.c (grub_ofdisk_open): Do not
> 	append ":0" to devpath if the GRUB_IEEE1275_NO_PARTITION_0 flag is
> 	set in grub_ieee1275_flags.

You can commit this patch.

> Index: disk/powerpc/ieee1275/ofdisk.c
> ===================================================================
> RCS file: /cvsroot/grub/grub2/disk/powerpc/ieee1275/ofdisk.c,v
> retrieving revision 1.4
> diff -u -r1.4 ofdisk.c

Can you please make patches using cvs -up next time?

Thanks,
Marco



