Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gNEZ7-00025s-U8
	for mharc-grub-devel@gnu.org; Thu, 15 Nov 2018 05:08:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47238)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=850bb4f4b=roger.pau@citrix.com>)
	id 1gNEZ5-00023U-Cl
	for grub-devel@gnu.org; Thu, 15 Nov 2018 05:08:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=850bb4f4b=roger.pau@citrix.com>)
	id 1gNEZ0-0003Kz-Dj
	for grub-devel@gnu.org; Thu, 15 Nov 2018 05:07:59 -0500
Received: from smtp.ctxuk.citrix.com ([185.25.65.24]:26695
	helo=SMTP.EU.CITRIX.COM)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=850bb4f4b=roger.pau@citrix.com>)
	id 1gNEYz-00032Y-Sa
	for grub-devel@gnu.org; Thu, 15 Nov 2018 05:07:54 -0500
X-IronPort-AV: E=Sophos;i="5.56,236,1539648000"; d="scan'208";a="81896126"
Date: Thu, 15 Nov 2018 11:07:13 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@citrix.com>
To: Juergen Gross <jgross@suse.com>
CC: <grub-devel@gnu.org>, <hans@knorrie.org>, <phcoder@gmail.com>,
	<daniel.kiper@oracle.com>, <xen-devel@lists.xen.org>
Subject: Re: [Xen-devel] [PATCH v4 14/19] xen: init memory regions for PVH
Message-ID: <20181115100713.srzjz63mke433wsi@mac>
References: <20181102123738.16395-1-jgross@suse.com>
	<20181102123738.16395-15-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20181102123738.16395-15-jgross@suse.com>
User-Agent: NeoMutt/20180716
X-ClientProxiedBy: AMSPEX02CAS02.citrite.net (10.69.22.113) To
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
X-List-Received-Date: Thu, 15 Nov 2018 10:08:00 -0000

On Fri, Nov 02, 2018 at 01:37:33PM +0100, Juergen Gross wrote:
> Add all usable memory regions to grub memory management and add the
> needed mmap iterate code, which will be used by grub core (e.g.
> grub-core/lib/relocator.c or grub-core/mmap/mmap.c).
> 
> As we are running in 32-bit mode don't add memory above 4GB.
> 
> Signed-off-by: Juergen Gross <jgross@suse.com>
> ---
>  grub-core/kern/i386/xen/pvh.c | 35 +++++++++++++++++++++++++++++++++++
>  1 file changed, 35 insertions(+)
> 
> diff --git a/grub-core/kern/i386/xen/pvh.c b/grub-core/kern/i386/xen/pvh.c
> index d74301f92..67952ea91 100644
> --- a/grub-core/kern/i386/xen/pvh.c
> +++ b/grub-core/kern/i386/xen/pvh.c
> @@ -299,6 +299,30 @@ grub_xen_set_mmap (void)
>  		      (grub_uint32_t) (&memmap), 0, 0, 0, 0);
>  }
>  
> +static void
> +grub_xen_mm_init_regions (void)
> +{
> +  grub_uint64_t modend, from, to;
> +  unsigned int i;
> +
> +  modend = grub_modules_get_end ();
> +
> +  for (i = 0; i < nr_map_entries; i++)
> +    {
> +      if (map[i].type != GRUB_MEMORY_AVAILABLE)
> +        continue;
> +      from = map[i].addr;
> +      to = from + map[i].len;
> +      if (from < modend)
> +        from = modend;
> +      if (from >= to || from >= 0x100000000ULL)
> +        continue;
> +      if (to > 0x100000000ULL)
> +        to = 0x100000000ULL;

In previous patches you have used 1ULL << 32 which I think I prefer.
Overall I would consider introducing a GB(X) macro, so that you can
use GB(4) in order to make this even clearer.

Thanks, Roger.

