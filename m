Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEWv4-0007V6-0y
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 11:17:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qEWv3-0007Uv-6r
 for grub-devel@gnu.org; Wed, 28 Jun 2023 11:17:21 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qEWv1-0000Ct-GO
 for grub-devel@gnu.org; Wed, 28 Jun 2023 11:17:20 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 370E661343
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 15:17:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1F0EC433CB
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 15:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1687965436;
 bh=2O1cYOCtymPk6/pg1bM0Yg1pwTXEM0elpowa3Y9Bwh0=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=D02xXKqe0H8aQi/2e4GOHKzn3nqoOjhqCJybnu+Bkwz5uytTRB5xEt5rDQu9TNEjy
 hKUhXnkkrU3qpuoJslSOjPjgDdMdxPkB7dRrHa+1PPNtK9TxNypB7O9oNBCvZ9ZDzj
 X6qiY4ctiMfA+SwQ2eBThX0qz7nr4UXBvapHgVlIf4x8o0B3VsRpJf+UVkXhkB7iyM
 A4ACi12Ey3aPaw3s3MjRgbXP/k0ThN32ZKovUoh40U+TsqVzixe5cjbixzTdZrnSZB
 klNaeeOw6TiyTQI/ai8jx1hveRdaUm6NExWt+nntuHAdttOzhdmN7Ofi/S/1fdOaiB
 /wvTqDYN1lPTw==
Received: by mail-lf1-f45.google.com with SMTP id
 2adb3069b0e04-4fb8ede27eeso1695699e87.0
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 08:17:16 -0700 (PDT)
X-Gm-Message-State: AC+VfDxWyfW/GlK3l9DfeLNGUBzV29/2CVc82m1wH28ysoSwYlc0LFwt
 FIPQoLRtdvn+vMbb/4bWYri8kZwMMfgx1rOUoR0=
X-Google-Smtp-Source: ACHHUZ5ww6szTqCW8kkGsa4WmPia7CSUkDXj+bwb3f6qsGoc4JpKkv9GJs2pub33s84wjLsrtq7Z4706I98La8qum6I=
X-Received: by 2002:a19:8c17:0:b0:4f4:dbcc:54da with SMTP id
 o23-20020a198c17000000b004f4dbcc54damr20515429lfd.27.1687965434676; Wed, 28
 Jun 2023 08:17:14 -0700 (PDT)
MIME-Version: 1.0
References: <20230628132915.28651-1-daniel.kiper@oracle.com>
 <20230628132915.28651-2-daniel.kiper@oracle.com>
In-Reply-To: <20230628132915.28651-2-daniel.kiper@oracle.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 28 Jun 2023 17:17:03 +0200
X-Gmail-Original-Message-ID: <CAMj1kXG=Ok-y1esunJv+3gxNe1Z20ioyJ_Yc6Zk2c82uAAZp2Q@mail.gmail.com>
Message-ID: <CAMj1kXG=Ok-y1esunJv+3gxNe1Z20ioyJ_Yc6Zk2c82uAAZp2Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] efi: Drop __grub_efi_api attribute from
 shim_lock->verify() call
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, development@efficientek.com, 
 dimitri.ledkov@canonical.com, julian.klode@canonical.com, mjg59@srcf.ucam.org, 
 pjones@redhat.com, rshailu.yash@gmail.com, tobias.powalowski@googlemail.com, 
 thomas.frauendorfer@gmail.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 28 Jun 2023 15:17:21 -0000

On Wed, 28 Jun 2023 at 15:29, Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> ... because (surprisingly) it uses System V AMD64 ABI on x86-64
> architecture...
>
> Fixes: 6a080b9cd (efi: Add calling convention annotation to all prototypes)
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>

Acked-by: Ard Biesheuvel <ardb@kernel.org>

> ---
>  include/grub/efi/api.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> index 16161e1f0..f3c50ed5d 100644
> --- a/include/grub/efi/api.h
> +++ b/include/grub/efi/api.h
> @@ -1777,7 +1777,7 @@ typedef struct grub_efi_block_io grub_efi_block_io_t;
>
>  struct grub_efi_shim_lock_protocol
>  {
> -  grub_efi_status_t (__grub_efi_api *verify) (void *buffer, grub_uint32_t size);
> +  grub_efi_status_t (*verify) (void *buffer, grub_uint32_t size);
>  };
>  typedef struct grub_efi_shim_lock_protocol grub_efi_shim_lock_protocol_t;
>
> --
> 2.11.0
>

