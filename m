Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d6FaB-0001sm-Qh
	for mharc-grub-devel@gnu.org; Thu, 04 May 2017 08:10:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60172)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sstabellini@kernel.org>) id 1d61Hh-0000jA-1R
	for grub-devel@gnu.org; Wed, 03 May 2017 16:54:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sstabellini@kernel.org>) id 1d61Hd-0003QV-Hz
	for grub-devel@gnu.org; Wed, 03 May 2017 16:54:05 -0400
Received: from mail.kernel.org ([198.145.29.136]:47452)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <sstabellini@kernel.org>)
	id 1d61Hd-0003PS-Bz
	for grub-devel@gnu.org; Wed, 03 May 2017 16:54:01 -0400
Received: from mail.kernel.org (localhost [127.0.0.1])
	by mail.kernel.org (Postfix) with ESMTP id 209AF202C8;
	Wed,  3 May 2017 20:53:59 +0000 (UTC)
Received: from [10.149.184.130] (unknown [99.165.194.18])
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by mail.kernel.org (Postfix) with ESMTPSA id 67785202B8;
	Wed,  3 May 2017 20:53:57 +0000 (UTC)
Date: Wed, 3 May 2017 13:53:55 -0700 (PDT)
From: Stefano Stabellini <sstabellini@kernel.org>
X-X-Sender: sstabellini@sstabellini-ThinkPad-X260
To: Andrew Cooper <andrew.cooper3@citrix.com>
cc: fu.wei@linaro.org, dkiper@net-space.pl, grub-devel@gnu.org, 
	arvidjaar@gmail.com, phcoder@gmail.com, xen-devel@lists.xensource.com, 
	jcm@redhat.com, leif.lindholm@linaro.org, julien.grall@arm.com, 
	sstabellini@kernel.org, linaro-uefi@lists.linaro.org
Subject: Re: [Xen-devel] [PATCH v7 2/3] * util/grub.d/20_linux_xen.in: Add
	xen_boot command support for aarch64
In-Reply-To: <680df766-68fa-4506-837b-48906594a6c2@citrix.com>
Message-ID: <alpine.DEB.2.10.1705031346040.9240@sstabellini-ThinkPad-X260>
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-3-fu.wei@linaro.org>
	<680df766-68fa-4506-837b-48906594a6c2@citrix.com>
User-Agent: Alpine 2.10 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
X-Virus-Scanned: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 198.145.29.136
X-Mailman-Approved-At: Thu, 04 May 2017 08:10:06 -0400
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
X-List-Received-Date: Wed, 03 May 2017 20:54:06 -0000

On Wed, 3 May 2017, Andrew Cooper wrote:
> On 02/05/17 08:06, fu.wei@linaro.org wrote:
> > From: Fu Wei <fu.wei@linaro.org>
> >
> > This patch adds the support of xen_boot command for aarch64:
> >     xen_hypervisor
> >     xen_module
> > These two commands are only for aarch64, since it has its own protocol and
> > commands to boot xen hypervisor and Dom0, but not multiboot.
> >
> > For other architectures, they are still using multiboot and module
> > commands.
> >
> > Signed-off-by: Fu Wei <fu.wei@linaro.org>
> 
> Sorry if I am jumping in late and asking awkward questions, but what is
> special about Xen/aarch64 here?  Why is it using a non-standard entry
> mechanism?

Multiboot is not available on ARM. The boot protocol we have on ARM is
FDT based:

http://xenbits.xen.org/gitweb/?p=xen.git;a=blob;f=docs/misc/arm/device-tree/booting.txt

We often refer to it as "multiboot for arm" but in fact it is not
related to the x86 multiboot in any way.

In Grub, the two protocols (multiboot and
docs/misc/arm/device-tree/booting.txt) are kept clearly distinct
(55A687E5.4070106@gmail.com). Hence, the need for this patch.

