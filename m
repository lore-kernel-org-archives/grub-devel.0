Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEFal-0000Iz-Km
	for mharc-grub-devel@gnu.org; Tue, 27 Jun 2023 16:47:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qEFal-0000Iq-38
 for grub-devel@gnu.org; Tue, 27 Jun 2023 16:47:15 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qEFaf-0000hq-6o
 for grub-devel@gnu.org; Tue, 27 Jun 2023 16:47:14 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 9F40E611F0
 for <grub-devel@gnu.org>; Tue, 27 Jun 2023 20:46:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 110C8C433C0
 for <grub-devel@gnu.org>; Tue, 27 Jun 2023 20:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1687898815;
 bh=1CPdB7D4gwJAbNuM6eGcqTDDnSfv24rm71r8InKgQZc=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=PTgxzUSyNtfttINw+dvbPqTgx8V4CZGYYlbpRDZFy7RpCoar+cf59F0hLqJ6vuQ8Z
 jXTRcTbA5pfNIp1wHSbj6FWHmwN+IXfXWYKMKVgIemhkgf67c5oanyRvEHS/TOj+AO
 z3uow2yhR7uaSEVW3aXGqBVMo+r2ytXeeyk5yeuiVYrG+LTvGXsgYncMVs9+B3RTIS
 DveZDnK48mzXcRm6bsVLfl3+OIR0yjFG4a6RpKiInuzSSc5fPAWtHLLB8RirlGKyFW
 6y760mNrJS3drdzURl3d3v9uHbr4X0Ld2vyRb2PJHbKyEF/epV4Fz76XA+U7GYKXHT
 kmK3gkFxvOBtw==
Received: by mail-lf1-f48.google.com with SMTP id
 2adb3069b0e04-4fb41682472so4672279e87.2
 for <grub-devel@gnu.org>; Tue, 27 Jun 2023 13:46:54 -0700 (PDT)
X-Gm-Message-State: AC+VfDwEyNrYJ5VaDv+kOGwC48kDZ4TeBv+hpvnQNZ5pfAVHCmFqLXjx
 MRjDGaIF9uMUCiud+5qktgiG2h8mvy9zS23vpNw=
X-Google-Smtp-Source: ACHHUZ6v9nB/XbtLAfu3ev27q84r7dXJAmmhvUEqLFSZbi4u96PJ4uVD3OUGWMGx9JpVSXxhFfok6OadLf7yhSngzeo=
X-Received: by 2002:a19:6d02:0:b0:4f6:3000:4d4d with SMTP id
 i2-20020a196d02000000b004f630004d4dmr21495419lfc.38.1687898813030; Tue, 27
 Jun 2023 13:46:53 -0700 (PDT)
MIME-Version: 1.0
References: <20230627191852.17504-1-development@efficientek.com>
In-Reply-To: <20230627191852.17504-1-development@efficientek.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Tue, 27 Jun 2023 22:46:41 +0200
X-Gmail-Original-Message-ID: <CAMj1kXGmSr1=X2_0f9yDfnXF6XeMSNVKV+Z5j2xF7W0DusnR6Q@mail.gmail.com>
Message-ID: <CAMj1kXGmSr1=X2_0f9yDfnXF6XeMSNVKV+Z5j2xF7W0DusnR6Q@mail.gmail.com>
Subject: Re: [PATCH] efi: Print EFI status as hex number instead of uint
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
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
X-List-Received-Date: Tue, 27 Jun 2023 20:47:15 -0000

On Tue, 27 Jun 2023 at 21:19, Glenn Washburn
<development@efficientek.com> wrote:
>
> EFI status codes are of different classes depending on the first byte and
> all error status codes defined in appendix D of the main spec start from 1
> and have the high bit set. When printing as a uint, the decimal is a very
> large number that needs have the high bit cleared get the spec error code.
> This can be easily visually done by a human if the number is printed as hex.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/loader/efi/linux.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
> index c1eef7c9865f..ca6f60519d73 100644
> --- a/grub-core/loader/efi/linux.c
> +++ b/grub-core/loader/efi/linux.c
> @@ -234,7 +234,7 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char *args)
>    status = b->start_image (image_handle, 0, NULL);
>
>    /* When successful, not reached */
> -  grub_error (GRUB_ERR_BAD_OS, "start_image() returned %" PRIuGRUB_EFI_UINTN_T, status);
> +  grub_error (GRUB_ERR_BAD_OS, "start_image() returned %" PRIxGRUB_EFI_UINTN_T, status);

Maybe add the 0x prefix to the format string as well?

>    grub_efi_free_pages ((grub_addr_t) loaded_image->load_options,
>                        GRUB_EFI_BYTES_TO_PAGES (loaded_image->load_options_size));
>  unload:
> --
> 2.34.1
>

