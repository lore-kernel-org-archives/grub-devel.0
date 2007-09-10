Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IUnrm-0007A8-Mb
	for mharc-grub-devel@gnu.org; Mon, 10 Sep 2007 14:20:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IUnrk-00079x-DN
	for grub-devel@gnu.org; Mon, 10 Sep 2007 14:20:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IUnri-00079e-Pg
	for grub-devel@gnu.org; Mon, 10 Sep 2007 14:20:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IUnri-00079b-JZ
	for grub-devel@gnu.org; Mon, 10 Sep 2007 14:20:06 -0400
Received: from vms040pub.verizon.net ([206.46.252.40])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <vze26m98@optonline.net>) id 1IUnri-0005jg-BH
	for grub-devel@gnu.org; Mon, 10 Sep 2007 14:20:06 -0400
Received: from spinoza.myhome.westell.com ([162.83.149.117])
	by vms040.mailsrvcs.net
	(Sun Java System Messaging Server 6.2-6.01 (built Apr  3 2006))
	with ESMTPA id <0JO60007E07RVNC4@vms040.mailsrvcs.net> for
	grub-devel@gnu.org; Mon, 10 Sep 2007 13:19:06 -0500 (CDT)
Date: Mon, 10 Sep 2007 14:19:08 -0400
From: Charles Turner <vze26m98@optonline.net>
In-reply-to: <20070908100925822183.0ef2b076@optonline.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <20070910141908538291.7eae9060@optonline.net>
MIME-version: 1.0
X-Mailer: GyazMail version 1.5.5
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
References: <20070907082834619024.250426d7@optonline.net>
	<20070908100925822183.0ef2b076@optonline.net>
X-Detected-Kernel: Solaris 9.1
Subject: Re: error: "no free pages available"?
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
X-List-Received-Date: Mon, 10 Sep 2007 18:20:08 -0000

Wow, tough crowd on this list...

Pursuant to my previous email, I placed grub_printf() statements at 
approximately line #351 and #606 in the file loader/i386/efi/linux.c. 
That would be where grub_rescue_cmd_linux() and 
grub_rescue_cmd_initrd() get their ideas about what initrd_addr_max 
should be.

In both cases, 0x1fffffff is returned, which is a value carved into the 
kernel header of my vmlinuz file. So Grub2 is doing its job, and it 
seems there's some conflict between where initrd memory is on my Core 2 
Duo MacMini (@ around 1gb), and where the Debian AMD64 
vmlinuz-2.6.21-2-686 kernel is saying it can't be found above.

I don't have any experience compiling the kernel as I've not so far had 
a reason to. :-)

Is initrd_addr_max a configurable piece of the kernel? Again, not 
really sure right now where to take this info...

Best, Charles



