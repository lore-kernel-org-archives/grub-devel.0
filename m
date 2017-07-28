Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dbCvC-0002lW-8Z
	for mharc-grub-devel@gnu.org; Fri, 28 Jul 2017 17:35:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52658)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dbCv9-0002kf-7W
	for grub-devel@gnu.org; Fri, 28 Jul 2017 17:35:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dbCv8-00054i-CO
	for grub-devel@gnu.org; Fri, 28 Jul 2017 17:35:43 -0400
Received: from mail-wm0-x232.google.com ([2a00:1450:400c:c09::232]:33970)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dbCv8-00054B-2I
	for grub-devel@gnu.org; Fri, 28 Jul 2017 17:35:42 -0400
Received: by mail-wm0-x232.google.com with SMTP id t138so12455636wmt.1
	for <grub-devel@gnu.org>; Fri, 28 Jul 2017 14:35:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=UjDEhyECRBvn6q767pvRyCUGYuqnVKpYpfsy+aAzHiU=;
	b=GAPNrQBDUtOXAS7RbZ/qdY9ilbV7zAeL8ZkYj9L3fh6oe8Z5ZuVwlc/PyDgPQkJjAG
	UZLqUYAt6a2GMo5rtD5vpLxdI88evg1duuEjogpdpzaScY0kBi5kq0Jll5z6cyQlIJPA
	SSdd3lDtOutiCmizuJ/RtTiJEKWTGp2A7RhzM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=UjDEhyECRBvn6q767pvRyCUGYuqnVKpYpfsy+aAzHiU=;
	b=S6V2t5hVCsNLJICxWsFBrG2NVDN/G2TXMBztUo3pwKDy/2IHJLT1+/5OFY7T2X/E2N
	HrerOEB433M4gIpWyXFF6dgm/2A0vUTbq8ER6iUHu4iP6Ehv3gYUK2tgQuzJ5z0wzSfe
	tAYYELybKYcbR710ZsAVQStndRlHOfpYg3nGXjA1rrNQMTYHnSDSU2wZ5g01Nx74RQQS
	KR8GMAMqnr/54FUYxTxpZqLI+M+xLAZ5q9YrelhEif3AKyCDEnEPVCSZaHggRkXALns2
	1kjnKulcYBs1sdrhTfO0Mdvu3in6T9HlmvQ6aIwrNuvpRwVOPLMnzPvIwVbyqvdxugK5
	OkeA==
X-Gm-Message-State: AIVw110XJ7Xxq4sKzq7r9YiICJHy7jgK3dSFhqgtjov653q9UIn5tyPQ
	s8FU2f3SSeYdqvKqxm/rQw==
X-Received: by 10.28.232.29 with SMTP id f29mr7078987wmh.55.1501277740706;
	Fri, 28 Jul 2017 14:35:40 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	h192sm13155710wmd.15.2017.07.28.14.35.39
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 28 Jul 2017 14:35:40 -0700 (PDT)
Date: Fri, 28 Jul 2017 22:35:38 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: phcoder@gmail.com, grub-devel@gnu.org, lersek@redhat.com,
	kraxel@redhat.com, agraf@suse.de, ard.biesheuvel@linaro.org
Subject: Re: [PATCH 7/7] efi: change heap allocation type to
	GRUB_EFI_LOADER_CODE
Message-ID: <20170728213538.GY1501@bivouac.eciton.net>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-8-leif.lindholm@linaro.org>
	<20170727152936.GI25491@router-fw-old.local.net-space.pl>
	<CAEaD8JP3G-P0oEmJJTcdD=xWSvZ0goURujqTDVaNvEAjNhpDnQ@mail.gmail.com>
	<20170727154427.GL25491@router-fw-old.local.net-space.pl>
	<CAEaD8JOzuf2J6m8=q5xLU-S+ik06wjsWXY0ZTKTftv4WmH7JEA@mail.gmail.com>
	<20170727160618.GM25491@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170727160618.GM25491@router-fw-old.local.net-space.pl>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::232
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
X-List-Received-Date: Fri, 28 Jul 2017 21:35:45 -0000

On Thu, Jul 27, 2017 at 06:06:18PM +0200, Daniel Kiper wrote:
> > > > > > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > > > > > index 7b1763bc5..f27a48e68 100644
> > > > > > --- a/grub-core/kern/efi/mm.c
> > > > > > +++ b/grub-core/kern/efi/mm.c
> > > > > > @@ -404,7 +404,9 @@ add_memory_regions (grub_efi_memory_descriptor_t
> > > > > *memory_map,
> > > > > >         pages = required_pages;
> > > > > >       }
> > > > > >
> > > > > > -      addr = grub_efi_allocate_pages (start, pages);
> > > > > > +      addr = grub_efi_allocate_pages_real (start, pages,
> > > > > > +                                        GRUB_EFI_ALLOCATE_ADDRESS,
> > > > > > +                                        GRUB_EFI_LOADER_CODE);
> > > > >
> > > > > Is it really needed? Is any module exectued in place or does it contain
> > > > > code ready to run out of the box?
> > > > >
> > > > All the modules are loaded to heap
> > >
> > > I do not see why modules have to be loaded into memory region with
> > > GRUB_EFI_LOADER_CODE type.
> >
> > He means grub modules not initrd or multiboot modules
> 
> Ahhh... Right, then it should be correct. Though I would double
> check it applies to GRUB2 modules only.

It applies to any executable code running until an operating system
takes over.

Don't get me wrong - this is more of a workaround than a fix for the
grub module loading. But properly separating code/data and ro/rw
regions is a much more invasive change which deserves more discussion.

/
    Leif

