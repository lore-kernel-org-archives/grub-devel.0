Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iaiMI-0002fc-2V
	for mharc-grub-devel@gnu.org; Fri, 29 Nov 2019 10:39:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53069)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iaiMF-0002bz-3R
 for grub-devel@gnu.org; Fri, 29 Nov 2019 10:39:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iaiM8-0003TD-Ur
 for grub-devel@gnu.org; Fri, 29 Nov 2019 10:38:55 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:55735)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iaiM8-0003Oh-IM
 for grub-devel@gnu.org; Fri, 29 Nov 2019 10:38:52 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50530 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S999557AbfK2Piu (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 29 Nov 2019 16:38:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 29 Nov 2019 16:38:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: David Sterba <dave@jikos.cz>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/1] btrfs: add support for new raid1c34 profiles
Message-ID: <20191129153847.zbtrxwo2vr4vh2lr@tomti.i.net-space.pl>
References: <cover.1572879417.git.dsterba@suse.com>
 <b69361bef0534a348a498ea51d655b02fcf4a550.1572879417.git.dsterba@suse.com>
 <20191105121841.hikaxyfj3dh46rvm@tomti.i.net-space.pl>
 <20191127125656.GD9344@twin.jikos.cz>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191127125656.GD9344@twin.jikos.cz>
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
X-List-Received-Date: Fri, 29 Nov 2019 15:39:01 -0000

On Wed, Nov 27, 2019 at 01:56:56PM +0100, David Sterba wrote:
> On Tue, Nov 05, 2019 at 01:18:41PM +0100, Daniel Kiper wrote:
> > On Mon, Nov 04, 2019 at 05:23:22PM +0100, David Sterba wrote:
> > > There are new 3- and 4-copy variants of RAID1, estimated to be merged to
> > > kernel 5.5. Add the two new profiles to the list of recognized ones. As
> > > this builds on the same code as RAID1, only the redundancy level needs
> > > to be adjusted, the rest is done by the existing code.
> > >
> > > Signed-off-by: David Sterba <dsterba@suse.com>
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> but I will apply it
> > if patches are in Linux kernel 5.5 (or later). So, please drop me a line
> > when it happens.
>
> FYI, the kernel code has been merged, first milestone will be 5.5-rc1
> in a week o so.

Great! I will merge this patch next week or so.

Daniel

