Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1db9Dc-0002kr-Az
	for mharc-grub-devel@gnu.org; Fri, 28 Jul 2017 13:38:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53955)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1db9DZ-0002kL-LB
	for grub-devel@gnu.org; Fri, 28 Jul 2017 13:38:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1db9DY-0005iJ-IE
	for grub-devel@gnu.org; Fri, 28 Jul 2017 13:38:29 -0400
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:37643)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1db9DY-0005gF-9Y
	for grub-devel@gnu.org; Fri, 28 Jul 2017 13:38:28 -0400
Received: by mail-wm0-x229.google.com with SMTP id t201so2306996wmt.0
	for <grub-devel@gnu.org>; Fri, 28 Jul 2017 10:38:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=EACC27GRUUrHPkFcXsCWLWO5urhgLquMoQY1nEo75Xg=;
	b=dy4KhQDCZJxJ/s40AIwMjVlZ2aZ81lZn2SxQQC6nMRvxrXEhLG69gE3eYcAHhTag66
	6MYOuODNSf2/Mmd4lyQ47oxlmkIXicyWge5lMlftSRu0vGWOXUOK2WX4BilmbaHVcuVV
	RXqB4UrsLfLOwV9yHABxdN9UnSKWwMHhmTwoU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=EACC27GRUUrHPkFcXsCWLWO5urhgLquMoQY1nEo75Xg=;
	b=MmlovGbrgw+CFJi9zE4HFPAdS1A3QAwDVV82BY930BD9/RTwLWhx+roM0JyoB988ZB
	vYu0NXBIZrvVRSY174nhW1QvMU/7pFovhoB1gr1+W6BK+2peneafcW9dc/g6+pZr10Hv
	dlT3cDUFWRa43J3MYv3og9cUEp5TJXa4nhO4Fi/JjE2EWwQUHuhgL5fTkAn7cs3wq8kS
	tRFIDK/KOULVvbWpVRZ5f2DN1h0mohwZgt63aQHrZxEIUwUkIf9q4kzF4rM1A9jhxgy/
	6lplutQXjCut8AnLF63HogfH8p4WlKHDWEHs2f7lyDwvXRPPyKd5BJ7gTDlwVqzCwLWH
	54cw==
X-Gm-Message-State: AIVw110HBXedkWXaOT3ZLSSjkYtcmqFXiMff8PvsiTF6URoitXt8IucL
	8eWvW+lxc22GnO4e
X-Received: by 10.28.197.65 with SMTP id v62mr5847105wmf.158.1501263505044;
	Fri, 28 Jul 2017 10:38:25 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	185sm4887337wmn.33.2017.07.28.10.38.24
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 28 Jul 2017 10:38:24 -0700 (PDT)
Date: Fri, 28 Jul 2017 18:38:22 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, ard.biesheuvel@linaro.org, lersek@redhat.com,
	agraf@suse.de, kraxel@redhat.com
Subject: Re: [PATCH 1/7] efi: add grub_efi_get_dram_base() function for arm*
Message-ID: <20170728173822.GS1501@bivouac.eciton.net>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-2-leif.lindholm@linaro.org>
	<20170727142726.GC25491@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170727142726.GC25491@router-fw-old.local.net-space.pl>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Fri, 28 Jul 2017 17:38:30 -0000

On Thu, Jul 27, 2017 at 04:27:26PM +0200, Daniel Kiper wrote:
> On Mon, Jun 12, 2017 at 03:53:35PM +0100, Leif Lindholm wrote:
> > Since ARM platforms do not have a common memory map, add a helper
> > function that finds the lowest address region with the EFI_MEMORY_WB
> > attribute set in the UEFI memory map.
> >
> > Required for the arm/arm64 linux loader to restrict the initrd
> > location to where it will be accessible by the kernel at runtime.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/kern/efi/mm.c | 42 ++++++++++++++++++++++++++++++++++++++++++
> >  include/grub/efi/efi.h  |  1 +
> >  2 files changed, 43 insertions(+)
> >
> > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > index 20a47aaf5..460a4b763 100644
> > --- a/grub-core/kern/efi/mm.c
> > +++ b/grub-core/kern/efi/mm.c
> > @@ -525,3 +525,45 @@ grub_efi_mm_init (void)
> >    grub_efi_free_pages ((grub_addr_t) memory_map,
> >  		       2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
> >  }
> > +
> > +#if defined (__arm__) || defined (__aarch64__)
> > +grub_err_t
> > +grub_efi_get_dram_base(grub_addr_t *base_addr)
> 
> Please make this function more generic and get
> attribute as an argument.

While I am normally a huge fan of making everything as generic as
possible, this really is a very special case - and as far as I know,
it is really only relevant to ARM/AArch64. I would expect other
architectures to just have a static inline, return 0 in efi/memory.h,
if we ended up merging even more Linux EFI stub loaders together.

Or are you looking for some more multidimensional memory map lookup
thing? If so, could you give me an example invocation to work
against?

> > +{
> > +  grub_efi_memory_descriptor_t *memory_map;
> > +  grub_efi_memory_descriptor_t *desc;
> > +  grub_efi_uintn_t mmap_size;
> > +  grub_efi_uintn_t desc_size;
> > +
> > +  mmap_size = (1 << GRUB_EFI_PAGE_SHIFT);
> 
> Could not you define GRUB_EFI_PAGE and use it here?

Sure.

> And why GRUB_EFI_PAGE_SHIFT and other stuff is defined
> in include/grub/arm64/fdtload.h? It looks like generic
> thing and should be in genric place too. Please fix it
> if possible.

Sure, I'll reorder that hunk (as you spotted in a later patch).

> > +  while (1)
> > +    {
> > +      int ret;
> > +
> > +      memory_map = grub_malloc (mmap_size);
> > +      if (! memory_map)
> > +        return GRUB_ERR_OUT_OF_MEMORY;
> > +      ret = grub_efi_get_memory_map (&mmap_size, memory_map, NULL,
> > +				     &desc_size, NULL);
> > +      if (ret > 0)
> > +	break;
> > +
> > +      grub_free (memory_map);
> > +      if (ret == 0)
> > +	return GRUB_ERR_BUG;
> > +
> > +      mmap_size += (1 << GRUB_EFI_PAGE_SHIFT);
> > +    }
> 
> Hmmm... This is not optimal. Please take a look at e.g.
> grub_efi_finish_boot_services() how buffer for memory
> map should be allocated.
> 
> And going further... Could you take a look at
> grub_relocator_alloc_chunk_align() and
> grub_relocator_alloc_chunk_addr(). Good example
> is in grub-core/loader/multiboot_mbi2.c and
> grub-core/loader/multiboot_elfxx.c. If you
> use this machinery then there is a chance
> that you do not duplicate code so much.

Yeah, I can move the relevant bits from there to kern/efi/mm.c to
start getting rid of the existing duplication.

/
    Leif

