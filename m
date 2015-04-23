Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YlI2M-0007ek-K1
	for mharc-grub-devel@gnu.org; Thu, 23 Apr 2015 10:23:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55012)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dshaw@jabberwocky.com>) id 1YlI2J-0007eY-UE
	for grub-devel@gnu.org; Thu, 23 Apr 2015 10:23:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dshaw@jabberwocky.com>) id 1YlI2B-0000qW-QE
	for grub-devel@gnu.org; Thu, 23 Apr 2015 10:23:27 -0400
Received: from walrus.jabberwocky.com ([173.9.29.57]:55968
	helo=mail.jabberwocky.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dshaw@jabberwocky.com>) id 1YlI2B-0000o9-MU
	for grub-devel@gnu.org; Thu, 23 Apr 2015 10:23:19 -0400
Received: from dshaw.nasuni.net (50-202-126-134-static.hfc.comcastbusiness.net
	[50.202.126.134]) (authenticated bits=0)
	by mail.jabberwocky.com (8.14.4/8.14.4) with ESMTP id t3NDrUKf009535
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Thu, 23 Apr 2015 09:53:30 -0400
From: David Shaw <dshaw@jabberwocky.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable
Subject: Using memdisk with grub2 and a gzip-compressed ISO
Date: Thu, 23 Apr 2015 10:23:09 -0400
Message-Id: <C7ACECCE-ACED-44D0-BD29-22D9D8FB9941@jabberwocky.com>
To: grub-devel@gnu.org, syslinux@zytor.com
Mime-Version: 1.0 (Mac OS X Mail 8.2 \(2098\))
X-Mailer: Apple Mail (2.2098)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 173.9.29.57
Cc: Andrei Borzenkov <arvidjaar@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 23 Apr 2015 14:23:29 -0000

Hello,

Pardon the cross-post to two lists, but this problem seems to lie in a =
somewhat gray area between grub2 and memdisk.  Basically, the problem is =
this: it used to be possible to boot a compressed ISO image via memdisk =
and grub legacy, but this no longer works with grub2.

Here's the setup: Two machines, both with 4GiB of RAM.  The only =
difference between the two is that one is using grub legacy (0.97) and =
the other is using grub2 (2.02).  I am using memdisk from syslinux 4.02 =
(though for completeness I also tried 4.05 and 6.03, with the same =
results).  The ISO image itself is 3388047 bytes gzip compressed and =
9394176 bytes uncompressed.

The grub legacy configuration:

   title boot ISO image
           kernel /memdisk iso
           initrd /my-image.iso.gz

The grub2 configuration:

   menuentry 'boot ISO image' {
     linux16 /memdisk iso
     initrd16 /my-image.iso.gz
   }

If anyone would like to see it, the sample gzip-compressed ISO image is=01=
 at http://www.jabberwocky.com/my-image.iso.gz

Now to the problem: When booting the box with grub 0.97, it works.  The =
ISO boots and the right things happen.  Here's the output from memdisk:

  Ramdisk at 0x37cb4000, length 0x0033b28f
  gzip image: decompressed addr 0xbf5fa800, len 0x008f5800: ok

When booting the box with grub2 2.02, it does not work.  The error is:

  Ramdisk at 0x37979000, length 0x0033b290
  gzip image: decompressed addr 0xbfff7000, len 0x00008f58: failed
  Decompression error: output buffer overrun

I'm not sure if this is related to the problem, but note the length in =
the "Ramdisk" line from grub legacy is one byte shorter than the length =
from grub2.  Also note that the length given in the "gzip image" line is =
shifted one byte to the left in the grub legacy version (i.e. it's =
exactly 0x100 times larger).

1) I have tried this with memdisk from syslinux 4.02, 4.05, and 6.03 =
with the same results each time.
2) Changing the level of compression (i.e. gzip -1 instead of gzip -9) =
does not make a difference.
3) This works fine with an uncompressed image with grub2.  This also =
works fine with a zip-compressed image with grub2.  It only seems to =
fail with a gzip-compressed image with grub2.

Andrei Borzenkov kindly analyzed the image and suggested I contact both =
the syslinux and grub groups as he has a notion of what went wrong.  =
Andrei, can you fill in anything I missed?

Thanks,

David


