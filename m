Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1Bjwjy-00083j-CO
	for mharc-grub-devel@gnu.org; Mon, 12 Jul 2004 05:04:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1Bjwjw-00083P-VO
	for grub-devel@gnu.org; Mon, 12 Jul 2004 05:04:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1Bjwjw-000837-28
	for grub-devel@gnu.org; Mon, 12 Jul 2004 05:04:48 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1Bjwjv-00082q-TQ
	for grub-devel@gnu.org; Mon, 12 Jul 2004 05:04:48 -0400
Received: from [62.108.224.101] (helo=elisya.elisya.spc)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Bjwgc-0002Hn-OI
	for grub-devel@gnu.org; Mon, 12 Jul 2004 05:01:23 -0400
Received: from localhost (localhost [127.0.0.1])
	by elisya.elisya.spc (Postfix) with ESMTP id 8AED6E5E
	for <grub-devel@gnu.org>; Mon, 12 Jul 2004 11:00:18 +0200 (CEST)
From: Maurizio Boriani <baux@member.fsf.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87vfgyjzp4.fsf@yahoo.it> <871xjmmb81.fsf@marco.marco-g.com>
	<87pt75o4r4.fsf@yahoo.it> <87zn66qp32.fsf@marco.marco-g.com>
Date: Mon, 12 Jul 2004 11:00:17 +0200
In-Reply-To: <87zn66qp32.fsf@marco.marco-g.com> (Marco Gerards's message of
	"Sun, 11 Jul 2004 22:13:53 +0200")
Message-ID: <87llhpha71.fsf@yahoo.it>
User-Agent: Gnus/5.1002 (Gnus v5.10.2) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Subject: Re: PPC porting status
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
X-List-Received-Date: Mon, 12 Jul 2004 09:04:49 -0000

>>>>> "Marco" == Marco Gerards <metgerards@student.han.nl> writes:

    Marco> The load I wrote was for PUPA.  I just thrown it in the CVS
    Marco> checkout of GRUB 2 I have here.  It appears to work fine.
    Marco> It loads linux and shows an error about passing init= to
    Marco> the kernel.

great:)

    Marco> That seems fine because I don't set up arguments and the
    Marco> incorrect root partition is used.  So it seems the linux
    Marco> loader does not have the bug that it had before.

lucky :)

    Marco> I think I can better work on linux loading myself because
    Marco> it seems to work now (for unknown reasons, I guess because
    Marco> of some other bugfixes) and it is almost finished.  I hope
    Marco> you don't mind and the other tasks were clear to you so you
    Marco> can focus on another part of the port.

ok, I'll focus on module loading port. I'll let you be informed about
state of porting and obviously a lot of questions :)

thanks,

-- 
Maurizio Boriani 
GPG key: 0xCC0FBF8F
fingerprint => E429 A37C 5259 763C 9DEE  FC8B 5D61 C796 CC0F BF8F <= fingerprint



