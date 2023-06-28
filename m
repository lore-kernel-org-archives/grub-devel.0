Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qEWxk-0000qU-DT
	for mharc-grub-devel@gnu.org; Wed, 28 Jun 2023 11:20:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qEWxi-0000qK-FX
 for grub-devel@gnu.org; Wed, 28 Jun 2023 11:20:06 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1qEWxg-0001LW-IR
 for grub-devel@gnu.org; Wed, 28 Jun 2023 11:20:06 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id A55CE6135B
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 15:20:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9613FC433D9
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 15:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1687965602;
 bh=DS2Yrl1pALAb7iEDG/CH+byAma56x6fa5Bri3ZR3eBY=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=Zs1bJd4AE90v7Sb+cVec6XkQ4JPLTYCl39GZ5dtvyHBdsyb1E+dfPPuTmvdroeSC5
 XpWdriri7rRvz3+M2N5WFozuNJkX5Q5vL+zMTK1p9sL1ATYS1Tx6mIwX+Sy5yo9Xt7
 rF3jTj/P3Ncu8q3bIZrtKtSa6pcWMarRWcfTUR1cZnjlL1adfm7g73fNiMotxlk7Xb
 xXPNbSXMyl/eYXorAr0JP1qU69m+yAg4GVan134dUI3ErdCSopAdZgbANdDnAECmZ+
 ajzdMpykRd6Ue2sQQr3NfteUyXerUc/6GU4xhlgLvWyfwXfII7X0o1NxSCjhe8a+QG
 5avwkFDd5vzOg==
Received: by mail-lf1-f46.google.com with SMTP id
 2adb3069b0e04-4fb761efa7aso5357474e87.0
 for <grub-devel@gnu.org>; Wed, 28 Jun 2023 08:20:02 -0700 (PDT)
X-Gm-Message-State: AC+VfDxsAdgIvxbxTZ7fJGiBFEn1MxJ0WbglI4WMbL21iTa74qBIbFR2
 3QGfsH9rXjTRhlQL8S7v4lJ2fRGdG0oe43gygbs=
X-Google-Smtp-Source: ACHHUZ7R2P0zudNJH+6NsCMwWIa88sCG9cPDIChuuJ6ygoaCYkOzqZU9DeKnxMD/14Fj5hOKjU7KndJFjoCz+fW1/Pg=
X-Received: by 2002:a19:5f07:0:b0:4dd:9f86:859d with SMTP id
 t7-20020a195f07000000b004dd9f86859dmr20016074lfb.13.1687965600517; Wed, 28
 Jun 2023 08:20:00 -0700 (PDT)
MIME-Version: 1.0
References: <20230628132915.28651-1-daniel.kiper@oracle.com>
 <20230628132915.28651-3-daniel.kiper@oracle.com>
In-Reply-To: <20230628132915.28651-3-daniel.kiper@oracle.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 28 Jun 2023 17:19:49 +0200
X-Gmail-Original-Message-ID: <CAMj1kXEWwP_FG5-NsAqXKx8fjGha5M1+0HF=WNUuYysoKyjvNw@mail.gmail.com>
Message-ID: <CAMj1kXEWwP_FG5-NsAqXKx8fjGha5M1+0HF=WNUuYysoKyjvNw@mail.gmail.com>
Subject: Re: [PATCH 2/2] efi: Fallback to legacy mode if shim is loaded on x86
 archs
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
X-List-Received-Date: Wed, 28 Jun 2023 15:20:06 -0000

On Wed, 28 Jun 2023 at 15:29, Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> The LoadImage() provided by the shim does not consult MOK when loading
> an image. So, simply signature verification fails when it should not.
> This means we cannot use Linux EFI stub to start the kernel when the
> shim is loaded. We have to fallback to legacy mode on x86 architectures.
> This is not possible on other architectures due to lack of legacy mode.
>
> This is workaround which should disappear when the shim provides
> LoadImage() which looks up MOK during signature verification.
>
> On the occasion align constants in include/grub/efi/sb.h.
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/kern/efi/sb.c      | 10 ++++++++++
>  grub-core/loader/efi/linux.c | 13 +++++++++++++
>  include/grub/efi/sb.h        |  5 ++++-
>  3 files changed, 27 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
> index 80cfa0888..60550a6da 100644
> --- a/grub-core/kern/efi/sb.c
> +++ b/grub-core/kern/efi/sb.c
> @@ -32,6 +32,8 @@
>
>  static grub_guid_t shim_lock_guid = GRUB_EFI_SHIM_LOCK_GUID;
>
> +static bool shim_lock_enabled = false;
> +
>  /*
>   * Determine whether we're in secure boot mode.
>   *
> @@ -215,6 +217,14 @@ grub_shim_lock_verifier_setup (void)
>    /* Enforce shim_lock_verifier. */
>    grub_verifier_register (&shim_lock_verifier);
>
> +  shim_lock_enabled = true;
> +
>    grub_env_set ("shim_lock", "y");
>    grub_env_export ("shim_lock");
>  }
> +
> +bool
> +grub_is_shim_lock_enabled (void)
> +{
> +  return shim_lock_enabled;
> +}
> diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
> index c1eef7c98..5fb2ad01f 100644
> --- a/grub-core/loader/efi/linux.c
> +++ b/grub-core/loader/efi/linux.c
> @@ -29,6 +29,7 @@
>  #include <grub/efi/fdtload.h>
>  #include <grub/efi/memory.h>
>  #include <grub/efi/pe32.h>
> +#include <grub/efi/sb.h>
>  #include <grub/i18n.h>
>  #include <grub/lib/cmdline.h>
>  #include <grub/verify.h>
> @@ -458,6 +459,18 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
>
>    grub_dl_ref (my_mod);
>
> +#if defined(__i386__) || defined(__x86_64__)
> +  if (grub_is_shim_lock_enabled () == true)
> +    {
> +      err = grub_cmd_linux_x86_legacy (cmd, argc, argv);
> +

Even if we only have a fallback on x86, we may encounter this
condition on other architectures too, so I think the check should be
generic, and only the fallback specific.

Not sure what to do on other architecures, though - there is no
backward compatibility concern here (at least not wrt users of
mainline GRUB), so we could still *try* to use the firmware's
loadimage/startimage, but perhaps issue a diagnostic message at the
very least?


> +      if (err == GRUB_ERR_NONE)
> +       return GRUB_ERR_NONE;
> +      else
> +       goto fail;
> +    }
> +#endif
> +
>    if (argc == 0)
>      {
>        grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> diff --git a/include/grub/efi/sb.h b/include/grub/efi/sb.h
> index 30c4335bb..49a9ad01c 100644
> --- a/include/grub/efi/sb.h
> +++ b/include/grub/efi/sb.h
> @@ -22,7 +22,7 @@
>  #include <grub/types.h>
>  #include <grub/dl.h>
>
> -#define GRUB_EFI_SECUREBOOT_MODE_UNSET 0
> +#define GRUB_EFI_SECUREBOOT_MODE_UNSET         0
>  #define GRUB_EFI_SECUREBOOT_MODE_UNKNOWN       1
>  #define GRUB_EFI_SECUREBOOT_MODE_DISABLED      2
>  #define GRUB_EFI_SECUREBOOT_MODE_ENABLED       3
> @@ -31,6 +31,9 @@
>  extern grub_uint8_t
>  EXPORT_FUNC (grub_efi_get_secureboot) (void);
>
> +extern bool
> +EXPORT_FUNC (grub_is_shim_lock_enabled) (void);
> +
>  extern void
>  grub_shim_lock_verifier_setup (void);
>  #else
> --
> 2.11.0
>

