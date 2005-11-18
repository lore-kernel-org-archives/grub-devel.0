Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ed7h5-0007XK-4q
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2005 09:58:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ed7gz-0007So-0W
	for grub-devel@gnu.org; Fri, 18 Nov 2005 09:58:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ed7gu-0007Ox-8s
	for grub-devel@gnu.org; Fri, 18 Nov 2005 09:58:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ed7gs-0007OQ-7P
	for grub-devel@gnu.org; Fri, 18 Nov 2005 09:58:15 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Ed7gr-0006XQ-BF
	for grub-devel@gnu.org; Fri, 18 Nov 2005 09:58:13 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 46E088902
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 15:58:12 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 21815-02 for <grub-devel@gnu.org>;
	Fri, 18 Nov 2005 15:58:11 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 650D18754
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 15:58:11 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 3143CC045
	for <grub-devel@gnu.org>; Fri, 18 Nov 2005 15:58:11 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200511132106.37668.T.E.Baldwin99@members.leeds.ac.uk>
	<200511171925.42940.T.E.Baldwin99@members.leeds.ac.uk>
	<87psoy3w5a.fsf@student.han.nl>
	<200511181414.21113.T.E.Baldwin99@members.leeds.ac.uk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 18 Nov 2005 15:58:11 +0100
In-Reply-To: <200511181414.21113.T.E.Baldwin99@members.leeds.ac.uk> (Timothy
	Baldwin's message of "Fri, 18 Nov 2005 14:14:11 +0000")
Message-ID: <87hdaa3svw.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Support for including *.mk files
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
X-List-Received-Date: Fri, 18 Nov 2005 14:58:23 -0000

Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:

> You forgot the first patch (genmk.diff), also Okuji's latest commit conflicts 
> with it.  So here it is all together.

Oh, I thought genmk2.diff replaced genmk.diff. :-)

Committed.

Thanks,
Marco



