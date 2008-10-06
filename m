Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KmvRT-00078n-4G
	for mharc-grub-devel@gnu.org; Mon, 06 Oct 2008 15:08:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KmvRR-00078W-DP
	for grub-devel@gnu.org; Mon, 06 Oct 2008 15:08:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KmvRQ-000783-RR
	for grub-devel@gnu.org; Mon, 06 Oct 2008 15:08:25 -0400
Received: from [199.232.76.173] (port=43335 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KmvRQ-00077t-Np
	for grub-devel@gnu.org; Mon, 06 Oct 2008 15:08:24 -0400
Received: from lax-green-bigip-5.dreamhost.com ([208.113.200.5]:39454
	helo=blingymail-a1.g.dreamhost.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jidanni@jidanni.org>) id 1KmvRQ-0005QS-Eh
	for grub-devel@gnu.org; Mon, 06 Oct 2008 15:08:24 -0400
Received: from jidanni1.jidanni.org (122-127-37-131.dynamic.hinet.net
	[122.127.37.131]) (using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by blingymail-a1.g.dreamhost.com (Postfix) with ESMTP id 7E7F55CFA0
	for <grub-devel@gnu.org>; Mon,  6 Oct 2008 12:08:21 -0700 (PDT)
To: grub-devel@gnu.org
From: jidanni@jidanni.org
Date: Tue, 07 Oct 2008 03:08:16 +0800
Message-ID: <87zllho82n.fsf@jidanni.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: say how to get out of grub-emu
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
X-List-Received-Date: Mon, 06 Oct 2008 19:08:25 -0000

On the grub-emu man page please mention the only way to get back out
of grub-emu is to use its "reboot" command, adding that it will return
you to the shell and not really reboot.

By the way, is the bug address on the man pages updated to
grub-devel@gnu.org? Not on Debian's grub2 stuff.


