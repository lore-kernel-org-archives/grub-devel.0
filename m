Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XkETH-00042p-DL
	for mharc-grub-devel@gnu.org; Fri, 31 Oct 2014 11:50:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51418)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XkERp-0006XQ-9Y
	for grub-devel@gnu.org; Fri, 31 Oct 2014 11:50:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xjp3d-0002Tf-RU
	for grub-devel@gnu.org; Thu, 30 Oct 2014 08:42:31 -0400
Received: from mail-qa0-x22b.google.com ([2607:f8b0:400d:c00::22b]:50288)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xjp3d-0002TK-O3
	for grub-devel@gnu.org; Thu, 30 Oct 2014 08:42:29 -0400
Received: by mail-qa0-f43.google.com with SMTP id j7so3691808qaq.30
	for <grub-devel@gnu.org>; Thu, 30 Oct 2014 05:42:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=eafGSzPw/hZ6SO7Z/1O8wvPkJOhjvmLjOO2BWqUL/+Y=;
	b=Q467F/IiaiGgV3I/+D20hIyIGGZtfdUdna6bywq/OLngkJE+FySj/haPnTqypbJQP+
	qTZylIBdTbLMNrXbrfpz1NWsl3+KrftRUacsXZQP+cAG/1mOadLdUj/MdEsWPov4bJzI
	eSVRSlRfJ5TLUt1gXMipL8WQeBmM1zuTyC/7zRAFZltDFz4v3OrbqBeq3wfZFMVOIM75
	WbEtrx+dEMFeQ+RH7Azp9U4fZWL0WzGvuDmgyCMj7zfuGIB6qh6fczaLMfIxIr7nE+L8
	5Fofmt0rB+lr/wm0R+bGDqp7MqWoFTtolFcnDUw8u1ktu47+vb3+AVWEGmHg5YOWC8Ru
	wbVg==
MIME-Version: 1.0
X-Received: by 10.224.119.143 with SMTP id z15mr10485552qaq.49.1414672949135; 
	Thu, 30 Oct 2014 05:42:29 -0700 (PDT)
Received: by 10.140.225.136 with HTTP; Thu, 30 Oct 2014 05:42:29 -0700 (PDT)
In-Reply-To: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
References: <20141030083243.GA7083@linux-dsax.tai.apac.novell.com>
Date: Thu, 30 Oct 2014 15:42:29 +0300
Message-ID: <CAA91j0UzByopA2oimUwba=bcuOcU47XHq1Leb8+CvbYTvWK5Fg@mail.gmail.com>
Subject: Re: workaround install boot on btrfs with windows partition scheme
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::22b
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
X-List-Received-Date: Fri, 31 Oct 2014 15:50:33 -0000

On Thu, Oct 30, 2014 at 11:32 AM, Michael Chang <mchang@suse.com> wrote:
> Many shipped Windows created it's first partition aligned in 63
> (cylinder) and therefore can't offer enough room for core.img. Even
> worse the partitions has been created as logical.
>
>  > sudo /sbin/fdisk -l
> Disk /dev/sda: 64.4 GB, 64424509440 bytes, 125829120 sectors
> Units = sectors of 1 * 512 = 512 bytes
> Sector size (logical/physical): 512 bytes / 512 bytes
> I/O size (minimum/optimal): 512 bytes / 512 bytes
> Disk label type: dos
> Disk identifier: 0x0001c622
>
>    Device Boot      Start         End      Blocks   Id  System
>    /dev/sda1              63     2056319     1028128+   b  W95 FAT32
>    /dev/sda2   *     2058240   125829119    61885440    f  W95 Ext'd
>    (LBA)
>    /dev/sda5         2060288     5302271     1620992   82  Linux swap /
>    Solaris
>    /dev/sda6         5304320    47247359    20971520   83  Linux
>    /dev/sda7        47249408   125804543    39277568   83  Linux
>
> This leaves us currently no option to succeed in installation if boot is
> on btrfs, or any other filesystems that block lists can't be used and
> core.img must be embedded in order to be reliably addressed.
>
> The attached patch try to workaround this scenario by placing the core.img
> in filesystem's (btrfs) bootloader embedding area if available to overcome
> the too small MBR gap which gets loaded by boot.img placed in MBR.
>
> Please kindly review the patch or suggests for how to fix this scenario
> sanely.
>

Well, I suggested something similar a way back

http://marc.info/?t=139175229300004&r=1&w=2

I still believe this is more flexible; in particular, /boot/grub on
btrfs has problems with unwritable grubenv (quite a few people are hit
by this now, when openSUSE defaults to single btrfs partition) so
having separate /boot as ext2 makes sense.

Your approach looks too special cased for default (open)SUSE configuration.

