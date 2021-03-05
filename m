Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lI9ds-0006l8-C1
	for mharc-grub-devel@gnu.org; Fri, 05 Mar 2021 07:33:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:44540)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1lI9dq-0006jL-EP
 for grub-devel@gnu.org; Fri, 05 Mar 2021 07:33:14 -0500
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135]:44727)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <thomas.frauendorfer@gmail.com>)
 id 1lI9do-0002SN-38
 for grub-devel@gnu.org; Fri, 05 Mar 2021 07:33:14 -0500
Received: by mail-lf1-x135.google.com with SMTP id p21so3276738lfu.11
 for <grub-devel@gnu.org>; Fri, 05 Mar 2021 04:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=8mO7SIbl/o51G/2DpsTUtklKqCVM0Bj7nByZLnsXVJA=;
 b=uLJIO9eCFqsFG1iL54kikRxsv5Z11JlVo4gT0UnlN2Mp120fCzRlEKifbsmAmJCatX
 roQcM9u4H3icriMKOHHgT5Q1PjRhcEeLVkatYgXM/oWcE9pLp4jNgnm+Gs/CFDVu8Q58
 1boVsKgjNL6e4HX4/mFV0ayQHVC6UHy64S1xwDqLAEsfRQaITeV6ZHT+NQJt5lou1qEQ
 k0gaZ8T1GiMSikl6DMbvjLOfcqORbe6K43SGT02xWfqTaalDt0uxBFrNUpnFkzTnWRIt
 EmiZCLn9wmv0pZQWcd8ZnphpCCNi9CwTJauB2HD6cnROhY+GzSsF2vHExbbWFx5/hlXW
 s9aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=8mO7SIbl/o51G/2DpsTUtklKqCVM0Bj7nByZLnsXVJA=;
 b=iJVFFOvKyAdVuevANGmGzyFB12PfMDa8RKf+8EuJGs/G+8RuZclwmQtCsIuywqHWsC
 DyCeztNECoQJm4edCIEx8eWnX10/zzcKA2sS1AuVXLEasinGuIihct6p0kj7Oeh8e+Nx
 NBE2PF1VOlb57mr0Rf+9Vs4BS3qRcsGSdl+olRqjbzP33i4h87bzGiyY/uvrfUgmJrEz
 5F8+plLjYAjFHpC5c0T5lA1zuXh5oONtb2MJqXQqPAbKep60NZzZhz1CrC701QEgbcqG
 J5Ozi/b/ShBjUEREPJiPaLvQmtOnHbqdBfqCD/OggL50rZRifnDgvkiBWD3yyWs2mF4c
 vjyw==
X-Gm-Message-State: AOAM532lVqs8V3xC36K+g/mEkZptQAl8H0+GpAHGvbgjYbdp+xBkDgo6
 NJ73Jafa2/K+KvHevD12HxoEz8yC3scuIK83TCq0nkJ7QtU=
X-Google-Smtp-Source: ABdhPJwNh8mR9JkaC4cL5O+7/5gj++JWgR+D/HunkDmry4fUD9r0d54gFF4M+0utK33bKbaHz0n/4Z8ftqJMiS+Fb04=
X-Received: by 2002:ac2:5a11:: with SMTP id q17mr5566814lfn.354.1614947588712; 
 Fri, 05 Mar 2021 04:33:08 -0800 (PST)
MIME-Version: 1.0
References: <20210305121126.23928-1-mchang@suse.com>
In-Reply-To: <20210305121126.23928-1-mchang@suse.com>
From: Thomas Frauendorfer <thomas.frauendorfer@gmail.com>
Date: Fri, 5 Mar 2021 13:32:57 +0100
Message-ID: <CAChj19NEj5+O=KyXf9n2D-XNzVN0+g_UH+GLHzw4fhwvG0KJVg@mail.gmail.com>
Subject: Re: [PATCH] Add chainloaded image as shim's verifiable object
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::135;
 envelope-from=thomas.frauendorfer@gmail.com; helo=mail-lf1-x135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 05 Mar 2021 12:33:14 -0000

On Fri, Mar 5, 2021 at 1:12 PM Michael Chang via Grub-devel
<grub-devel@gnu.org> wrote:
>
> While attempting to dual boot Microsoft Windows with efi chainloader, it
> failed with below error when secure boot was enabled.
>
> error ../../grub-core/kern/verifiers.c:119:verification requested but
> nobody cares: /EFI/Microsoft/Boot/bootmgfw.efi.
>
> It is a regression, as previously it worked without problem.
>
> It turns out chainloading image has been locked down introduced by
>
> 578c95298 kern: Add lockdown support
>
> However we should consider it as verifiable object to shim to allow
> booting in secure boot enabled mode. The chainloaded image could also
> have trusted signature signed by vendor with their pubkey cert in db.
> For that matters it's usage should not be locked down in secure boot,
> and instead use shim to validate it's signature before running it.
>
> Signed-off-by: Michael Chang <mchang@suse.com>

[cut out]

>        /* Fall through. */
> diff --git a/grub-core/kern/lockdown.c b/grub-core/kern/lockdown.c
> index 0bc70fd42..e1fd1c1e2 100644
> --- a/grub-core/kern/lockdown.c
> +++ b/grub-core/kern/lockdown.c
> @@ -48,7 +48,6 @@ lockdown_verifier_init (grub_file_t io __attribute__ ((unused)),
>      case GRUB_FILE_TYPE_PXECHAINLOADER:
>      case GRUB_FILE_TYPE_PCCHAINLOADER:
>      case GRUB_FILE_TYPE_COREBOOT_CHAINLOADER:
> -    case GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE:
>      case GRUB_FILE_TYPE_ACPI_TABLE:
>      case GRUB_FILE_TYPE_DEVICE_TREE_IMAGE:
>        *flags = GRUB_VERIFY_FLAGS_DEFER_AUTH;
> --
> 2.26.2

The lockdown verifier makes sure that at least one verifer has
validated the image.
So removing GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE from it is a very bad idea.

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.orgthe
> https://lists.gnu.org/mailman/listinfo/grub-devel

