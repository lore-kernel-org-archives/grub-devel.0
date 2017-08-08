Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1df709-0000Lv-TM
	for mharc-grub-devel@gnu.org; Tue, 08 Aug 2017 12:05:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50491)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1df707-0000LA-LF
	for grub-devel@gnu.org; Tue, 08 Aug 2017 12:05:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1df706-00030A-67
	for grub-devel@gnu.org; Tue, 08 Aug 2017 12:04:59 -0400
Received: from mail-wr0-x22f.google.com ([2a00:1450:400c:c0c::22f]:36963)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1df705-0002zX-TM
	for grub-devel@gnu.org; Tue, 08 Aug 2017 12:04:58 -0400
Received: by mail-wr0-x22f.google.com with SMTP id 33so14658553wrz.4
	for <grub-devel@gnu.org>; Tue, 08 Aug 2017 09:04:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=SikLeaFzfnaBWVbXNhKwRvJnoT+48Iv37s1r8iQkz08=;
	b=XlsZ7cF3bUQof+F2V8SV1zvw1kGQVCF7EmybUBRJ8185acB8t2bYlDko4ZZk0XimhV
	GWJliJbaHhW6aVKRxxJPZRTXLMbAp7ZDqanRw5CoqDY6ItX9E3mSlsOP+ZJVsv1nmfUF
	nov1qwygifLfejBjWnCG+lvYbQEPvJHZoYJpA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=SikLeaFzfnaBWVbXNhKwRvJnoT+48Iv37s1r8iQkz08=;
	b=H1HrIEppAM8ZaWSYTsK4Qmshp/tJEvwTywBSz5qf2cF60+4O05TlzpqEu8eix3n9+u
	qH9HsWdOT6OVPQTDSTn5AnPW7snXT2XIvEfObIL4C5Txu2mHDHAHT//QSJkeePhcPx8T
	gfvKmAquH9249zwoLQk0Ajk8wBzTJHba0OD+4ElgD0i+0lcW1GDy7Dws7aWmwrpiAGmx
	8LyQDyHfgbcnHls+aO/S52kn9Yp7iS/pRrsIe3WAg/94Ihjf/V/CelLQk20a8Ey4UV82
	SmFPtsHHkWWZL5FD5nTgK+B53jlT+Q1QOsT3qWZxT3BO7bMcHfKvsSZs/iGkjP+sP/K8
	YYHw==
X-Gm-Message-State: AHYfb5hAjdfsfSuAAgifEd4GS2Fnn9o55Bl7uPJdIg5y5/LdSHPqN1Se
	ZyC4ZmDAVI+II6JeuqkPAQ==
X-Received: by 10.223.131.197 with SMTP id 63mr3166416wre.161.1502208296421;
	Tue, 08 Aug 2017 09:04:56 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	w19sm3481356wrb.49.2017.08.08.09.04.55
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 08 Aug 2017 09:04:55 -0700 (PDT)
Date: Tue, 8 Aug 2017 17:04:54 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2 04/14] efi: add grub_efi_get_ram_base() function for
	arm*
Message-ID: <20170808160454.wtdrbi7g2rfjc4me@bivouac.eciton.net>
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-5-leif.lindholm@linaro.org>
	<CAEaD8JOs1EmpYKkiDex+TgX=mxLkeDUpXhNdMhvsuhM48+vfpg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JOs1EmpYKkiDex+TgX=mxLkeDUpXhNdMhvsuhM48+vfpg@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22f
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
X-List-Received-Date: Tue, 08 Aug 2017 16:05:01 -0000

On Thu, Aug 03, 2017 at 03:30:40PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> Any reason to use plain error numbers without grub_error?

Well, no.

In the way I'm using it, it will cascade down to a
grub_error (GRUB_ERR_OUT_OF_MEMORY, N_("out of memory"));
on failure.

Do we need a specific one for "unable to determine memory start address"?
Or is there an existing error string we could reuse?

/
    Leif

> Le Thu, Aug 3, 2017 à 12:09 PM, Leif Lindholm <leif.lindholm@linaro.org> a
> écrit :
> 
> > Since ARM platforms do not have a common memory map, add a helper
> > function that finds the lowest address region with the EFI_MEMORY_WB
> > attribute set in the UEFI memory map.
> >
> > Required for the arm/arm64 linux loader to restrict the initrd
> > location to where it will be accessible by the kernel at runtime.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/kern/efi/mm.c | 36 ++++++++++++++++++++++++++++++++++++
> >  include/grub/efi/efi.h  |  3 +++
> >  2 files changed, 39 insertions(+)
> >
> > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > index 31ca703ec..8413c19e5 100644
> > --- a/grub-core/kern/efi/mm.c
> > +++ b/grub-core/kern/efi/mm.c
> > @@ -569,3 +569,39 @@ grub_efi_mm_init (void)
> >    grub_efi_free_pages ((grub_addr_t) memory_map,
> >                        2 * BYTES_TO_PAGES (MEMORY_MAP_SIZE));
> >  }
> > +
> > +#if defined (__aarch64__)
> > +grub_err_t
> > +grub_efi_get_ram_base(grub_addr_t *base_addr)
> > +{
> > +  grub_efi_memory_descriptor_t *memory_map;
> > +  grub_efi_memory_descriptor_t *desc;
> > +  grub_efi_uintn_t mmap_size;
> > +  grub_efi_uintn_t desc_size;
> > +  int ret;
> > +
> > +  mmap_size = grub_efi_find_mmap_size();
> > +
> > +  memory_map = grub_malloc (mmap_size);
> > +  if (! memory_map)
> > +    return GRUB_ERR_OUT_OF_MEMORY;
> > +  ret = grub_efi_get_memory_map (&mmap_size, memory_map, NULL,
> > +                                &desc_size, NULL);
> > +
> > +  if (ret < 1)
> > +    return GRUB_ERR_BUG;
> > +
> > +  for (desc = memory_map, *base_addr = GRUB_UINT_MAX;
> > +       (grub_addr_t) desc < ((grub_addr_t) memory_map + mmap_size);
> > +       desc = NEXT_MEMORY_DESCRIPTOR (desc, desc_size))
> > +    {
> > +      if (desc->attribute & GRUB_EFI_MEMORY_WB)
> > +       if (desc->physical_start < *base_addr)
> > +         *base_addr = desc->physical_start;
> > +    }
> > +
> > +  grub_free(memory_map);
> > +
> > +  return GRUB_ERR_NONE;
> > +}
> > +#endif
> > diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> > index 3984de083..80ab56795 100644
> > --- a/include/grub/efi/efi.h
> > +++ b/include/grub/efi/efi.h
> > @@ -85,6 +85,9 @@ extern void (*EXPORT_VAR(grub_efi_net_config))
> > (grub_efi_handle_t hnd,
> >  #if defined(__arm__) || defined(__aarch64__)
> >  void *EXPORT_FUNC(grub_efi_get_firmware_fdt)(void);
> >  #endif
> > +#if defined(__aarch64__)
> > +grub_err_t EXPORT_FUNC(grub_efi_get_ram_base)(grub_addr_t *);
> > +#endif
> >
> >  grub_addr_t grub_efi_modules_addr (void);
> >
> > --
> > 2.11.0
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


