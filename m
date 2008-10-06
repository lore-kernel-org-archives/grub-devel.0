Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kmvna-0008O8-BL
	for mharc-grub-devel@gnu.org; Mon, 06 Oct 2008 15:31:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KmvnY-0008Ne-Px
	for grub-devel@gnu.org; Mon, 06 Oct 2008 15:31:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KmvnX-0008N8-JY
	for grub-devel@gnu.org; Mon, 06 Oct 2008 15:31:16 -0400
Received: from [199.232.76.173] (port=33073 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KmvnX-0008Mv-D5
	for grub-devel@gnu.org; Mon, 06 Oct 2008 15:31:15 -0400
Received: from c60.cesmail.net ([216.154.195.49]:13586)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KmvnX-0005Fj-4Y
	for grub-devel@gnu.org; Mon, 06 Oct 2008 15:31:15 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 06 Oct 2008 15:31:14 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 9C619618FDE
	for <grub-devel@gnu.org>; Mon,  6 Oct 2008 15:31:14 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87zllho82n.fsf@jidanni.org>
References: <87zllho82n.fsf@jidanni.org>
Content-Type: text/plain
Date: Mon, 06 Oct 2008 15:31:12 -0400
Message-Id: <1223321472.24000.6.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: say how to get out of grub-emu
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
X-List-Received-Date: Mon, 06 Oct 2008 19:31:17 -0000

On Tue, 2008-10-07 at 03:08 +0800, jidanni@jidanni.org wrote:
> On the grub-emu man page please mention the only way to get back out
> of grub-emu is to use its "reboot" command, adding that it will return
> you to the shell and not really reboot.

It's not true.  The "exit" command in the rescue mode would exit as
well.

I believe it's the case where the code should be fixed, not the
documentation.  We need to have the "exit" command in normal mode (it
already exists in the rescue mode) in grub-emu and on architectures
where it's possible to exit from the bootloader and return control back
to the firmware.

I also think that the "reboot" command in grub-emu should restart
grub-emu.  That would be a better emulation of the "reboot" command than
exiting.

-- 
Regards,
Pavel Roskin


