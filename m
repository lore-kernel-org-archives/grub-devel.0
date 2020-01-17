Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1isQlO-0003i0-VU
	for mharc-grub-devel@gnu.org; Fri, 17 Jan 2020 07:30:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:41863)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1isQlL-0003dy-KM
 for grub-devel@gnu.org; Fri, 17 Jan 2020 07:30:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1isQlI-0008Nb-RW
 for grub-devel@gnu.org; Fri, 17 Jan 2020 07:30:07 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:50642)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1isQlI-0008I0-Fw
 for grub-devel@gnu.org; Fri, 17 Jan 2020 07:30:04 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33524 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1939356AbgAQMKJ (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 17 Jan 2020 13:10:09 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 17 Jan 2020 13:10:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Dagnelie <pcd@delphix.com>
Cc: grub-devel@gnu.org, luizluca@gmail.com
Subject: Re: ZFS grubenv write support
Message-ID: <20200117121006.irkljmsrp26wce3z@tomti.i.net-space.pl>
References: <CAJ-UWOfEWqU+01erPbZ5OSUrjCY7XqPWtFreRU-jOPToP5erWw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJ-UWOfEWqU+01erPbZ5OSUrjCY7XqPWtFreRU-jOPToP5erWw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 17 Jan 2020 12:30:09 -0000

Hi Paul,

On Mon, Jan 13, 2020 at 04:03:34PM -0800, Paul Dagnelie wrote:
> Hey all,
>
> I'm interested in trying to enable support for boot-time modification of
> the grubenv file on ZFS and other non-standard filesystems that don't
> necessarily work today. I have a proposed design, and I was wondering if
> you all would be interested in it. I'd be implementing it and testing it
> myself, my main goal was to try to make sure that after doing so, the
> community would be interested in integrating it. This has the dual
> advantage of allowing everyone using ZFS and other filesystems to benefit
> from it, and also making it so I don't have to maintain a fork indefinitely.
>
> The proposal is that rather than always opening the grubenv file and
> reading it using the normal file API, we can add a function (or functions)
> to the fs struct that allows a filesystem to advertise that it needs to use
> special logic to handle writable files. Then the grubenv file can be stored
> in a special location (probably one of that padding areas in the label,
> which is where the FreeBSD loader stores some boot data in zfs) where it
> can be written safely by the bootloader without harming the checksum tree
> in ZFS. The GRUB code would need to change to invoke the special "Please
> let the fs handle this writable file" logic (which would have open, read,
> and write functions) for filesystems that have them available, but this
> should be extensible to other CoW or sparse filesystems like BTRFS. If a
> filesystem doesn't advertise that logic, GRUB would fall back to using the
> currently file-based logic.

In general I like the idea. Though I would like to have this
configurable by user if possible (some FSes may support traditional
grubenv and special regions for boot loaders). I would also take into
account Luiz's comments. UEFI variables? Seems interesting at first
sight. Though it may have some limitations.

> An alternative proposal that I found slightly less elegant but would
> involve fewer invasive changes is to just modify the zfs grub logic to
> check if it's opening the grubenv file, and if so divert to special read
> and open logic that would access this padding area. This would involve
> hardcoding the grubenv file name in the ZFS code, but I figured I would
> mention it as a possibility in case it was preferred for other reasons.

Please do not do that.

And please CC relevant FS people if you post patches.

Daniel

