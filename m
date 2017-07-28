Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1db9WB-0005qz-9q
	for mharc-grub-devel@gnu.org; Fri, 28 Jul 2017 13:57:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36516)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1db9W9-0005pP-6o
	for grub-devel@gnu.org; Fri, 28 Jul 2017 13:57:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1db9W8-000057-GI
	for grub-devel@gnu.org; Fri, 28 Jul 2017 13:57:41 -0400
Received: from mail-wr0-x233.google.com ([2a00:1450:400c:c0c::233]:36572)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1db9W8-0008WD-9d
	for grub-devel@gnu.org; Fri, 28 Jul 2017 13:57:40 -0400
Received: by mail-wr0-x233.google.com with SMTP id y43so157772128wrd.3
	for <grub-devel@gnu.org>; Fri, 28 Jul 2017 10:57:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=B4uZoKuScDJBU72D9kY1rnq8txS085CbVDvGLN2bG9U=;
	b=hgMOV5gHRDAqhYMcdttD43cvwt/KHHUsf33WjOejvd6d1X/pdirEv1xMjyNYm7VhA6
	WFVWTVRE1F3oFHQvKylW5RSVT9CAJxWgHbtIBCpxIZyDkuP+QjhG+TRUwPsVkQa1HU+N
	JnKAtxs80pBK+fSTsoDJg/uogKsEjsWJV0VvA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=B4uZoKuScDJBU72D9kY1rnq8txS085CbVDvGLN2bG9U=;
	b=fbHNByeRfE8W9Lj7M94vKzZrABdeA+08kb2NIWe2aXUxFTqAOiyFuoJAwBV4xdl+fs
	ryz4Zmbegis4SB1TzB2pMsoNtVlz+7bj7JWoWloD1DUk1SV6OLRKqVals4hHr1+L7Ki1
	+TxcW+bKIGIQxMAXQutzWdpt59Fzz8mcPKIwtrLKfAqahuwAANOGuUSESIPxC7NDq30U
	sjx5qgeaYRFjVlhBxNxw+quEKVnLcQhjXIEZadKeNofRfC6o1zPtGKFG8bly+WbXBcv7
	wmUiBKimR/SNlDKCEO/7K/OPcp48somOSjSUkh1jYEeLE9T657iePao8LRRPrU8t4xvR
	GyPQ==
X-Gm-Message-State: AIVw112JydSDdVd+BiGsmx94cWnhoUIyMxfdDlgDaobS+hTGHfobsl3Z
	Tz56Ba9N/yls6ING
X-Received: by 10.223.130.66 with SMTP id 60mr6244270wrb.247.1501264658909;
	Fri, 28 Jul 2017 10:57:38 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	k30sm11664797wrk.45.2017.07.28.10.57.38
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 28 Jul 2017 10:57:38 -0700 (PDT)
Date: Fri, 28 Jul 2017 18:57:36 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, ard.biesheuvel@linaro.org, lersek@redhat.com,
	agraf@suse.de, kraxel@redhat.com
Subject: Re: [PATCH 2/7] efi: refactor grub_efi_allocate_pages
Message-ID: <20170728175736.GT1501@bivouac.eciton.net>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
	<20170612145341.3351-3-leif.lindholm@linaro.org>
	<20170727144614.GD25491@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170727144614.GD25491@router-fw-old.local.net-space.pl>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::233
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
X-List-Received-Date: Fri, 28 Jul 2017 17:57:42 -0000

On Thu, Jul 27, 2017 at 04:46:14PM +0200, Daniel Kiper wrote:
> On Mon, Jun 12, 2017 at 03:53:36PM +0100, Leif Lindholm wrote:
> > Expose a new function, grub_efi_allocate_pages_real(), making it possible
> > to specify allocation type and memory type as supported by the UEFI
> > AllocatePages boot service.
> >
> > Make grub_efi_allocate_pages() a consumer of the new function,
> > maintaining its old functionality.
> >
> > Also delete some left-around #if 1/#else blocks in the affected
> > functions.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/kern/efi/mm.c | 46 ++++++++++++++++++++++++----------------------
> >  include/grub/efi/efi.h  |  5 +++++
> >  2 files changed, 29 insertions(+), 22 deletions(-)
> >
> > diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> > index 460a4b763..7b1763bc5 100644
> > --- a/grub-core/kern/efi/mm.c
> > +++ b/grub-core/kern/efi/mm.c
> > @@ -51,36 +51,20 @@ int grub_efi_is_finished = 0;
> >
> >  /* Allocate pages. Return the pointer to the first of allocated pages.  */
> >  void *
> > -grub_efi_allocate_pages (grub_efi_physical_address_t address,
> > -			 grub_efi_uintn_t pages)
> > +grub_efi_allocate_pages_real (grub_efi_physical_address_t address,
> 
> Could not you just add an extra argument to grub_efi_allocate_pages()?
> It is not called in many places. Do you really need separate
> grub_efi_allocate_pages_real()?

Need? No.

It gave an excuse to break some of the implicit semantics of the
existing function out separately from the bit that actually allocates
memory.

I also instinctively dislike functions with > 4 arguments due to
32-bit ARM ABI :)

/
    Leif

