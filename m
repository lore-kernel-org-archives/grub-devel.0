Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lIBCI-0002Qi-MQ
	for mharc-grub-devel@gnu.org; Fri, 05 Mar 2021 09:12:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:42750)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1lI9TT-0002tr-3e
 for grub-devel@gnu.org; Fri, 05 Mar 2021 07:22:31 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:39041)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_CBC_SHA1:128)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1lI9TR-0006Ai-6D
 for grub-devel@gnu.org; Fri, 05 Mar 2021 07:22:30 -0500
Received: from mail-io1-f69.google.com ([209.85.166.69])
 by youngberry.canonical.com with esmtps
 (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.86_2)
 (envelope-from <dimitri.ledkov@canonical.com>) id 1lI9TO-0007JI-CT
 for grub-devel@gnu.org; Fri, 05 Mar 2021 12:22:26 +0000
Received: by mail-io1-f69.google.com with SMTP id a12so1737731ioe.5
 for <grub-devel@gnu.org>; Fri, 05 Mar 2021 04:22:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=38bQ23sWTo8vEjP4PhI7EihUFKTDVZGzg9u/jmrUBFI=;
 b=arqEzkYOgTqOJV+/W6poR70E0uSdH9bVva0j4PIdsBw2KvY0iAP1OjMuit5jkvoIgq
 bxr68bor109kUacTT3+jfWdwxkEjX/8UVU4h3+h5YGuxCXHJF9iBMNAmcpy+elepnmOm
 qOToqJlhnmF7cmkuOS1bp/2G7QOPpCI0WTUWw9gc2TgSqjuwfWc5R9TZFeHywdVtGVvi
 29sU/94viwIzp2g9V5o6u//G1U6hCvyzVo64xjhUD8jzzNhwkLlvi6ATZgXLA+INCog3
 kwuBKWSdyolniag9hFS71oor3TTDdkGDkj+ws/v2xqROrBMQaAZsT9nxZk4orJcKoq0L
 ZwiA==
X-Gm-Message-State: AOAM530610MijaNbJ/ADgzB8so94Nl9u4WOiu+flrgDrimDBLoGRlbYL
 qZz/cuIHxDk5x1aWeYTtaL2wU2CTdP1d5VTIFEZIIbIjfjwE/bxQYemp2J/bI8NSKaUUDPDFrbJ
 xcm3tnQp1yNuy3olGLQtFWK575aNX3eieLaEzNdaJAUea
X-Received: by 2002:a05:6e02:1a0c:: with SMTP id
 s12mr8669478ild.177.1614946945371; 
 Fri, 05 Mar 2021 04:22:25 -0800 (PST)
X-Google-Smtp-Source: ABdhPJxCpeDwlHMvhieXj+lEBz+UThoWrh7ajVY+fo/CRPwC172a6WxfsvAIo0fNkK1esHbI7Ejcb9kOwJpvlVBt3uI=
X-Received: by 2002:a05:6e02:1a0c:: with SMTP id
 s12mr8669453ild.177.1614946945018; 
 Fri, 05 Mar 2021 04:22:25 -0800 (PST)
MIME-Version: 1.0
References: <20210305121126.23928-1-mchang@suse.com>
In-Reply-To: <20210305121126.23928-1-mchang@suse.com>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Fri, 5 Mar 2021 12:21:49 +0000
Message-ID: <CADWks+bYZCws0V3D_aXJ1YN+=xVS6OGdY+Xq4xvJ9-ERYGrxjw@mail.gmail.com>
Subject: Re: [PATCH] Add chainloaded image as shim's verifiable object
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: none client-ip=91.189.89.112;
 envelope-from=dimitri.ledkov@canonical.com; helo=youngberry.canonical.com
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_HI=-5,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 05 Mar 2021 09:12:47 -0500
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
X-List-Received-Date: Fri, 05 Mar 2021 12:22:31 -0000

This is not an oversight but intentional.

Currently there is no chainloader support with SBAT as further
development is required to ensure policy is applied correctly. Once
SBAT support for chainloading is defined, it will be introduced.

And yes it is intended to continue to allow "boot windows" as the menu
entry in grub.

On Fri, Mar 5, 2021 at 12:12 PM Michael Chang via Grub-devel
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
> ---
>  grub-core/kern/efi/sb.c   | 1 +
>  grub-core/kern/lockdown.c | 1 -
>  2 files changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
> index 41dadcd14..96d237722 100644
> --- a/grub-core/kern/efi/sb.c
> +++ b/grub-core/kern/efi/sb.c
> @@ -129,6 +129,7 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
>      case GRUB_FILE_TYPE_BSD_KERNEL:
>      case GRUB_FILE_TYPE_XNU_KERNEL:
>      case GRUB_FILE_TYPE_PLAN9_KERNEL:
> +    case GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE:
>        *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
>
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
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards,

Dimitri.

