Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7FGY-0004sg-6n
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 11:30:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7FGW-0004ry-13
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:30:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7FGU-0004qt-22
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:30:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7FGT-0004qo-UB
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:30:41 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7FAm-0003vO-CE
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:24:48 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 7ECD4986A
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:17:35 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 02839-09 for <grub-devel@gnu.org>;
	Tue, 14 Sep 2004 17:17:34 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 06CA89852
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:17:34 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id B9F11C045
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:17:33 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <5001D8BF-05E9-11D9-8F77-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 14 Sep 2004 15:17:35 +0000
In-Reply-To: <5001D8BF-05E9-11D9-8F77-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Mon, 13 Sep 2004 19:59:21 -0500")
Message-ID: <877jqwrib4.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] shrink grubof build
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
X-List-Received-Date: Tue, 14 Sep 2004 15:30:44 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> This patch shrinks the size of the 'grubof' binary from >300K to ~60K
>
> 2004-09-13	Hollis Blanchard	<hollis@penguinppc.org>
>
> 	* conf/powerpc-ieee1275.rmk (grubof_LDFLAGS): add -N and -S

I have the same in my tree and assumed I committed it already.  Shame
on me, I will commit this ASAP.

Thanks,
Marco



