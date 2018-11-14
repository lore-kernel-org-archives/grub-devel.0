Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMwrh-0006Kh-OM
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 10:14:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49005)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqm-0005iJ-K7
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:13:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bmeng.cn@gmail.com>) id 1gMwqg-0007GX-Hc
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:13:04 -0500
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:46388)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bmeng.cn@gmail.com>) id 1gMwqg-0007Dj-9M
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:12:58 -0500
Received: by mail-ed1-x543.google.com with SMTP id b34-v6so13933274ede.13
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 07:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=YYbp9gB5xZRBUiMaCS7wp3W+JVk33H9U1SmY1HAGOg4=;
	b=bPDpEGX7aLPJ9S6XVIKnDgk6un6/Y9e1yW3vUqZYKDXaHOIcOw8Co5Zk8EK9+HLhTb
	wNSwlWpVI4oXZWZHmYBNB5NIZWD/s9UQQwhVuQIVl/3d9IqUIBYNnvx07+bb4aRrHUdr
	BfQ5EZIvkbqWDiWVt2kO6R+SPIWOROusstV4yAkcSAhQL+h5NJHa+I9kBj4doXDaSUAC
	P81OycuE5ojCwKgvNpLA/jHR63hNKTRhWbyOKE0yRxlyRgSBNsXORXJ/kOUd2j1swI6g
	qOgZ+rHsx0deFeoW5JaSDzwkPUylvw8ySRkytmyyxPn2BNfpnePOQ8QHOVqLvSnxfvK0
	SwnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=YYbp9gB5xZRBUiMaCS7wp3W+JVk33H9U1SmY1HAGOg4=;
	b=eMUs1K/bCQmtCrQbykR0eWiRcrtDKsxM/n+YdJXGynUnh0ooveTef7M65HV/7+J+pE
	Zbue1FXHoHQqNwgE2kLcCb0CrlNHaO4skZq2xP1msqsSJ+qhH3NoveoQYm7CLjuX5EJ6
	ROfNwhvxVRDrAEX4v0V1xm5wU+Hf2UbzDNh5pHHnhLkeUuC5ieI5WatVF/Hyq/PdnlTZ
	83/EmrT2AgRAlCdvMCs9hwR+uYr3Hd5uHO1XBpMtajOhi0oHqeQTgZA7NMsMVu/jEC/y
	nrlURS5SbehZljkTc9N94pn+DdVIGmZCiJenW5kuBmhfLXVaXfmimuDGAQwn0epIGZvr
	ZKOg==
X-Gm-Message-State: AGRZ1gLwX3SvY7QUv7wtOCJot744PYp+u/Lq1zN+QLKnSOmwIGzlfiEW
	+xQv7M+6O78c+wvqdSV8aBnIBJahmuTU9gJUW50=
X-Google-Smtp-Source: AJdET5d1cGH5GnPNwnFSv6eQZDxDirzRdVH/7JWqFJBhP0fjhCqfq/eQY4+zHXrbhb0JOmStrU31NeZcXpMla3tZIME=
X-Received: by 2002:a17:906:c0c:: with SMTP id
	s12-v6mr2320588ejf.140.1542208377249; 
	Wed, 14 Nov 2018 07:12:57 -0800 (PST)
MIME-Version: 1.0
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-9-agraf@suse.de>
In-Reply-To: <20181114131138.43713-9-agraf@suse.de>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Wed, 14 Nov 2018 23:12:46 +0800
Message-ID: <CAEUhbmXvn4oQ6jEnJnsem9G-vp2i=Oo6oxL9w13OK31Z0Lpw9g@mail.gmail.com>
Subject: Re: [PATCH v2 08/10] RISC-V: Add auxiliary files
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, leif.lindholm@linaro.org, pjones@redhat.com, 
	paul.walmsley@sifive.com, david.abdurachmanov@gmail.com,
	atish.patra@wdc.com, 
	schwab@suse.de, mchang@suse.com, Alistair.Francis@wdc.com, 
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>, greentime@andestech.com, 
	rickchen36@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::543
X-Mailman-Approved-At: Wed, 14 Nov 2018 10:13:57 -0500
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
X-List-Received-Date: Wed, 14 Nov 2018 15:13:10 -0000

Hi Alex,

On Wed, Nov 14, 2018 at 9:11 PM Alexander Graf <agraf@suse.de> wrote:
>
> To support a new architecture we need to provide a few helper functions
> for memory, cache, timer, etc support.
>
> This patch adds the remainders of those. Some bits are still disabled,
> as I couldn't guarantee that we're always running on models / in modes
> where the respective hardware is available.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> ---
>  grub-core/kern/riscv/cache.c       | 64 +++++++++++++++++++++++++++++
>  grub-core/kern/riscv/cache_flush.S | 40 +++++++++++++++++++
>  grub-core/kern/riscv/efi/init.c    | 82 ++++++++++++++++++++++++++++++++++++++
>  include/grub/riscv32/efi/memory.h  |  6 +++
>  include/grub/riscv32/time.h        | 28 +++++++++++++
>  include/grub/riscv32/types.h       | 34 ++++++++++++++++
>  include/grub/riscv64/efi/memory.h  |  6 +++
>  include/grub/riscv64/time.h        | 28 +++++++++++++
>  include/grub/riscv64/types.h       | 34 ++++++++++++++++
>  9 files changed, 322 insertions(+)
>  create mode 100644 grub-core/kern/riscv/cache.c
>  create mode 100644 grub-core/kern/riscv/cache_flush.S
>  create mode 100644 grub-core/kern/riscv/efi/init.c
>  create mode 100644 include/grub/riscv32/efi/memory.h
>  create mode 100644 include/grub/riscv32/time.h
>  create mode 100644 include/grub/riscv32/types.h
>  create mode 100644 include/grub/riscv64/efi/memory.h
>  create mode 100644 include/grub/riscv64/time.h
>  create mode 100644 include/grub/riscv64/types.h
>
> diff --git a/grub-core/kern/riscv/cache.c b/grub-core/kern/riscv/cache.c
> new file mode 100644
> index 000000000..5157fef10
> --- /dev/null
> +++ b/grub-core/kern/riscv/cache.c
> @@ -0,0 +1,64 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2013  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +
> +#include <grub/cache.h>
> +#include <grub/misc.h>
> +
> +static grub_int64_t dlinesz;
> +static grub_int64_t ilinesz;
> +
> +/* Prototypes for asm functions. */
> +void grub_arch_clean_dcache_range (grub_addr_t beg, grub_addr_t end,
> +                                  grub_uint64_t line_size);
> +void grub_arch_invalidate_icache_range (grub_addr_t beg, grub_addr_t end,
> +                                       grub_uint64_t line_size);
> +
> +static void
> +probe_caches (void)
> +{
> +  /* TODO */
> +  dlinesz = 32;
> +  ilinesz = 32;
> +}
> +
> +void
> +grub_arch_sync_caches (void *address, grub_size_t len)
> +{
> +  grub_uint64_t start, end, max_align;
> +
> +  if (dlinesz == 0)
> +    probe_caches();
> +  if (dlinesz == 0)
> +    grub_fatal ("Unknown cache line size!");
> +
> +  max_align = dlinesz > ilinesz ? dlinesz : ilinesz;
> +
> +  start = ALIGN_DOWN ((grub_uint64_t) address, max_align);

This does not build for 32-bit, due to

kern/riscv/cache.c: In function 'grub_arch_sync_caches':
kern/riscv/cache.c:51:23: error: cast from pointer to integer of
different size [-Werror=pointer-to-int-cast]
   start = ALIGN_DOWN ((grub_uint64_t) address, max_align);
                       ^

> +  end = ALIGN_UP ((grub_uint64_t) address + len, max_align);

Ditto.

> +
> +  grub_arch_clean_dcache_range (start, end, dlinesz);
> +  grub_arch_invalidate_icache_range (start, end, ilinesz);
> +}
> +
> +void
> +grub_arch_sync_dma_caches (volatile void *address, grub_size_t len)
> +{
> +  /* DMA incoherent devices not supported yet */
> +  if (address || len || 1)
> +    return;
> +}

[snip]

Regards,
Bin

