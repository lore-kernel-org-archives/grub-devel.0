Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D0OvK-0006iZ-Be
	for mharc-grub-devel@gnu.org; Sun, 13 Feb 2005 13:56:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D0OvH-0006hI-5I
	for grub-devel@gnu.org; Sun, 13 Feb 2005 13:56:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D0OvD-0006g1-AJ
	for grub-devel@gnu.org; Sun, 13 Feb 2005 13:56:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D0OvC-0006ec-8N
	for grub-devel@gnu.org; Sun, 13 Feb 2005 13:56:42 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D0OfQ-0000Hc-LT
	for grub-devel@gnu.org; Sun, 13 Feb 2005 13:40:25 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 25AAB9939
	for <grub-devel@gnu.org>; Sun, 13 Feb 2005 19:40:24 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 04823-06 for <grub-devel@gnu.org>;
	Sun, 13 Feb 2005 19:40:22 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 5750B8BD6
	for <grub-devel@gnu.org>; Sun, 13 Feb 2005 19:40:22 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 2447FC048
	for <grub-devel@gnu.org>; Sun, 13 Feb 2005 19:40:22 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050213150520.GA4004@miracle>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 13 Feb 2005 18:40:35 +0000
In-Reply-To: <20050213150520.GA4004@miracle> (Hollis Blanchard's message of
	"Sun, 13 Feb 2005 09:05:20 -0600")
Message-ID: <87is4wtiak.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [patch] ls on PPC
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
X-List-Received-Date: Sun, 13 Feb 2005 18:56:47 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Turns out the `ls' module was omitted from PPC's module list. Once I
> added it, I found it needs one more libgcc export.

Yeah, that's the reason why it was turned off.  Feel free to commit
this patch.

Thanks,
Marco



