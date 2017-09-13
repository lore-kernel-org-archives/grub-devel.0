Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ds3Ev-0006lp-A0
	for mharc-grub-devel@gnu.org; Wed, 13 Sep 2017 04:41:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47209)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ds3Et-0006kQ-Ek
	for grub-devel@gnu.org; Wed, 13 Sep 2017 04:41:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ds3Es-0001WX-7h
	for grub-devel@gnu.org; Wed, 13 Sep 2017 04:41:43 -0400
Received: from mail-wr0-x229.google.com ([2a00:1450:400c:c0c::229]:34089)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ds3Er-0001UW-Va
	for grub-devel@gnu.org; Wed, 13 Sep 2017 04:41:42 -0400
Received: by mail-wr0-x229.google.com with SMTP id v109so27192765wrc.1
	for <grub-devel@gnu.org>; Wed, 13 Sep 2017 01:41:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=lyGZ77hNfUkZtLZj99AQdfGOopLRv4VrseENyqHj9W8=;
	b=LmBq6oURzWVUKCcm/S1+z4TbnesRviiPrDXlTxaeYS3eASyWkF7yHQDVjbvNvmdpkf
	SZ/nr4Ie0sPTANYfpdmjIgB8sYu/CNVIpcHWlvPFFJWKCrNof3fBobxtYLiALAt0NqWs
	gWpK40wDknusa7pWt8nCzgt3LYi/T+/AFVmSQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=lyGZ77hNfUkZtLZj99AQdfGOopLRv4VrseENyqHj9W8=;
	b=i3kdyHCNfsqkInt7DWeWPcCn0yHMy52yROiW9fjwXguK+puYV6zWnC9ylfoUdL73hy
	TGtlxtor3sEjkoXf+ajOCBDssnRw3Ci7QZVyU2vCwcC2bh4AS30d5CS0i+d23ldGhPwR
	QTC8ljO29p26obg8u7f9L/5WCxG8ANcPlR0MGRVJ6aCkuGJtPz2jmEGBA24dpkd2VdZh
	4tILD+fP9oKKIc31kh/7B6aFidR6h7FdEgJpZw41LyBd28VsXkA8rDkBNuTxDIlK4EC+
	+q6JkcvEBeGkNKvbuZ3SE1mUHXZkf1IUC0fAUSLYVAv2cyUVyy+pdU/wA6c+cwaW31a9
	5Rzw==
X-Gm-Message-State: AHPjjUjeEdP7KMOtzwPjkS4wPcoErEb+6IEUus/4kt8yLiaWSeuEDpMd
	Kz7/PStQcTKvbxdY
X-Google-Smtp-Source: ADKCNb5rK+66FTgEOOnJRLR+bo9ecmJ20TFE8/09aUWJXdNuqSKqOvPriqINkjVagvLahdaSx/iN5g==
X-Received: by 10.223.171.167 with SMTP id s36mr15797973wrc.256.1505292099466; 
	Wed, 13 Sep 2017 01:41:39 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	r15sm7498402wrc.30.2017.09.13.01.41.38
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 13 Sep 2017 01:41:38 -0700 (PDT)
Date: Wed, 13 Sep 2017 09:41:37 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH 3/4] efi: add central copy of grub_efi_find_mmap_size
Message-ID: <20170913084136.4dcekh7ybgticotq@bivouac.eciton.net>
References: <20170905204114.9462-1-leif.lindholm@linaro.org>
	<20170905204114.9462-4-leif.lindholm@linaro.org>
	<20170913043911.GC17930@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170913043911.GC17930@router-fw-old.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::229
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
X-List-Received-Date: Wed, 13 Sep 2017 08:41:44 -0000

On Wed, Sep 13, 2017 at 06:39:11AM +0200, Daniel Kiper wrote:
> On Tue, Sep 05, 2017 at 09:41:13PM +0100, Leif Lindholm wrote:
> > There are several implementations of this function in the tree.
> > Add a central version in grub-core/efi/mm.c.
> >
> > Taken from grub-core/loader/i386/linux.c, changing some hard-coded constants
> > to use macros from efi/memory.h.
> 
> I am OK with the idea but...
> 
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/kern/efi/mm.c | 47 +++++++++++++++++++++++++++++++++++++++++++++++
> >  include/grub/efi/efi.h  |  1 +
> >  2 files changed, 48 insertions(+)
> >
> > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > index ac2a4c556..8795aa1e0 100644
> > --- a/grub-core/kern/efi/mm.c
> > +++ b/grub-core/kern/efi/mm.c
> > @@ -218,6 +218,53 @@ grub_efi_finish_boot_services (grub_efi_uintn_t *outbuf_size, void *outbuf,
> >    return GRUB_ERR_NONE;
> >  }
> >
> > +/* To obtain the UEFI memory map, we must pass a buffer of sufficient size
> > +   to hold the entire map. This function returns a sane start value for
> > +   buffer size.  */
> > +grub_efi_uintn_t
> > +grub_efi_find_mmap_size (void)
> > +{
> > +  static grub_efi_uintn_t mmap_size = 0;
> > +
> > +  if (mmap_size != 0)
> > +    return mmap_size;
> 
> What will happen if memory will be fragmented further after this call
> and number of memory map entries increases above mmap_size?

Oh, that is completely broken, but there is no functional change
introduced by this patch.

I was just hoping there was some point at which I could stop fixing
the world in order to get to the point where upstream grub is able to
boot on arm64 systems with large amounts of memory, or holes in the
memory map.

A journey I commenced on February 28th this year:
http://lists.gnu.org/archive/html/grub-devel/2017-02/msg00156.html

I note that this patch was in itself triggered by your feedback on
"efi: add grub_efi_get_dram_base() function for arm*" on 27 July.

/
    Leif

> > +  mmap_size = 1 * GRUB_EFI_PAGE_SIZE;
> > +  while (1)
> > +    {
> > +      int ret;
> > +      grub_efi_memory_descriptor_t *mmap;
> > +      grub_efi_uintn_t desc_size;
> > +      grub_efi_uintn_t cur_mmap_size = mmap_size;
> > +
> > +      mmap = grub_malloc (cur_mmap_size);
> > +      if (! mmap)
> > +	return 0;
> > +
> > +      ret = grub_efi_get_memory_map (&cur_mmap_size, mmap, 0, &desc_size, 0);
> > +      grub_free (mmap);
> > +
> > +      if (ret < 0)
> > +	{
> > +	  grub_error (GRUB_ERR_IO, "cannot get memory map");
> > +	  return 0;
> > +	}
> > +      else if (ret > 0)
> > +	break;
> > +
> > +      if (mmap_size < cur_mmap_size)
> > +	mmap_size = cur_mmap_size;
> > +      mmap_size += GRUB_EFI_PAGE_SIZE;
> > +    }
> > +
> > +  /* Increase the size a bit for safety, because GRUB allocates more on
> > +     later, and EFI itself may allocate more.  */
> > +  mmap_size += 3 * GRUB_EFI_PAGE_SIZE;
> > +
> > +  mmap_size = ALIGN_UP (mmap_size, GRUB_EFI_PAGE_SIZE);
> 
> I prefer if you do something like that:
> 
> map_size = 0;
> 
> if (grub_efi_get_memory_map (&map_size, NULL, NULL, &desc_size, 0) < 0)
> {
>   grub_error (GRUB_ERR_IO, "cannot get EFI memory map size");
>   return 0;
> }
> 
> return ALIGN_UP (map_size + GRUB_EFI_PAGE_SIZE, GRUB_EFI_PAGE_SIZE);
> 
> Daniel

