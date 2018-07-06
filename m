Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbTWj-00089t-4B
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 12:24:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39958)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbTWh-00088T-8i
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:24:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbTWg-0008OG-3I
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:24:07 -0400
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:55821)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fbTWf-0008Nv-S0
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:24:06 -0400
Received: by mail-wm0-x241.google.com with SMTP id v16-v6so15440374wmv.5
	for <grub-devel@gnu.org>; Fri, 06 Jul 2018 09:24:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=XdjvoMnT/qIMyOSBChLSRIi7yfnw2IvkTb6v/iF0bw4=;
	b=FP1kzrZ5r70oGHAVTmlZSZ/8L5gEos8O5C2InY9L9cBkZ9Une6fJkauGkVaDHX6T1z
	eVpRq8ZQFR4/oyEFSEUZvWPk+Fd0FFo7YrMlp1b1xUuJoY72RaKHEZK8NmyAMaNvrIjT
	qfz5Xyf582Tqtzyt6/Goz2kwmc6jLNnIXXqy0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=XdjvoMnT/qIMyOSBChLSRIi7yfnw2IvkTb6v/iF0bw4=;
	b=FT209ESu03k4Yy4XDBio5R0cC8exSbfUq+/Bmt9H3nDA9zKRH5rOUi65aYwY9q05RM
	jJ3O4rkUeCTMDfyROkpAFaRpia963fJfkZJ1FLkthdrfbDCZI65x/siDtJrfZ49UESyn
	6PsmlNZ0tMUPxKrNNs/f8TusvVpSKUPkLGd7ZK+Ogsi9j3KXeTtJzA8gHDo433ke30nY
	YZdZlBX+Q1oeNprjR2JnwwwnoRCk1eHHtARkaEc2dom2bF7MNojA4gJTB1FAUZPnhFJz
	afC9LXMcU+srFPaoVIZMQi621PIbhj8bjavy0tXp+6OQqviVWTvHnVlp/n325zgh0inv
	QNYA==
X-Gm-Message-State: APt69E2Y++VeasV6YuPjir3FGyjobwutzGSYvQYfKQcIseU6zuIQdhVA
	enuHxiNezQRvzlcOivPD5yB/WA==
X-Google-Smtp-Source: AAOMgpcDpzI5sxl8yvRj7ueqduxDN/+HvE1Sv928WObWB3xrTDgtA0K2gmDQqTaXXfjU7oQwFn/bUw==
X-Received: by 2002:a1c:4c0e:: with SMTP id
	z14-v6mr7526351wmf.89.1530894244883; 
	Fri, 06 Jul 2018 09:24:04 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	i190-v6sm13738435wmd.33.2018.07.06.09.24.03
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 06 Jul 2018 09:24:03 -0700 (PDT)
Date: Fri, 6 Jul 2018 17:24:02 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/6] efi: add grub_efi_get_ram_base() function for arm64
Message-ID: <20180706162402.bmszr7ggrdnwgxdd@bivouac.eciton.net>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-3-leif.lindholm@linaro.org>
	<20180706151227.GN26572@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180706151227.GN26572@olila.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::241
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
X-List-Received-Date: Fri, 06 Jul 2018 16:24:08 -0000

On Fri, Jul 06, 2018 at 05:12:27PM +0200, Daniel Kiper wrote:
> On Wed, Jun 27, 2018 at 06:17:16PM +0100, Leif Lindholm wrote:
> > Since ARM platforms do not have a common memory map, add a helper
> > function that finds the lowest address region with the EFI_MEMORY_WB
> > attribute set in the UEFI memory map.
> >
> > Required for the arm64 efi linux loader to restrict the initrd
> > location to where it will be accessible by the kernel at runtime.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/kern/efi/mm.c | 36 ++++++++++++++++++++++++++++++++++++
> >  include/grub/efi/efi.h  |  3 +++
> >  2 files changed, 39 insertions(+)
> >
> > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > index fd39d23b4..10ffa2c9b 100644
> > --- a/grub-core/kern/efi/mm.c
> > +++ b/grub-core/kern/efi/mm.c
> > @@ -629,3 +629,39 @@ grub_efi_mm_init (void)
> >    grub_efi_free_pages ((grub_addr_t) memory_map,
> >  		       2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
> >  }
> > +
> > +#if defined (__aarch64__)
> > +grub_err_t
> > +grub_efi_get_ram_base(grub_addr_t *base_addr)
> > +{
> > +  grub_efi_memory_descriptor_t *memory_map;
> > +  grub_efi_memory_descriptor_t *desc;
> 
>      grub_efi_memory_descriptor_t *desc, *memory_map;
> 
> > +  grub_efi_uintn_t mmap_size;
> > +  grub_efi_uintn_t desc_size;
> 
>      grub_efi_uintn_t desc_size, mmap_size;
> 
> > +  int ret;
> > +
> > +  mmap_size = grub_efi_find_mmap_size();
> > +
> > +  memory_map = grub_malloc (mmap_size);
> > +  if (! memory_map)
> > +    return GRUB_ERR_OUT_OF_MEMORY;
> > +  ret = grub_efi_get_memory_map (&mmap_size, memory_map, NULL,
> > +				 &desc_size, NULL);
> > +
> > +  if (ret < 1)
> > +    return GRUB_ERR_BUG;
> > +
> > +  for (desc = memory_map, *base_addr = GRUB_UINT_MAX;
> > +       (grub_addr_t) desc < ((grub_addr_t) memory_map + mmap_size);
> > +       desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
> > +    {
> > +      if (desc->attribute & GRUB_EFI_MEMORY_WB)
>            *base_addr = grub_min (*base_addr, desc->physical_start);
> 
> > +	if (desc->physical_start < *base_addr)
> > +	  *base_addr = desc->physical_start;
> > +    }
> 
> And then you can drop these curly brackets.

Sure, I'll fold these changes into v4.

/
    Leif

