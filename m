Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FspJb-0000RA-Vg
	for mharc-grub-devel@gnu.org; Tue, 20 Jun 2006 19:07:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FspJb-0000Qy-20
	for grub-devel@gnu.org; Tue, 20 Jun 2006 19:07:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FspJa-0000Qd-F4
	for grub-devel@gnu.org; Tue, 20 Jun 2006 19:07:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FspJa-0000Qa-Cp
	for grub-devel@gnu.org; Tue, 20 Jun 2006 19:07:22 -0400
Received: from [72.21.53.35] (helo=talk.nabble.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1FspUC-0005IN-MN
	for grub-devel@gnu.org; Tue, 20 Jun 2006 19:18:20 -0400
Received: from [72.21.53.38] (helo=jubjub.nabble.com)
	by talk.nabble.com with esmtp (Exim 4.50) id 1FspJY-0002xI-Nu
	for grub-devel@gnu.org; Tue, 20 Jun 2006 16:07:20 -0700
Message-ID: <4964878.post@talk.nabble.com>
Date: Tue, 20 Jun 2006 15:39:54 -0700 (PDT)
From: turnbuix <ian.turnbull3@virgin.net>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Nabble-Sender: ian.turnbull3@virgin.net
X-Nabble-From: turnbuix <ian.turnbull3@virgin.net>
Subject: booting hard drive Linux from floppy problem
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
X-List-Received-Date: Tue, 20 Jun 2006 23:07:23 -0000


Hi everyone.
I wonder if you could help. I've built a floppy as per
http://www.yolinux.com/TUTORIALS/Lin...dBootDisk.html

the GRUB instructions. The Mandriva 2006.0 free that I put on my hard drive
starts to 
Uncompressing Linux...

but then after a second or so gets

ran out of input data

-- System halted.

Can anyone see what I did wrong. I didn't include the splash screen line.

default=0
timeout=10
title Linux 2.6
root (hd0,10) it is on hda11
kernel /boot/vmlinuz-2.6.12-12mdk ro root=/dev/hda11
initrd /boot/initrd-2.6.12-12mdk.img

I put the above into menu.lst and grub.conf on the floppy just in case.
Thanks for any insights
--
View this message in context: http://www.nabble.com/booting-hard-drive-Linux-from-floppy-problem-t1820781.html#a4964878
Sent from the Grub - Dev forum at Nabble.com.



