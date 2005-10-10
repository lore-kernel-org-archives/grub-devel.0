Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EP5ct-00085o-0i
	for mharc-grub-devel@gnu.org; Mon, 10 Oct 2005 17:56:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EP5cl-00083G-9H
	for grub-devel@gnu.org; Mon, 10 Oct 2005 17:56:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EP5ci-00081b-7J
	for grub-devel@gnu.org; Mon, 10 Oct 2005 17:55:57 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EP5cg-00081S-9X
	for grub-devel@gnu.org; Mon, 10 Oct 2005 17:55:54 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EP5cf-0004S7-ND
	for grub-devel@gnu.org; Mon, 10 Oct 2005 17:55:53 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 87F648A1A; Mon, 10 Oct 2005 23:53:50 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024)
	with ESMTP id 13187-02; Mon, 10 Oct 2005 23:53:49 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id AF1D18AE7; Mon, 10 Oct 2005 23:53:47 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id 50CDBC04A; Mon, 10 Oct 2005 23:53:47 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87y852hl8l.fsf@student.han.nl>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 10 Oct 2005 23:53:49 +0200
In-Reply-To: <87y852hl8l.fsf@student.han.nl> (Marco Gerards's message of "Sun,
	09 Oct 2005 15:29:30 +0200")
Message-ID: <87irw5f382.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Cc: jaime.dias@gmail.com
Subject: Re: SFS support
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
X-List-Received-Date: Mon, 10 Oct 2005 21:56:02 -0000

Marco Gerards <metgerards@student.han.nl> writes:

Hi,

> A few minutes ago I've added support for the SFS filesystem to CVS.
> It does not support `.'. and `..' yet, so relative symlinks might not
> work in every case.

It seams that this broke something for the case you do not have a SFS
filesystem.  It's a known bug that I will ASAP.

--
Marco



