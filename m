Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fBGHO-00056L-EG
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2018 04:59:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58558)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fBGHM-00056F-Gd
	for grub-devel@gnu.org; Wed, 25 Apr 2018 04:59:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fBGHJ-0004uw-A7
	for grub-devel@gnu.org; Wed, 25 Apr 2018 04:59:56 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:39602)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fBGHI-0004uN-VB
	for grub-devel@gnu.org; Wed, 25 Apr 2018 04:59:53 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1837633AbeDYI7u (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 25 Apr 2018 10:59:50 +0200
Date: Wed, 25 Apr 2018 10:59:50 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Andrew Jeddeloh <andrew.jeddeloh@redhat.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, mchang@suse.com,
	grub-devel@gnu.org
Subject: Re: What is this grub_disk_read doing in the i386 linux loader?
Message-ID: <20180425085950.GA23202@router-fw-old.local.net-space.pl>
References: <CAK=WzwcneSkrgmOGG2LayQU2+B1dW+k=Gk_mdzXfgJKNuhOPRw@mail.gmail.com>
	<20180424125654.GD13459@router-fw-old.local.net-space.pl>
	<CAK=WzwfhaLEFnwGK6KnmJ9V7GXRG_6UbidFnTpetTFmkks88VQ@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAK=WzwfhaLEFnwGK6KnmJ9V7GXRG_6UbidFnTpetTFmkks88VQ@mail.gmail.com>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Apr 2018 08:59:57 -0000

On Tue, Apr 24, 2018 at 04:08:57PM -0700, Andrew Jeddeloh wrote:
> Thanks for the reply.
>
> I'm not sure I follow. Looking over the 32 bit boot spec, it looks
> like the process is:
>
> 1) zero out linux_params
>  - grub does this
> 2) copy the linux boot params (from 0x1f1) into linux params
>  - grub does this by reading from 0x0 until the end of lh, then
> copying lh+0x1f1 til the end of lh into linux_headers [4][5]
> 3) Do the read/write/modify operations that would happen for a 16 bit boot
> 4) calculate the end of the the setup header
>  - grub does not do this and I think assumes its just the end of the
> linux_params struct

As Michael said, "0x0202 + byte value at offset 0x0201" is your friend.

> 5) fill out the rest of the setup header things from the zero page doc [6]
>  - AFAICT this isn't meant to be read from the kernel image, but
> instead filled out by bootloader or left as zero

AIUI it is. Please look above.

>    - It looks like the current code is trying to do this but is just
> assuming the end is at the end of linux_params.

This is wrong due to grub_e820_mmap.

>  - Looking over the items in the zero page doc, there doesn't seem to
> be anything that the kernel could supply a useful "default" value.

GRUB have to load the rest of Linux header into linux_params.
Current math is wrong and have to be fixed. Please look above
and think about newer versions of Linux headers which GRUB is
not aware of.

> As I understand it, the read is not harmful (as it just gets
> overwritten by the bootloader later) but also not needed. Is this your
> understanding?

This read is needed, however, math has to be fixed. Additionally,
I think that you can take a look at SYSLINUX and do something
similar in GRUB.

> I'll definitely submit a patch upstream once I figure out what should
> be going on.

Great! Thanks!

Daniel

