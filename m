Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CubZ9-0001cs-1T
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2005 14:13:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CubYv-0001YV-QL
	for grub-devel@gnu.org; Fri, 28 Jan 2005 14:13:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CubYt-0001XS-0l
	for grub-devel@gnu.org; Fri, 28 Jan 2005 14:13:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CubYs-0001WI-LT
	for grub-devel@gnu.org; Fri, 28 Jan 2005 14:13:42 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CubJs-0006Wn-FF
	for grub-devel@gnu.org; Fri, 28 Jan 2005 13:58:12 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 59F3CA3E8
	for <grub-devel@gnu.org>; Fri, 28 Jan 2005 19:55:08 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024)
	with ESMTP id 17937-06; Fri, 28 Jan 2005 19:55:05 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 69FBEA3D4; Fri, 28 Jan 2005 19:55:05 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id 7724FC04B; Fri, 28 Jan 2005 19:54:56 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87mzut3f3c.fsf@marco.marco-g.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 28 Jan 2005 18:54:33 +0000
In-Reply-To: <87mzut3f3c.fsf@marco.marco-g.com> (Marco Gerards's message of
	"Fri, 28 Jan 2005 12:36:39 +0000")
Message-ID: <87u0p11j12.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Cc: 
Subject: Re: New commands (reboot, halt, help)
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
X-List-Received-Date: Fri, 28 Jan 2005 19:13:46 -0000

Marco Gerards <metgerards@student.han.nl> writes:

> +grub_halt_init (void)

Of course stuff like this is not required and it won't be in the patch
when I commit it.

--
Marco



