Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1ClSGE-0000kz-1v
	for mharc-grub-devel@gnu.org; Mon, 03 Jan 2005 08:28:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1ClSGC-0000kE-8B
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:28:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1ClSGB-0000ju-Ko
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:28:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1ClSGB-0000jr-Dk
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:28:35 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ClS4W-0000ET-US
	for grub-devel@gnu.org; Mon, 03 Jan 2005 08:16:33 -0500
Received: from vscan-ca.han.nl (mars.han.nl [145.74.129.116])
	by mail-cn.han.nl (Postfix) with ESMTP id 2A7358D5E
	for <grub-devel@gnu.org>; Mon,  3 Jan 2005 14:11:23 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.51])
	by vscan-ca.han.nl (mars.han.nl [145.74.129.116]) (amavisd-new,
	port 10024) with LMTP id 24518-02-42 for <grub-devel@gnu.org>;
	Mon,  3 Jan 2005 14:11:20 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 5061C8815
	for <grub-devel@gnu.org>; Mon,  3 Jan 2005 14:11:20 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 0233BC04C
	for <grub-devel@gnu.org>; Mon,  3 Jan 2005 14:11:20 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050103031209.GA28369@miracle>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 03 Jan 2005 13:10:49 +0000
In-Reply-To: <20050103031209.GA28369@miracle> (Hollis Blanchard's message of
	"Sun, 2 Jan 2005 21:12:09 -0600")
Message-ID: <87is6e7j52.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-ca.han.nl
Subject: Re: grub-mkimage and module loading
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
X-List-Received-Date: Mon, 03 Jan 2005 13:28:36 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> This is the updated version of the mkimage patch for PPC. It has been
> tested on PowerPC, but only compile-tested on x86.

Really nice.  Thanks a lot!

There are still a few issues with this patch, but all of those are
quite small.  I will review it once again and commit this patch.

In the meanwhile I will try to fix the PC port, if it was broken.
Hopefully I have time to do this today, otherwise it will be tomorrow.

Thanks,
Marco



