Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1ClZb0-0003UQ-O9
	for mharc-grub-devel@gnu.org; Mon, 03 Jan 2005 16:18:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1ClZax-0003TM-JI
	for grub-devel@gnu.org; Mon, 03 Jan 2005 16:18:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1ClZau-0003Ry-Th
	for grub-devel@gnu.org; Mon, 03 Jan 2005 16:18:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1ClZau-0003Ro-Pa
	for grub-devel@gnu.org; Mon, 03 Jan 2005 16:18:28 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ClZPR-0005Ij-TK
	for grub-devel@gnu.org; Mon, 03 Jan 2005 16:06:38 -0500
Received: from vscan-ca.han.nl (mars.han.nl [145.74.129.116])
	by mail-cn.han.nl (Postfix) with ESMTP id 65F01985F
	for <grub-devel@gnu.org>; Mon,  3 Jan 2005 22:06:37 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.51])
	by vscan-ca.han.nl (mars.han.nl [145.74.129.116]) (amavisd-new,
	port 10024) with LMTP id 02128-02-34 for <grub-devel@gnu.org>;
	Mon,  3 Jan 2005 22:06:34 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 7F941823E
	for <grub-devel@gnu.org>; Mon,  3 Jan 2005 22:06:34 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 3873BC05F
	for <grub-devel@gnu.org>; Mon,  3 Jan 2005 22:06:34 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050103200157.GA32191@miracle>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 03 Jan 2005 21:06:03 +0000
In-Reply-To: <20050103200157.GA32191@miracle> (Hollis Blanchard's message of
	"Mon, 3 Jan 2005 14:01:57 -0600")
Message-ID: <87llba2pfo.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-ca.han.nl
Subject: Re: PPC RTC patch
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
X-List-Received-Date: Mon, 03 Jan 2005 21:18:32 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> This patch implements grub_get_rtc() for PPC. Comments?

Thanks a lot for implementing this.  I guess now all dummy functions
are implemented.

It looks fine.  Please update the copyright years of the files you
changed.  If you have done that, feel free to commit the patch.

Thanks,
Marco



