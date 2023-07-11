Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qJ9dr-0004y8-Nh
	for mharc-grub-devel@gnu.org; Tue, 11 Jul 2023 05:26:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qJ9dq-0004xu-0g
 for grub-devel@gnu.org; Tue, 11 Jul 2023 05:26:42 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qJ9do-0007D9-AP
 for grub-devel@gnu.org; Tue, 11 Jul 2023 05:26:41 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 903E861411
 for <grub-devel@gnu.org>; Tue, 11 Jul 2023 09:26:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C7DC433C9
 for <grub-devel@gnu.org>; Tue, 11 Jul 2023 09:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1689067597;
 bh=la+u6mOn0JRItWqQkvM2glZZ+i/pcLX7ppZeOqag8yw=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=boc44/OmJFMSuRa9DWYNDjhAheZtFNV4pY5iGaz2rQiWMw0Rx7CHw71DZ2NkFJuCq
 HdISG3eTyCXPTrxDgQkeLduyEHH11h+4tkFHvdXzmsDbPN2vmzRqgUt8B8xZ7/4Vtq
 UwlxOs2z+qhcMnIuIx+Uh/YbCVBFAEJfIJIF+5KKHPl5vjOb8Due3SQ3Nb+GXE00vh
 jHl7TtlPdQHyV6yLcfFSz59WjtKezzuaQ9vaFfJo/vMBAxl8n3K2VyHmLH+5QbNnIY
 2LYiRvlvovh1pvPDTi9Zt0mAqWKU6x7ZV88ZAf1tDZ8a/hGnGWxW7hV/+U26zanIAT
 IyCLDJclAQ+mA==
Received: by mail-lj1-f171.google.com with SMTP id
 38308e7fff4ca-2b5c2433134so68339361fa.0
 for <grub-devel@gnu.org>; Tue, 11 Jul 2023 02:26:36 -0700 (PDT)
X-Gm-Message-State: ABy/qLauEA/aJmuTeHA5mJzLp5XXypBzNYAhizmDPNcxASIlVOKbJ4j+
 Pq9A+YZwIU1B58gvycuo/TwNdO3OYTtoZORpDmo=
X-Google-Smtp-Source: APBJJlGvyWOONcziaxXwwNn/8h+HQU+Ss07CgyVCkk/2kJy9F9LfX9NOupLpu6FT0F9zHL4NoeC0fkcl8GgplUs8QWw=
X-Received: by 2002:a05:651c:399:b0:2b6:a0c8:fde3 with SMTP id
 e25-20020a05651c039900b002b6a0c8fde3mr7040548ljp.6.1689067595028; Tue, 11 Jul
 2023 02:26:35 -0700 (PDT)
MIME-Version: 1.0
References: <20230710183329.1452486-1-development@efficientek.com>
In-Reply-To: <20230710183329.1452486-1-development@efficientek.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Tue, 11 Jul 2023 11:26:23 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFPSanpXb7zet=LARP9mrZ2Y8AVSHxKzp1d_4NSoYEwGg@mail.gmail.com>
Message-ID: <CAMj1kXFPSanpXb7zet=LARP9mrZ2Y8AVSHxKzp1d_4NSoYEwGg@mail.gmail.com>
Subject: Re: [RFC PATCH] efi: Add build error for new EFI arches that do not
 specify INITRD_MAX_ADDRESS_OFFSET
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>, 
 Atish Patra <atishp@atishpatra.org>, Nikita Ermakov <arei@altlinux.org>, 
 Xiaotian Wu <wuxiaotian@loongson.cn>,
 "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 11 Jul 2023 09:26:42 -0000

On Mon, 10 Jul 2023 at 20:33, Glenn Washburn
<development@efficientek.com> wrote:
>
> Non-x86 EFI architectures were using a INITRD_MAX_ADDRESS_OFFSET defined
> by the aarch64 architecture. This seems to generally work, as in no one
> has complained about this. However, the code is misleading. Architectures
> should explicitly set INITRD_MAX_ADDRESS_OFFSET. To avoid breaking current
> EFI architectures, set to GRUB_EFI_MAX_USABLE_ADDRESS, effectively allowing
> the entire address range. New architectures will fail to build until this
> macro is set.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
> My reading of a reply on the list[1] is that RISCV has no limit for the
> initrd. But I think it would be good to point to documentation describing
> limitations as in the ARM comments.
>

AIUI, RISC-V may support 3, 4 or 5 levels of paging, and it may depend
on the kernel configuration which of those are actually supported.
This may affect the addressability of the linear region, and given
EDK2's tendency to allocate from the top of memory downwards, imposing
no limit at all may result allocations that the kernel cannot access.

That said, is this even an issue for RISC-V? As far as I remember, the
LoadFile2 based initrd loading method was supported from the
beginning, and so this is mostly dead code anyway on RISC-V, and
perhaps it would be better to simply disable it.



>
> [1] https://lists.gnu.org/archive/html/grub-devel/2021-07/msg00001.html
> ---
>  grub-core/loader/efi/linux.c | 18 ++++++++++++++----
>  1 file changed, 14 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
> index ab8fb35adb05..8f5460ba11e0 100644
> --- a/grub-core/loader/efi/linux.c
> +++ b/grub-core/loader/efi/linux.c
> @@ -28,6 +28,7 @@
>  #include <grub/efi/efi.h>
>  #include <grub/efi/fdtload.h>
>  #include <grub/efi/memory.h>
> +#include <grub/cpu/efi/memory.h>
>  #include <grub/efi/pe32.h>
>  #include <grub/efi/sb.h>
>  #include <grub/i18n.h>
> @@ -290,21 +291,30 @@ grub_linux_unload (void)
>  }
>
>  #if !defined(__i386__) && !defined(__x86_64__)
> +#if defined (__arm__)
>  /*
>   * As per linux/Documentation/arm/Booting
>   * ARM initrd needs to be covered by kernel linear mapping,
>   * so place it in the first 512MB of DRAM.
> - *
> + */
> +#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)
> +#elif defined (__aarch64__)
> +/*
>   * As per linux/Documentation/arm64/booting.txt
>   * ARM64 initrd needs to be contained entirely within a 1GB aligned window
>   * of up to 32GB of size that covers the kernel image as well.
>   * Since the EFI stub loader will attempt to load the kernel near start of
>   * RAM, place the buffer in the first 32GB of RAM.
>   */
> -#ifdef __arm__
> -#define INITRD_MAX_ADDRESS_OFFSET (512U * 1024 * 1024)
> -#else /* __aarch64__ */
>  #define INITRD_MAX_ADDRESS_OFFSET (32ULL * 1024 * 1024 * 1024)
> +#elif defined (__ia64__) || defined (__riscv) || defined (__loongarch_lp64)
> +/*
> + * There has been no investigation into constraints on the initrd address
> + * for these platforms. Allow all the available address space for now.
> + */
> +#define INITRD_MAX_ADDRESS_OFFSET GRUB_EFI_MAX_USABLE_ADDRESS
> +#else
> +#error "Unknown INITRD_MAX_ADDRESS_OFFSET for architecture"
>  #endif
>
>  /*
> --
> 2.34.1
>

