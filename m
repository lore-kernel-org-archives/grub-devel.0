Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dx25m-00056E-J0
	for mharc-grub-devel@gnu.org; Mon, 25 Jul 2005 08:29:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dx25j-00054Q-Jd
	for grub-devel@gnu.org; Mon, 25 Jul 2005 08:29:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dx25g-00052p-81
	for grub-devel@gnu.org; Mon, 25 Jul 2005 08:29:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dx25e-0004a6-Pf
	for grub-devel@gnu.org; Mon, 25 Jul 2005 08:29:51 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dx25E-0002g9-SR
	for grub-devel@gnu.org; Mon, 25 Jul 2005 08:29:25 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id CF8C382F4
	for <grub-devel@gnu.org>; Mon, 25 Jul 2005 14:15:43 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 08714-01 for <grub-devel@gnu.org>;
	Mon, 25 Jul 2005 13:23:49 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id BD3FD82F0
	for <grub-devel@gnu.org>; Mon, 25 Jul 2005 14:15:38 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 88394C046
	for <grub-devel@gnu.org>; Mon, 25 Jul 2005 14:15:38 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200507242044.19861.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 25 Jul 2005 14:15:38 +0200
In-Reply-To: <200507242044.19861.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 24 Jul 2005 20:44:19 +0200")
Message-ID: <87ackbnkt1.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: grub-install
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
X-List-Received-Date: Mon, 25 Jul 2005 12:29:56 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> 3. Adding a new utility which detects an appropriate filesystem module for a 
> given directory. This is not bad, but this sounds a bit overkill.

It's not *that* hard to write.  Just probe the filesystem using
modules until one works.  For that module loading is required which
can be done in GNU/Linux.  The main problem is that you need to use
mmap to get executable memory (which is OS specific) and the other
problem are the relocations, the allocated memory needs to be close to
the executable on the PPC.

How is the correct stage1.5 selected in GRUB Legacy?

--
Marco



