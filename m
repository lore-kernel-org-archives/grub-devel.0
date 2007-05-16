Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ho7nW-0005Ck-Aw
	for mharc-grub-devel@gnu.org; Tue, 15 May 2007 20:55:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ho7nS-00056P-P8
	for grub-devel@gnu.org; Tue, 15 May 2007 20:55:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ho7nR-00052O-8b
	for grub-devel@gnu.org; Tue, 15 May 2007 20:55:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ho7nR-00051x-15
	for grub-devel@gnu.org; Tue, 15 May 2007 20:55:17 -0400
Received: from mu-out-0910.google.com ([209.85.134.187])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1Ho7fU-0002JF-Uk
	for grub-devel@gnu.org; Tue, 15 May 2007 20:47:05 -0400
Received: by mu-out-0910.google.com with SMTP id w1so3103mue
	for <grub-devel@gnu.org>; Tue, 15 May 2007 17:47:03 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=ZFcL/sH+Wn+A4E2i5qr/F9iq+sWBmloCSE+2ELFOlxhaPPrAFiNVPzc0B3DhmOVlnmbyOZ89aYa/wFjhBY6fbiGRClgXrsWlJizKeCpp2LTrlKEn5hJhdR4XXQbTrGMfqdPuNUri0MKKyo6owCJXsVN5gZPQxQfzvMz3tV5mrRQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=f/QnPuhBHbyYrK825e78ucsl2pBEaqe3MC+OMzPYRaUzrcIkxz9g0HeS2H8Gy5xA+Vr9UgIEB9fU5Q8VQTLz3RqsaKEDNsQ3CRJn9AL4MzqxYBXGAn7ORybL4FiP9aYY+yBBs+jjhRQaDlcXoGgXuBOrqYV9F91rV6BDNkRFWoY=
Received: by 10.82.176.3 with SMTP id y3mr4841078bue.1179276423234;
	Tue, 15 May 2007 17:47:03 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Tue, 15 May 2007 17:47:03 -0700 (PDT)
Message-ID: <8c0c43de0705151747i243e0detd42c2367523b5058@mail.gmail.com>
Date: Tue, 15 May 2007 20:47:03 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: ls and xfs = unhandled exception / reset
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
X-List-Received-Date: Wed, 16 May 2007 00:55:19 -0000

Hello,

I've got a linux system with the / partition as xfs (and no /boot
partition, blame kUbuntu's installer for that :)). I wanted to try to
boot the system from a grub2 floppy I made (so I can still boot my
system, no worries).

I do:
insmod ls
insmod pc
insmod xfs

Then if I do:
ls (hd0,1) -- my xfs partition

... the system just resets.

I verified that if I insmod ext2 and ls on an ext3 partition, it will
work as expected and not reset my PC. Also, if I ls on the xfs
partition, without the xfs module loaded, GRUB will just print
Filesystem type unknown, but won't reset.

Given that I'll also be working on adding CD-ROM boot support to GRUB
as part of GSoC, I figure this would be a great opportunity to start
fixing some bugs to get familiar with the code.

Now, I've no idea how to debug this issue, how to get a debugging log,
etc... Could anyone please point me at the right document to read or
give me some advice how I could start working on this?


Thank you in advance,
... regards!

-- 
Alex Roman <alex.roman@gmail.com>


