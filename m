Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CIl9t-0002w6-BA
	for mharc-grub-devel@gnu.org; Sat, 16 Oct 2004 05:47:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CIl9r-0002um-La
	for grub-devel@gnu.org; Sat, 16 Oct 2004 05:47:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CIl9q-0002uC-TV
	for grub-devel@gnu.org; Sat, 16 Oct 2004 05:47:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CIl9q-0002tr-Jo
	for grub-devel@gnu.org; Sat, 16 Oct 2004 05:47:26 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CIl2H-0002wB-Oq
	for grub-devel@gnu.org; Sat, 16 Oct 2004 05:39:37 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 6454B9147
	for <grub-devel@gnu.org>; Sat, 16 Oct 2004 11:34:43 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 29712-08 for <grub-devel@gnu.org>;
	Sat, 16 Oct 2004 11:34:41 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id E5B8C8FA2
	for <grub-devel@gnu.org>; Sat, 16 Oct 2004 11:34:40 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 98C6FC046
	for <grub-devel@gnu.org>; Sat, 16 Oct 2004 11:34:40 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20041016004802.GA13232@miracle>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 16 Oct 2004 09:34:43 +0000
In-Reply-To: <20041016004802.GA13232@miracle> (Hollis Blanchard's message of
	"Fri, 15 Oct 2004 19:48:02 -0500")
Message-ID: <87mzynj9ak.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] ASFLAGS and CFLAGS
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
X-List-Received-Date: Sat, 16 Oct 2004 09:47:28 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> I haven't yet resolved the genmk.rb issues with listing grubof in
> sbin_UTILITIES. We don't want grubof to be an "IMAGE", as that does an
> objcopy -O binary. So I think a new class is required in genmk.rb...
> perhaps called pkgdata_ELF or so.

Perhaps you can prevent that when using the proper LDFLAGS for grubof
only.  I prefer that over what you did in this patch, if that also
fixes the problem.

Thanks,
Marco



