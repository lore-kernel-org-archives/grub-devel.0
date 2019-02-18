Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gvpME-0002gF-GH
	for mharc-grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:42 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38455)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gvpMB-0002dr-B4
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gvpMA-0003X8-7Z
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:39 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43493)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gvpM9-0003Nh-Qv
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:38 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57268 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1896528AbfBRTIs (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 18 Feb 2019 20:08:48 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 18 Feb 2019 20:08:45 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH v2] Add travis-ci config file
Message-ID: <20190218190845.mmqloktqmaeorq36@tomti.i.net-space.pl>
References: <20190214131228.32415-1-agraf@suse.de>
	<20190218185735.uqhmrf524pafkl2s@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190218185735.uqhmrf524pafkl2s@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Mon, 18 Feb 2019 20:17:40 -0000

On Mon, Feb 18, 2019 at 07:57:35PM +0100, Daniel Kiper wrote:
> On Thu, Feb 14, 2019 at 02:12:28PM +0100, Alexander Graf wrote:

[...]

> > +  - mkdir /tmp/cross
> > +  # results in binaries like /tmp/cross/gcc-8.1.0-nolibc/ia64-linux/bin/ia64-linux-gcc
> > +  - for i in $CROSS_TARGETS; do
> > +        ( cd /tmp/cross; wget -O - https://mirrors.edge.kernel.org/pub/tools/crosstool/files/bin/x86_64/8.1.0/x86_64-gcc-8.1.0-nolibc-$i.tar.xz | xzcat | tar x );
>
> Should not we add e.g. -t 3 to wget command line?
>
> s/mirrors.edge.kernel.org/mirrors.kernel.org/?
> s/xzcat | tar x/tar xJ/
>
> And should not we verify signatures of
> x86_64-gcc-8.1.0-nolibc-$i.tar.xz?
>
> And why we need "(...)", brackets here?

https://mirrors.edge.kernel.org/pub/tools/crosstool/ says:
  These compilers are only functional for kernel builds, they cannot be
  used to build userspace code. For complete toolchains, go to
  https://toolchains.bootlin.com/

We build userspace code. So, maybe this is not the best fit for us.

Daniel

