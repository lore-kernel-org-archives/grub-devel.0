Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BrIsv-0002tU-0I
	for mharc-grub-devel@gnu.org; Sun, 01 Aug 2004 12:08:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BrIst-0002t9-Bf
	for grub-devel@gnu.org; Sun, 01 Aug 2004 12:08:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BrIsr-0002sx-No
	for Grub-devel@gnu.org; Sun, 01 Aug 2004 12:08:27 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BrIsr-0002su-KN
	for Grub-devel@gnu.org; Sun, 01 Aug 2004 12:08:25 -0400
Received: from [66.70.117.40] (helo=marmalade.cyberjellyfish.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BrIpR-0000Yv-9I
	for Grub-devel@gnu.org; Sun, 01 Aug 2004 12:04:53 -0400
Received: from ciel.cyberjellyfish.net (ciel.cyberjellyfish.net
	[66.186.20.150])
	by marmalade.cyberjellyfish.com (8.10.2/8.10.2) with ESMTP id
	i71G4oD20513; Sun, 1 Aug 2004 09:04:50 -0700
Received: from winxp.digitalinfra.co.jp (l209145.ppp.asahi-net.or.jp
	[218.219.209.145])
	by ciel.cyberjellyfish.net (8.11.6/8.11.6) with SMTP id i71G2Xt24474;
	Sun, 1 Aug 2004 09:02:33 -0700
Message-Id: <200408011604.AA01658@winxp.digitalinfra.co.jp>
Date: Mon, 02 Aug 2004 01:04:51 +0900
To: Peter Stuge <stuge@cdy.org>
From: "Digital Infra, Inc." <okajima@digitalinfra.co.jp>
In-Reply-To: <20040731220943.GA9045@foo.birdnet.se>
References: <20040731220943.GA9045@foo.birdnet.se>
MIME-Version: 1.0
X-Mailer: AL-Mail32 Version 1.13
Content-Type: text/plain; charset=us-ascii
Cc: Grub-devel@gnu.org, matt@rolec.ltd.uk
Subject: Re: Linux from NTLDR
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
X-List-Received-Date: Sun, 01 Aug 2004 16:08:27 -0000



Of course, current NTFS driver can write very poorly. But no problem.
First, please check Topologi Linux.
http://www.topologilinux.com/
In short, we solved this already. How we done is like this:

[WinNT] $ dd -infile=/dev/zero -size=1G > c:\aaa.ext2
-----------
[Linux] # insmod ntfs.o
[Linux] # mount -t ntfs /dev/hdc /mnt
[Linux] # mkext2fs /mnt/aaa.ext2
[Linux] # mount -t ext2 -o loop /mnt/aaa.ext2 /mnt2

Then, you can write /mnt2 freely.
And you can access a virtual loop back partition file from Windows with
some utilities like Explore2fs.
http://uranus.it.swin.edu.au/~jn/linux/explore2fs.htm
This util can handle a file as a partition.


                    --- Okajima. Tokyo, Japan.



>On Sun, Aug 01, 2004 at 05:53:51AM +0900, Digital Infra, Inc. wrote:
>> What we has been committing is,
>>    1. Install Linux partitiln as a very big file on NTFS.
>>       In other words, you can install Linux without creating
>>       a new partition dedicated to Linux.
>>    2. Boot Linux from that big file by NTLDR.
>
>I see.
>
>In theory this could be done with an initrd that mounted the filesystem
>from the NTFS partition. However, I am quite unsure if the Linux NTFS
>driver really is safe to use for read-write operation.
>
>
>//Peter
>


