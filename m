Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4J6n-0002sw-5p
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 14:55:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4J6k-0002s8-58
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:55:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4J6f-0002qp-Kf
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:55:25 -0400
Received: from [199.232.76.173] (port=54365 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4J6f-0002qe-A8
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:55:21 -0400
Received: from mail-out1.informatik.tu-muenchen.de ([131.159.0.8]:40322)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <wagnersi@in.tum.de>) id 1N4J6e-0004FH-RA
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:55:21 -0400
Received: from [129.187.51.182] (a182.tum.vpn.lrz-muenchen.de [129.187.51.182])
	by mail.in.tum.de (Postfix) with ESMTP id 3670CC98B
	for <grub-devel@gnu.org>; Sat, 31 Oct 2009 19:55:17 +0100 (CET)
Message-ID: <4AEC8814.8070801@in.tum.de>
Date: Sat, 31 Oct 2009 19:55:16 +0100
From: Simon Wagner <wagnersi@in.tum.de>
User-Agent: Thunderbird 2.0.0.23 (X11/20090817)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1257008516.3149.45.camel@ron-desktop>
	<20091031173046.GA25795@thorin>
In-Reply-To: <20091031173046.GA25795@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Slow grub boot when /boot/grub is not on first partition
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
X-List-Received-Date: Sat, 31 Oct 2009 18:55:26 -0000

Hello dear GRUB2 developers,

I am a user of Ubuntu 9.10, which uses GRUB2 1.97. Unfortunately GRUB 
needs a rather long time loading the modules. For 2 minutes or so it 
just displays "GRUB loading..." until the boot menu is shown and I can 
start Ubuntu.

The bug has already been reported at Launchpad: 
https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/420933

I tried to find out what causes the problem. I have the following disk 
layout:

A "Windows HD" with the following partitions
/dev/sda1
/dev/sda2
/dev/sda3
/dev/sda4
/dev/sda5

A "Ubuntu HD":
/dev/sdb2 (Extended Partition)
/dev/sdb5 (swap)
/dev/sdb6 (small partition, holds some misc data)
/dev/sdb7 (Ubuntu 9.10)
/dev/sdb8 (Backup)

So when I add
    set debug="disk"
at grub.cfg I can see grub accessing the disk. It cycles through all the 
partitions, then reads data from sdb7, cycles again through the 
partitions, reads again from sdb7, and so on...

I can't really tell whats causing this, I used the Ubuntu 9.04 package 
of grub2 before and that had not this problem. The package dates back to 
to the grub2 version from the 24th July of 2008.

Maybe it is possible to do some caching in GRUB2? So for example, if
    search -u someuuid
is done, the result is saved, and if we do that again, we can lookup in 
the cache which drive has that uuid? The same for the FS type. If we 
once did detect ext2 on hd1,7 we should cache that, so we don't need to 
detect that again.

I will try to add more grub_dprintf calls, so that I can better see what 
is going on.

Sincerly
Simon W.



