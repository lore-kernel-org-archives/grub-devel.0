Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbTao-00029e-2n
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 12:28:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41074)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbTaj-00026r-Ev
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:28:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbTai-0003mV-Jv
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:28:17 -0400
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:52343)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fbTai-0003m9-CI
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:28:16 -0400
Received: by mail-wm0-x243.google.com with SMTP id w16-v6so15362867wmc.2
	for <grub-devel@gnu.org>; Fri, 06 Jul 2018 09:28:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=h06vTaLCaZxIWdurMPxOzPg549gHnFpRa8smu6v0Ivw=;
	b=L4Kn/AL4oyLwN4hYBSkZv1yWzQJ+k19UgJ5ks4DNwl5WzeZ6hyMO10Ku6sgVzPATFu
	FgvectzMAAjcdUvFWWwQ+BXQ2uX7Ea6JnhrpiowHiESglxSNQYR1bNddFiwjH7mtd6Kz
	a+ZpAu9lXe904UGinc5kjkTTRkr7f2Rvstf+o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=h06vTaLCaZxIWdurMPxOzPg549gHnFpRa8smu6v0Ivw=;
	b=BI6jOf4hClPiXLKZsIRrYB6LFAG2RLiTUp0YKe3xqgjCCwDAlwWx2yLDTqGbzktOrw
	CXvuugmb02+G9x3EXxrTFqUw26tVliL6v21y+lvM8VLmxWG3T8FKjdcBldQ1fjrwpRKW
	ONSKaLdpT3o2ghxltS+zePVmb/Kr3dj3/Zj6D7EO+tv7Uj2hV6LYN9VP6YjM/EAEELEY
	OAV/Mr2Ib2h054Mxuc+O+cMxPWmwUiLu3qr+WhpN+dfXffhwVfgvW/MlyAVInLDplAEC
	L0buWVae4eqhXqHvK1TOTgY33KOdUeUIniNH5WXGrpEYn/RYL0NBdu/4vSjjBaVaQptt
	S82A==
X-Gm-Message-State: APt69E08BC3RTMLANB4QAu4ERUgZdFuJeyY7L6ke6luNEh7Pm26qoT7n
	J6CnEY/a/FF52p4F1DDrpFQDCAAX9ZQ=
X-Google-Smtp-Source: AAOMgpdLjxyDySpVY4Z6O+y0EegXFlYJwZYKxMJQRlVnnOmAbD87QTbnr3uuppgM5z1dUUw0U7J/Fg==
X-Received: by 2002:a1c:4083:: with SMTP id
	n125-v6mr6629555wma.32.1530894495338; 
	Fri, 06 Jul 2018 09:28:15 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	125-v6sm16760257wmw.9.2018.07.06.09.28.14
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 06 Jul 2018 09:28:14 -0700 (PDT)
Date: Fri, 6 Jul 2018 17:28:12 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 3/6] arm64 linux loader: rename functions and macros
	and move to common headers
Message-ID: <20180706162812.idvcq5yzc7swiba3@bivouac.eciton.net>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-4-leif.lindholm@linaro.org>
	<20180706152817.GO26572@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180706152817.GO26572@olila.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::243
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
X-List-Received-Date: Fri, 06 Jul 2018 16:28:18 -0000

On Fri, Jul 06, 2018 at 05:28:17PM +0200, Daniel Kiper wrote:
> On Wed, Jun 27, 2018 at 06:17:17PM +0100, Leif Lindholm wrote:
> > In preparation for using the linux loader for 32-bit and 64-bit platforms,
> > rename grub_arm64*/GRUB_ARM64* to grub_efi*/GRUB_EFI*.
> >
> > Move prototypes for now-common functions to efi/efi.h.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/loader/arm64/linux.c    | 14 +++++++-------
> >  grub-core/loader/arm64/xen_boot.c | 10 +++++-----
> >  include/grub/arm64/linux.h        |  9 ++++-----
> >  include/grub/efi/efi.h            |  4 ++++
> >  4 files changed, 20 insertions(+), 17 deletions(-)
> >
> > diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> > index ebe1e730d..577fbda54 100644
> > --- a/grub-core/loader/arm64/linux.c
> > +++ b/grub-core/loader/arm64/linux.c
> > @@ -48,9 +48,9 @@ static grub_addr_t initrd_start;
> >  static grub_addr_t initrd_end;
> >
> >  grub_err_t
> > -grub_arm64_uefi_check_image (struct linux_arm64_kernel_header * lh)
> > +grub_efi_linux_check_image (struct linux_armxx_kernel_header * lh)
> 
> s/grub_efi_linux_check_image/grub_armxx_efi_linux_check_image/
> 
> This and functions below seems to be ARM specific, so, I would
> add "_armxx_" to the name as above. Same below please.

Yeah, fair point.

> >  {
> > -  if (lh->magic != GRUB_LINUX_ARM64_MAGIC_SIGNATURE)
> > +  if (lh->magic != LINUX_ARMXX_MAGIC_SIGNATURE)
> 
> s/LINUX_ARMXX_MAGIC_SIGNATURE/GRUB_LINUX_ARMXX_MAGIC_SIGNATURE/g
> 
> Hmmm... Why do you drop "GRUB_" prefix?

I stumbled a bit around here tbh.
My rationale was a bit like for struct linux_*_kernel_header instead
of grub_linux_*_kernel_header.

I don't mind changing.

> >      return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
> >
> >    if ((lh->code0 & 0xffff) != GRUB_PE32_MAGIC)
> > @@ -109,7 +109,7 @@ failure:
> >  }
> >
> >  grub_err_t
> > -grub_arm64_uefi_boot_image (grub_addr_t addr, grub_size_t size, char *args)
> > +grub_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char *args)
> 
> s/grub_efi_linux_boot_image/grub_armxx_efi_linux_boot_image/g
> 
> ...and below please...

Sure.

/
    Leif

