Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gDWmz-0002oW-Rh
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2018 11:34:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45982)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=8231605b5=roger.pau@citrix.com>)
	id 1gDWmx-0002oE-Vi
	for grub-devel@gnu.org; Fri, 19 Oct 2018 11:34:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=8231605b5=roger.pau@citrix.com>)
	id 1gDWmt-0006Cd-Sj
	for grub-devel@gnu.org; Fri, 19 Oct 2018 11:34:11 -0400
Received: from smtp.ctxuk.citrix.com ([185.25.65.24]:24474
	helo=SMTP.EU.CITRIX.COM)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=8231605b5=roger.pau@citrix.com>)
	id 1gDWmt-00065Q-JL
	for grub-devel@gnu.org; Fri, 19 Oct 2018 11:34:07 -0400
X-IronPort-AV: E=Sophos;i="5.54,400,1534809600"; d="scan'208";a="80694826"
Date: Fri, 19 Oct 2018 16:33:27 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@citrix.com>
To: Juergen Gross <jgross@suse.com>
CC: <grub-devel@gnu.org>, <hans@knorrie.org>, <phcoder@gmail.com>,
	<daniel.kiper@oracle.com>, <xen-devel@lists.xen.org>
Subject: Re: [Xen-devel] [PATCH v2 08/18] xen: add basic hooks for PVH in
	current code
Message-ID: <20181019153327.giznmhrlxxjjmjsb@mac.bytemobile.com>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-9-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-9-jgross@suse.com>
User-Agent: NeoMutt/20180716
X-ClientProxiedBy: AMSPEX02CAS01.citrite.net (10.69.22.112) To
	AMSPEX02CL02.citrite.net (10.69.22.126)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 185.25.65.24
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
X-List-Received-Date: Fri, 19 Oct 2018 15:34:12 -0000

On Tue, Oct 09, 2018 at 01:03:07PM +0200, Juergen Gross wrote:
> Add the hooks to current code needed for Xen PVH.
> 
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
>  grub-core/kern/i386/xen/pvh.c         | 36 +++++++++++++++++++++++++++++++++++
>  grub-core/kern/i386/xen/startup_pvh.S | 29 ++++++++++++++++++++++++++++
>  grub-core/kern/xen/init.c             |  6 ++++++
>  include/grub/i386/xenpvh/kernel.h     | 30 +++++++++++++++++++++++++++++
>  include/grub/xen.h                    |  6 ++++++
>  5 files changed, 107 insertions(+)
>  create mode 100644 grub-core/kern/i386/xen/pvh.c
>  create mode 100644 grub-core/kern/i386/xen/startup_pvh.S
>  create mode 100644 include/grub/i386/xenpvh/kernel.h
> 
> diff --git a/grub-core/kern/i386/xen/pvh.c b/grub-core/kern/i386/xen/pvh.c
> new file mode 100644
> index 000000000..182ef95f9
> --- /dev/null
> +++ b/grub-core/kern/i386/xen/pvh.c
> @@ -0,0 +1,36 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2011  Free Software Foundation, Inc.

Isn't this header (and the ones below) kind of off at least year
wise?

Roger.

