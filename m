Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D1K4R-0007cy-CR
	for mharc-grub-devel@gnu.org; Wed, 16 Feb 2005 02:58:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D1K4K-0007Zk-OQ
	for grub-devel@gnu.org; Wed, 16 Feb 2005 02:57:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D1K4F-0007Wz-UC
	for grub-devel@gnu.org; Wed, 16 Feb 2005 02:57:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D1K4F-0007WY-GS
	for grub-devel@gnu.org; Wed, 16 Feb 2005 02:57:51 -0500
Received: from [211.150.96.25] (helo=smtp.263.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D1JpS-0001D9-R0
	for grub-devel@gnu.org; Wed, 16 Feb 2005 02:42:35 -0500
Received: from ThinkpadT42 (mta5 [127.0.0.1])
	by smtp.263.net (Postfix) with ESMTP
	id CB61E2FBF3; Wed, 16 Feb 2005 15:42:21 +0800 (CST)
	(envelope-from colyli@263.net)
Received: from ThinkpadT42 (unknown [61.51.104.207])
	by antispam-4 (Coremail:263(040906)) with SMTP id ZLCxAFv5EkLmEWjP.3
	for <grub-devel@gnu.org>; Wed, 16 Feb 2005 15:42:22 +0800 (CST)
X-TEBIE-Originating-IP: [61.51.104.207]
Date: Wed, 16 Feb 2005 15:42:20 +0800
From: "coly li" <colyli@263.net>
To: "The development of GRUB 2" <grub-devel@gnu.org>,
	"The development of GRUB 2" <grub-devel@gnu.org>
X-mailer: Foxmail 5.0 beta1 [cn]
Mime-Version: 1.0
Content-Type: text/plain;
	charset="gb2312"
Content-Transfer-Encoding: 7bit
Message-Id: <20050216074221.CB61E2FBF3@smtp.263.net>
Subject: can grub load flat binary execute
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
X-List-Received-Date: Wed, 16 Feb 2005 07:57:59 -0000

I want to use grub load my flat binary execution. the filesystem is ext2. grub.conf is in /boot/grub/grub.conf, as bellow:

default=0
timeout=10

title test os
root (fd0)
kernel /kernel.bin


the kernel.bin is only display "hello, world " in real mode.

but after I install grub on floppy, and boot the machine. the grub tells me can't understand the file's format. for I complied the kernel.bin with flat assembler, it has no format.

so, I wanna, how can I use grub to load a flat binary execution.


Coly Li






