Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DpkkX-0007hB-1H
	for mharc-grub-devel@gnu.org; Tue, 05 Jul 2005 06:33:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DpkkS-0007eX-RC
	for grub-devel@gnu.org; Tue, 05 Jul 2005 06:33:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DpkkQ-0007dH-L1
	for grub-devel@gnu.org; Tue, 05 Jul 2005 06:33:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dpkjb-0006oA-7g
	for grub-devel@gnu.org; Tue, 05 Jul 2005 06:32:59 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DpkI1-0000bI-M0
	for grub-devel@gnu.org; Tue, 05 Jul 2005 06:04:29 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 193368300
	for <grub-devel@gnu.org>; Tue,  5 Jul 2005 11:58:18 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 04133-08 for <grub-devel@gnu.org>;
	Tue,  5 Jul 2005 11:03:39 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id B11748849
	for <grub-devel@gnu.org>; Tue,  5 Jul 2005 11:58:15 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 7DEABC047
	for <grub-devel@gnu.org>; Tue,  5 Jul 2005 11:58:15 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42C84FF8.8020102@yahoo.fr>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 05 Jul 2005 11:58:15 +0200
In-Reply-To: <42C84FF8.8020102@yahoo.fr> (Vincent Pelletier's message of
	"Sun, 03 Jul 2005 22:52:08 +0200")
Message-ID: <877jg5vako.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [PATCH] Small unicode problem fix in normal/menu.c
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
X-List-Received-Date: Tue, 05 Jul 2005 10:33:54 -0000

Vincent Pelletier <subdino2004@yahoo.fr> writes:

> There is an alignment problem when menu is drawn with Unicode chars in
> titles : there aren't enough spaces written on the right to make the
> hilight fill horizontaly the menu.

This sounds like a bug in the terminal to me.  In that case it has to
be fixed in the terminal and not corrected in the menu.

Thanks,
Marco



