Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVkxh-00073m-Bb
	for mharc-grub-devel@gnu.org; Wed, 11 May 2005 02:44:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVkxc-00070o-HP
	for grub-devel@gnu.org; Wed, 11 May 2005 02:44:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVkxZ-0006z9-Ve
	for grub-devel@gnu.org; Wed, 11 May 2005 02:44:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVkxX-0006YF-65
	for grub-devel@gnu.org; Wed, 11 May 2005 02:44:43 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVkvV-0005UX-BR
	for grub-devel@gnu.org; Wed, 11 May 2005 02:42:37 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 3ADB490BD
	for <grub-devel@gnu.org>; Wed, 11 May 2005 08:36:03 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 10578-10 for <grub-devel@gnu.org>;
	Wed, 11 May 2005 08:36:01 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 521528904
	for <grub-devel@gnu.org>; Wed, 11 May 2005 08:36:01 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 07361C045
	for <grub-devel@gnu.org>; Wed, 11 May 2005 08:36:01 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050509050526.GA18510@miracle> <87u0lbossi.fsf@student.han.nl>
	<811ed086d5b08215d23e094172632612@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 11 May 2005 08:36:01 +0200
In-Reply-To: <811ed086d5b08215d23e094172632612@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 10 May 2005 18:47:34 -0500")
Message-ID: <874qdae0by.fsf@student.han.nl>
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
X-List-Received-Date: Wed, 11 May 2005 06:44:51 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Yeah, I consider it absolutely required, so that when users say "it
> crashed before I could do anything" we can just ask them to boot with
> "debug=all".

What I want to use it for is setting the prefix.  Usually I have
grub.cfg stored on the HD and I boot GRUB over the network for
testing.  If the prefix can not be configured, the menu is not shown.
And loading the menu manually all the time sucks.

> I was looking for other comments first. I guess you have no problem
> with it...

No, please commit it. :)

Thanks,
Marco



