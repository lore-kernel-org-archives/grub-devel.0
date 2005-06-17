Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DjD97-0005fK-Ih
	for mharc-grub-devel@gnu.org; Fri, 17 Jun 2005 05:28:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DjD91-0005ch-5t
	for grub-devel@gnu.org; Fri, 17 Jun 2005 05:28:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DjD8q-0005Xl-Ps
	for grub-devel@gnu.org; Fri, 17 Jun 2005 05:28:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DjD8o-0005Ke-Si
	for grub-devel@gnu.org; Fri, 17 Jun 2005 05:27:59 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DjD4f-0000pS-21
	for grub-devel@gnu.org; Fri, 17 Jun 2005 05:23:41 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id EB4C58AB9
	for <grub-devel@gnu.org>; Fri, 17 Jun 2005 11:21:40 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 09700-05 for <grub-devel@gnu.org>;
	Fri, 17 Jun 2005 10:24:33 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 1F2138AAA
	for <grub-devel@gnu.org>; Fri, 17 Jun 2005 11:21:39 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id CE826C04A
	for <grub-devel@gnu.org>; Fri, 17 Jun 2005 11:21:38 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050617010839.GA16000@miracle>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 17 Jun 2005 11:21:38 +0200
In-Reply-To: <20050617010839.GA16000@miracle> (Hollis Blanchard's message of
	"Thu, 16 Jun 2005 20:08:39 -0500")
Message-ID: <87zmtpl4nx.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [patch] various PPC cleanups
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
X-List-Received-Date: Fri, 17 Jun 2005 09:28:14 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> There aren't any functional changes with this patch, just some cleanups
> and consolidation. Some of this I already posted and was commented on.
> Some is new (like grub_ieee1275_chosen).

[...]

> 	(grub_ieee1275_next_property): Likewise. Change type of first argument
> 	to grub_ieee1275_phandle_t.

Please use two spaces after the ".".

The patch looks fine to me (and I assume you fixed all stuff I
commented on before...).  Please commit it. :)

Thanks,
Marco



