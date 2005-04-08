Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJmjw-00033G-K4
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2005 02:13:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJmjn-0002yW-Tx
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:13:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJmjl-0002wH-8q
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:13:02 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJmjk-0002ni-Me
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:13:00 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DJn4c-00019r-FV
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:34:34 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 28EC09D67
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 08:33:44 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 31862-04 for <grub-devel@gnu.org>;
	Fri,  8 Apr 2005 08:33:42 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 462719211
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 08:33:42 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 07F52C045
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 08:33:42 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050407214610.GF5211@schottelius.org>
	<a17d9b7003484414a0e52fc2e84f847f@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 08 Apr 2005 08:33:42 +0200
In-Reply-To: <a17d9b7003484414a0e52fc2e84f847f@penguinppc.org> (Hollis
	Blanchard's message of "Thu, 7 Apr 2005 23:07:27 -0500")
Message-ID: <87ll7tpyk9.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [BUG+Experiences] grub2 on ppc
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
X-List-Received-Date: Fri, 08 Apr 2005 06:13:07 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> I see lots of screen garbage, especially when command tab-completion
> wraps to the next line, or when returning from "suspend". This is on
> my list to investigate, but lower than some other things. Is this also
> present on x86?

This has to to with wrapping lines and how getxy works.  I had a look
at this and will do it again soon.  It is a bit higher on my todo.

Thanks,
Marco



