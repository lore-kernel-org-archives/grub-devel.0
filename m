Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVZWx-0006L6-Aq
	for mharc-grub-devel@gnu.org; Tue, 10 May 2005 14:32:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVZWu-0006KR-7f
	for grub-devel@gnu.org; Tue, 10 May 2005 14:32:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVZSe-0004jL-NL
	for grub-devel@gnu.org; Tue, 10 May 2005 14:28:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVZSc-0004SB-74
	for grub-devel@gnu.org; Tue, 10 May 2005 14:28:02 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVZOr-0005gH-Pr
	for grub-devel@gnu.org; Tue, 10 May 2005 14:24:10 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id EB65E9B1A
	for <grub-devel@gnu.org>; Tue, 10 May 2005 20:11:08 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 17697-03 for <grub-devel@gnu.org>;
	Tue, 10 May 2005 20:11:08 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 017699AD9
	for <grub-devel@gnu.org>; Tue, 10 May 2005 20:11:08 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id B0D88C047
	for <grub-devel@gnu.org>; Tue, 10 May 2005 20:11:07 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050509050526.GA18510@miracle>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 10 May 2005 20:11:09 +0200
In-Reply-To: <20050509050526.GA18510@miracle> (Hollis Blanchard's message of
	"Mon, 9 May 2005 00:05:26 -0500")
Message-ID: <87u0lbossi.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [ppc] [patch] set environment from commandline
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
X-List-Received-Date: Tue, 10 May 2005 18:32:30 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> We're doing a lot of useless work in cmain().

Agreed.

> Also, this patch allows you to boot from the OF commandline, overriding
> the defaults. Example:
>     boot enet:,grubof prefix=foo; debug=bar

This looks like a nice feature to me, especially for development.  I
wonder what others think of it.

> Comments?

Where is the changelog entry? ;)

Thanks,
Marco



