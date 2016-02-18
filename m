Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aWRlW-0000Ij-Dk
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2016 11:49:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58807)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aWRlT-0000CI-Av
	for grub-devel@gnu.org; Thu, 18 Feb 2016 11:49:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aWRlR-0005l9-OQ
	for grub-devel@gnu.org; Thu, 18 Feb 2016 11:49:15 -0500
Received: from mail-wm0-x230.google.com ([2a00:1450:400c:c09::230]:32915)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aWRlR-0005jw-F6
	for grub-devel@gnu.org; Thu, 18 Feb 2016 11:49:13 -0500
Received: by mail-wm0-x230.google.com with SMTP id g62so33889997wme.0
	for <grub-devel@gnu.org>; Thu, 18 Feb 2016 08:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=XEvIzSutebGR/vWyasuJ5Fm+2nTxaDDBNhtp6MyaOxA=;
	b=j+/kEeU1fMBgV0J0B5ULSEUpwnYtXIxWTkzRahi6b+e5IkQHMSegHVj+vq4gVW0Tb0
	AUe/6FmMMUmT4uzJ62RYns5aujOWVGMAeYFuoRkqHQkFQzkygGScDLKbIJ1g/5ELeIEP
	8RimmOJrzw9y/tNucVxmpGinMevijZF/e9cec=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=XEvIzSutebGR/vWyasuJ5Fm+2nTxaDDBNhtp6MyaOxA=;
	b=BhCmWndnWlVQHnRC3z4L9lc7PgluN+bnZ4nWOARz5GHtNEhbivZBYeE4yV76z21r7T
	YZu62/623tpt63FYDDY/VHXXCu5Yv1SsLlBalqmRTOkYXfihyD5RXzo75qd/ErRV61gF
	o7luYxUaRo6VtbOJMZw3sWGwIdCjHQ7BqG+xfmTWgwHkYYsjUrLYcY1MMDdBz9rnsgKK
	S0tOVNp7hy3v9RCj4Ba0jRykQta5uwCDZATkgwyMlK8/cjNpW0kG8FG6LILU1bD7tAwv
	zXzUShE8XiJAp1o3m2LVKjEmISTL91KRwD318HMJCddzSYtjrbUhD0OotPmTXxBBoARd
	f8KA==
X-Gm-Message-State: AG10YOQrIIDFnqnZUP/glPr6Klqk8/ggYsMcoCf67pgBMETx+rOA5h5bEOqNfMtuaNR7t5Gn
X-Received: by 10.28.147.72 with SMTP id v69mr4149419wmd.79.1455814152376;
	Thu, 18 Feb 2016 08:49:12 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	g126sm3767088wmf.16.2016.02.18.08.49.11 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 18 Feb 2016 08:49:11 -0800 (PST)
Date: Thu, 18 Feb 2016 16:49:10 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] efidisk: Respect block_io_protocol buffer alignment
Message-ID: <20160218164910.GH1159@bivouac.eciton.net>
References: <1455807659-21474-1-git-send-email-leif.lindholm@linaro.org>
	<56C5E2FE.7080806@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <56C5E2FE.7080806@gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::230
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Feb 2016 16:49:16 -0000

On Thu, Feb 18, 2016 at 04:27:58PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 18.02.2016 16:00, Leif Lindholm wrote:
> > --- a/grub-core/disk/efi/efidisk.c
> > +++ b/grub-core/disk/efi/efidisk.c
> > @@ -463,6 +463,7 @@ grub_efidisk_open (const char *name, struct grub_disk *disk)
> >    int num;
> >    struct grub_efidisk_data *d = 0;
> >    grub_efi_block_io_media_t *m;
> > +  unsigned long i = 0;
> >  
> >    grub_dprintf ("efidisk", "opening %s\n", name);
> >  
> > @@ -491,10 +492,21 @@ grub_efidisk_open (const char *name, struct grub_disk *disk)
> >  
> >    disk->id = ((num << GRUB_CHAR_BIT) | name[0]);
> >    m = d->block_io->media;
> > +  /* Ensure required buffer alignment is a power of two (or is zero). */
> > +  do
> > +    {
> > +      if ((m->io_align & (1UL << i)) && (m->io_align & ~(1UL << i)))
> > +	return grub_error (GRUB_ERR_IO, "invalid buffer alignment %d",
> > +			   m->io_align);
> > +    }
> > +  while (++i < (sizeof (grub_addr_t) * 8));
> > +
>
> if (m->io_align & (m->io_align - 1)) { ...error handling... }

Fair enough.

> > +  if ((grub_addr_t) buf & (io_align - 1))
> > +    {
> > +      aligned_buf = grub_memalign (io_align, num_bytes);
> > +      if (! aligned_buf)
> > +	return GRUB_EFI_OUT_OF_RESOURCES;
>
> Rather than constantly allocating and deallocating perhaps we should
> allocate maximum size and then always use the same buffer? See
> max_agglomerate. We already limit to at most 640KiB per read on EFI due
> to EFI bugs.

It'd start getting a bit fiddly, since you may have different
alignment requirements for different devices.
Certainly not impossible, but could we make the code functional first
and consider potential optimisations later?

/
    Leif

