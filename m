Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DkhWi-0004Yw-Sk
	for mharc-grub-devel@gnu.org; Tue, 21 Jun 2005 08:06:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DkhWg-0004YJ-JK
	for grub-devel@gnu.org; Tue, 21 Jun 2005 08:06:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DkhWd-0004XQ-W9
	for grub-devel@gnu.org; Tue, 21 Jun 2005 08:06:45 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DkhU1-0003cI-74
	for grub-devel@gnu.org; Tue, 21 Jun 2005 08:04:01 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DkhCl-0001oE-M4
	for grub-devel@gnu.org; Tue, 21 Jun 2005 07:46:11 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id C51728494
	for <grub-devel@gnu.org>; Tue, 21 Jun 2005 13:43:14 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 05463-10 for <grub-devel@gnu.org>;
	Tue, 21 Jun 2005 12:46:41 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 5128884AC
	for <grub-devel@gnu.org>; Tue, 21 Jun 2005 13:43:12 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 0A194C047
	for <grub-devel@gnu.org>; Tue, 21 Jun 2005 13:43:12 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <2d5a560e06481e7a00c3495609cc49c9@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 21 Jun 2005 13:43:22 +0200
In-Reply-To: <2d5a560e06481e7a00c3495609cc49c9@penguinppc.org> (Hollis
	Blanchard's message of "Mon, 20 Jun 2005 23:18:30 -0500")
Message-ID: <87hdfsey05.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Apple partition map bug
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
X-List-Received-Date: Tue, 21 Jun 2005 12:06:47 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Attached is the first 4 sectors of the Ubuntu PowerPC Hoary CD. It has
> 2 partition map entries, including the partition map itself. GRUB2
> lists 8 partitions. Anybody want to take a look? It could be written
> to a floppy or zip or CD I guess... If nobody gets to it I will try to
> debug later.

Sure!

--
Marco



