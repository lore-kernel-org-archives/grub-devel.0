Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbTgJ-0003tO-An
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 12:34:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbTgG-0003st-0b
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:34:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbTgF-0006fd-19
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:34:00 -0400
Received: from mail-wm0-x244.google.com ([2a00:1450:400c:c09::244]:34467)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fbTgE-0006eQ-Q5
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:33:58 -0400
Received: by mail-wm0-x244.google.com with SMTP id s13-v6so4857035wmc.1
	for <grub-devel@gnu.org>; Fri, 06 Jul 2018 09:33:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=m95bW49p1xRakOhDNPvepj/LRoXW4hVXLK006vi9xNc=;
	b=KF4ELVeOOYL0+xpvA0Ivz8ME5EThMpyCVkJVYMMr0mESl1+W67pP4oAr7Yi1O+wQTr
	lRS1mWKvNBl2pLdAbI3Argw6YQaiWfQ54966VK84uvA51qrL5RQtDqCQVEz53ht/FdzZ
	XyuEugdkHa0sF6RXe7G04uJAofOZ1F3B/e0Lo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=m95bW49p1xRakOhDNPvepj/LRoXW4hVXLK006vi9xNc=;
	b=Ve+lH9YQfkq+cKFs4gWFy1ByYOit+9UuCv9CuQ8aFXcUdTaA8eaI93d0kyWG8VY5yv
	zg5REeiN0JPDmRb4Z6Shr29OxL2kdv3dhBzud3x8DFQVfEpSm1TQXu1latn//0iqEAaL
	CAZWARtg/8yY/7Np8au+d1YxZIjYb0YyLeRK13oWbdiMtvAFoqVyn03YDeRxlpRMtSMl
	JHbUsp9s9sDivixBQAA0aM7QhMdd/V7D813z1+W4axNNT2fRJcNOi/ZCeJLvI6cmZFWk
	MsWaCfNbaPBgJ+Z8n88r9KQn1GlX4k9f7RI1MA/n6vUHE2ICxlDabGacJAaxYpDxHuHr
	mKAg==
X-Gm-Message-State: APt69E0wYXHjdpy7scjSVVPv9nomGEGmnNRYXr5fG3jEArYpWXb3acwy
	NOFLTje1EsKOtx2pI+EAuEfb+A==
X-Google-Smtp-Source: AAOMgpc7JSPBCdwDELdKL9zg/n2vNPoZAxlY3nm0U7o7fQ40Qy4KC0KCY0H8T6aCpytFgQ1f3qpmFQ==
X-Received: by 2002:a1c:b590:: with SMTP id
	e138-v6mr7257850wmf.154.1530894837776; 
	Fri, 06 Jul 2018 09:33:57 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	a184-v6sm11757356wmf.30.2018.07.06.09.33.56
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 06 Jul 2018 09:33:56 -0700 (PDT)
Date: Fri, 6 Jul 2018 17:33:54 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 6/6] efi: restrict arm/arm64 linux loader initrd
	placement
Message-ID: <20180706163354.bdawgamgm7ir5yys@bivouac.eciton.net>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-7-leif.lindholm@linaro.org>
	<20180706160011.GR26572@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180706160011.GR26572@olila.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::244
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
X-List-Received-Date: Fri, 06 Jul 2018 16:34:01 -0000

On Fri, Jul 06, 2018 at 06:00:11PM +0200, Daniel Kiper wrote:
> On Wed, Jun 27, 2018 at 06:17:20PM +0100, Leif Lindholm wrote:
> > The 32-bit arm Linux kernel is built as a zImage, which self-decompresses
> > down to near start of RAM. In order for an initrd/initramfs to be
> > accessible, it needs to be placed within the first ~768MB of RAM.
> > The initrd loader built into the kernel EFI stub restricts this down to
> > 512MB for simplicity - so enable the same restriction in grub.
> >
> > For arm64, the requirement is within a 1GB aligned 32GB window also
> > covering the (runtime) kernel image. Since the EFI stub loader itself
> > will attempt to relocate to near start of RAM, force initrd to be loaded
> > completely within the first 32GB of RAM.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/loader/arm64/linux.c | 39 ++++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 38 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> > index 577fbda54..0d550182f 100644
> > --- a/grub-core/loader/arm64/linux.c
> > +++ b/grub-core/loader/arm64/linux.c
> > @@ -193,6 +193,42 @@ grub_linux_unload (void)
> >    return GRUB_ERR_NONE;
> >  }
> >
> > +/*
> > + * This function returns a pointer to a legally allocated initrd buffer,
> > + * or NULL if unsuccessful
> > + */
> > +static void *
> > +allocate_initrd_mem (int initrd_pages)
> > +{
> > +  grub_addr_t max_addr;
> > +
> > +  if (grub_efi_get_ram_base (&max_addr) != GRUB_ERR_NONE)
> > +    return NULL;
> > +
> > +  /*
> > +   * As per linux/Documentation/arm/Booting
> > +   * ARM initrd needs to be covered by kernel linear mapping,
> > +   * so place it in the first 512MB of DRAM.
> > +   *
> > +   * As per linux/Documentation/arm64/booting.txt
> > +   * ARM64 initrd needs to be contained entirely within a 1GB aligned window
> > +   * of up to 32GB of size that covers the kernel image as well.
> > +   * Since the EFI stub loader will attempt to load the kernel near start of
> > +   * RAM, place the buffer in the first 32GB of RAM.
> > +   */
> > +#ifdef __arm__
> > +#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)
> > +#else /* __aarch64__ */
> > +#define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)
> > +#endif
> 
> May I ask you to move these definitions together with the comment before
> the allocate_initrd_mem(). Or even to the beginning of the file just
> behind GRUB_MOD_LICENSE(). I prefer the latter. Though I am not
> insisting on it.

I'm OK with either. I stuck it here because it is information that is
_only_ relevant to this particular piece of code. So my preference
leans the other way. Will update for v4.

/
    Leif

