Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHrNd-0005rH-4Y
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2020 11:58:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58144)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jHrNa-0005pF-3w
 for grub-devel@gnu.org; Fri, 27 Mar 2020 11:58:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jHrNZ-0003IK-41
 for grub-devel@gnu.org; Fri, 27 Mar 2020 11:58:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38100)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jHrNY-0003AE-P5
 for grub-devel@gnu.org; Fri, 27 Mar 2020 11:58:41 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59662 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1947721AbgC0P6f (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 27 Mar 2020 16:58:35 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 27 Mar 2020 16:58:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Subject: Re: [PATCH] grub.d: Use linuxefi and initrdefi commands if platform
 is efi
Message-ID: <20200327155833.57xjukg6u7ewxons@tomti.i.net-space.pl>
References: <20200323115315.5941-1-tianjia.zhang@linux.alibaba.com>
 <20200325173854.epmdabeb7lo2uayt@tomti.i.net-space.pl>
 <20200327144409.GB10576@char.us.oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200327144409.GB10576@char.us.oracle.com>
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
X-List-Received-Date: Fri, 27 Mar 2020 15:58:43 -0000

On Fri, Mar 27, 2020 at 10:44:09AM -0400, Konrad Rzeszutek Wilk wrote:
> On Wed, Mar 25, 2020 at 06:38:54PM +0100, Daniel Kiper wrote:
> > On Mon, Mar 23, 2020 at 07:53:15PM +0800, Tianjia Zhang wrote:
> > > When the platform is EFI platform, use 'linuxefi' and 'initrdefi'
> > > commands instead of 'linux' and 'initrd'.
> > >
> > > Signed-off-by: Jia Zhang <zhang.jia@linux.alibaba.com>
> > > Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
> >
> > Sorry, NAK! We do not want more "linuxefi" kinda commands in the GRUB upstream.
>
> Are you saying that the existing 'linux' and 'initrd' should be fixed
> to work under EFI?

Exactly, this is the plan for after 2.06 release.

Daniel

