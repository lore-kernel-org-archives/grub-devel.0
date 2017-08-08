Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1df6rp-000283-W1
	for mharc-grub-devel@gnu.org; Tue, 08 Aug 2017 11:56:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45894)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1df6rm-00027S-Um
	for grub-devel@gnu.org; Tue, 08 Aug 2017 11:56:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1df6rl-0006Mp-Jo
	for grub-devel@gnu.org; Tue, 08 Aug 2017 11:56:23 -0400
Received: from mail-wr0-x235.google.com ([2a00:1450:400c:c0c::235]:37490)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1df6rl-0006MH-AH
	for grub-devel@gnu.org; Tue, 08 Aug 2017 11:56:21 -0400
Received: by mail-wr0-x235.google.com with SMTP id 33so14570241wrz.4
	for <grub-devel@gnu.org>; Tue, 08 Aug 2017 08:56:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=a1kx+GBxCpXuLk3yibJNYTI+AdL+h+2uW7RruPKHlOI=;
	b=eVgZCgiQEC43QMiNvW98Kcue98e4vtKpT5+Nfobmd70hdfUS5wlo6mSyZ1mKMiJIDT
	gbWxT0wyAuGNEwMrSmp2vQnrvGAN9wa1VAPTESU16d/6C8V2ZCaps17/daV9eMNdSvKa
	+5vlAfTnob/kpy1KozPHp7VlfADUYcIYLClPc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=a1kx+GBxCpXuLk3yibJNYTI+AdL+h+2uW7RruPKHlOI=;
	b=mTw/0je5p/ZOwT8KTH8rMSeKbExpNPM8Ybpdun4S7ma/czLx2ON8zDzaxFjL/BBe3e
	p7HepYjneUckhxZK3Z7q0riPXs3hdiyuQb1/9RUu5nmFkTkRRJKzG2maqgkRmpnhpTs9
	wbwDrocyUpnjQiNrCFGY/xQ9DbmLJDAk30mLfYGbfJBW7hXNs5zeJ5w+24v1Erp/94f+
	I+dtGUM6n9cEtBONkZzrM+lhzKXLaYJsEcxVpcvI3DZfaZO+2oEducjgSVnepb55ilgl
	Zg+iF7H6CXFaIe0/DRT8USB5CyEWKO1RrTkI5Ed8yH+qrMvvXnsv9oh+ZlgnGtpowFr+
	xXcw==
X-Gm-Message-State: AHYfb5jOp7WemBAM7crefYJagR3br0PPCMthTgIeKj7fLWSPquJEKs4s
	mnxu72IjVli78uSYF0hnbA==
X-Received: by 10.223.184.50 with SMTP id h47mr3208685wrf.163.1502207779418;
	Tue, 08 Aug 2017 08:56:19 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	e27sm2170484wra.25.2017.08.08.08.56.18
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Tue, 08 Aug 2017 08:56:18 -0700 (PDT)
Date: Tue, 8 Aug 2017 16:56:16 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2 02/14] efi: add central copy of grub_efi_find_mmap_size
Message-ID: <20170808155616.fuda7teskbxhrllj@bivouac.eciton.net>
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-3-leif.lindholm@linaro.org>
	<CAEaD8JNOjaz_iOwLPNL-jvZwgJpDQ7XkLWc9oc2=atOe3zNa9A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JNOjaz_iOwLPNL-jvZwgJpDQ7XkLWc9oc2=atOe3zNa9A@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::235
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
X-List-Received-Date: Tue, 08 Aug 2017 15:56:24 -0000

On Thu, Aug 03, 2017 at 03:19:25PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> Looks good. But out of context the name is not descriptive enough. Can we
> add a comment near declaration to clarify what this functions is for?

Sure - will do.

/
    Leif

> Le Thu, Aug 3, 2017 à 12:07 PM, Leif Lindholm <leif.lindholm@linaro.org> a
> écrit :
> 
> > There are several implementations of this function in the tree.
> > Add a central version in grub-core/efi/mm.c.
> >
> > Taken from grub-core/loader/i386/linux.c, changing some hard-coded
> > constants
> > to use macros from efi/memory.h.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/kern/efi/mm.c | 44 ++++++++++++++++++++++++++++++++++++++++++++
> >  include/grub/efi/efi.h  |  1 +
> >  2 files changed, 45 insertions(+)
> >
> > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > index 20a47aaf5..31ca703ec 100644
> > --- a/grub-core/kern/efi/mm.c
> > +++ b/grub-core/kern/efi/mm.c
> > @@ -217,6 +217,50 @@ grub_efi_finish_boot_services (grub_efi_uintn_t
> > *outbuf_size, void *outbuf,
> >    return GRUB_ERR_NONE;
> >  }
> >
> > +grub_efi_uintn_t
> > +grub_efi_find_mmap_size (void)
> > +{
> > +  static grub_efi_uintn_t mmap_size = 0;
> > +
> > +  if (mmap_size != 0)
> > +    return mmap_size;
> > +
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
> > +       return 0;
> > +
> > +      ret = grub_efi_get_memory_map (&cur_mmap_size, mmap, 0, &desc_size,
> > 0);
> > +      grub_free (mmap);
> > +
> > +      if (ret < 0)
> > +       {
> > +         grub_error (GRUB_ERR_IO, "cannot get memory map");
> > +         return 0;
> > +       }
> > +      else if (ret > 0)
> > +       break;
> > +
> > +      if (mmap_size < cur_mmap_size)
> > +       mmap_size = cur_mmap_size;
> > +      mmap_size += GRUB_EFI_PAGE_SIZE;
> > +    }
> > +
> > +  /* Increase the size a bit for safety, because GRUB allocates more on
> > +     later, and EFI itself may allocate more.  */
> > +  mmap_size += 3 * GRUB_EFI_PAGE_SIZE;
> > +
> > +  mmap_size = ALIGN_UP (mmap_size, GRUB_EFI_PAGE_SIZE);
> > +  return mmap_size;
> > +}
> > +
> >  /* Get the memory map as defined in the EFI spec. Return 1 if successful,
> >     return 0 if partial, or return -1 if an error occurs.  */
> >  int
> > diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> > index e9c601f34..3984de083 100644
> > --- a/include/grub/efi/efi.h
> > +++ b/include/grub/efi/efi.h
> > @@ -42,6 +42,7 @@ EXPORT_FUNC(grub_efi_allocate_pages)
> > (grub_efi_physical_address_t address,
> >                                       grub_efi_uintn_t pages);
> >  void EXPORT_FUNC(grub_efi_free_pages) (grub_efi_physical_address_t
> > address,
> >                                        grub_efi_uintn_t pages);
> > +grub_efi_uintn_t EXPORT_FUNC(grub_efi_find_mmap_size) (void);
> >  int
> >  EXPORT_FUNC(grub_efi_get_memory_map) (grub_efi_uintn_t *memory_map_size,
> >                                       grub_efi_memory_descriptor_t
> > *memory_map,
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


