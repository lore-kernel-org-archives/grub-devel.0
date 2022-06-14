Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o19LP-0000DX-Vw
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 12:24:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47170)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1o19LO-0000B9-Em
 for grub-devel@gnu.org; Tue, 14 Jun 2022 12:24:42 -0400
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536]:33473)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1o19LL-0007F5-RG
 for grub-devel@gnu.org; Tue, 14 Jun 2022 12:24:42 -0400
Received: by mail-ed1-x536.google.com with SMTP id eo8so4175681edb.0
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 09:24:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=EcclXrTVy08/uAS1MibhHJmJj5TRIuXqIeDgSkiBsls=;
 b=R1rZiTCliFKtP1GprVwjrp3YAecj/XjV9uIEP3SmRgCOBNv0xr1wIXrSHp6rNEn2Nz
 DC4boO/9JdR55DlHadL57M1GeonKu4OPjmBifOBuSEahjiuGAtOlu/RTWRf0PVc9mVT7
 Z9Qmb6uoMsQmzE0OsTRlynx4I8UEfPvbmrZOkVyTEAqFvr0KXIwqSYWMYfErKjnf4G05
 4sLZ0OIUakch87Ilg0n0jpGWumvQFwvwukkMOHA1uSiTlBm0WVziUCOBqkDbEkGONLLR
 KIQrZu+CVDQbfnwVA9qV2Vkd4J+HPyk1EpqlekDRghsJvQzOcwZGacvRODJQgKoZmP9D
 n7yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=EcclXrTVy08/uAS1MibhHJmJj5TRIuXqIeDgSkiBsls=;
 b=DGDzxeUdDbw/qxoGpZ2WrEwplEnX4H0I5NTNuKzGL2xrrYKY6Pe5aEUxUNglRQflaT
 4t6bGvCb4vlOOCz9qUH9T2dioSMjo+63WdUUw16gGyGIawzndTpsk6+h+dJ3dTwmBWWs
 ydzTQqwEYOLo7Vpa2vjc2ho1yO4wOcmYdFfqDv0Gfhy3egOVgfiTMPdZ6MxD+7r44QO/
 OXopYf6VUFoV1akK3aoIrCYnj0D6LIBLDacLBQ18GO1tialLyKEBMZT3BN45njmYHZjz
 O9ADpS4Cb+gjT6zqLQ0gHgHzvqgREcxFJR1s6GA3ONYUx5CCDFEelQ4rMGiVB5JDv8N4
 BpGQ==
X-Gm-Message-State: AOAM532dneegJUJq6yz4lZ82OA81OsUpCp8FmbdId4Suufi2RZU/ir0X
 FMJqDEBvncQhkfugGrDkPjJ7w6O6j++XwbY+Q0MLmrqF
X-Google-Smtp-Source: ABdhPJzFV1DyNkH1Pkbmor0uuLfgoZYqjEWMetCxLZ/6OkZ/4qoX86FqpitpCYFb75O5bfjkHZLsyp4mzvQ037hHBTI=
X-Received: by 2002:a05:6402:3489:b0:431:3565:4cb0 with SMTP id
 v9-20020a056402348900b0043135654cb0mr6947513edc.135.1655223876528; Tue, 14
 Jun 2022 09:24:36 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1655213266.git.darren.kenny@oracle.com>
 <27577c50039bf5debf47faefa9f03d8bc9d128e8.1655213266.git.darren.kenny@oracle.com>
In-Reply-To: <27577c50039bf5debf47faefa9f03d8bc9d128e8.1655213266.git.darren.kenny@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 14 Jun 2022 18:24:23 +0200
Message-ID: <CAEaD8JNLEFB+7Qk-Sgc-9OvqiJwpM7uzy7G8VrLprRX0naKE4Q@mail.gmail.com>
Subject: Re: [PATCH 1/1] gensymlist: fix clang build with exporting of
 __builtin_trap
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x536.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Tue, 14 Jun 2022 16:24:42 -0000

On Tue, Jun 14, 2022 at 3:37 PM Darren Kenny <darren.kenny@oracle.com> wrote:
>
> clang expands the abort function to __builtin_trap, but that cannot be
> exported.
>
> The script that generates the symlist.c file should also exclude any
> symbols that start with __builtin_.
This patch will break many platforms including PPC which rely on
functions like __builtin_bswap*
>
> Signed-off-by: Darren Kenny <darren.kenny@oracle.com>
> ---
>  grub-core/gensymlist.sh | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/grub-core/gensymlist.sh b/grub-core/gensymlist.sh
> index 5074ef6aad58..a2e5b85d0a71 100644
> --- a/grub-core/gensymlist.sh
> +++ b/grub-core/gensymlist.sh
> @@ -58,6 +58,7 @@ EOF
>
>  (while read LINE; do echo $LINE; done) \
>    | grep -v '^#' \
> +  | grep -v 'EXPORT_FUNC *(__builtin_[a-zA-Z0-9_]*)' \
>    | sed -n \
>          -e '/EXPORT_FUNC *([a-zA-Z0-9_]*)/{s/.*EXPORT_FUNC *(\([a-zA-Z0-9_]*\)).*/      {"\1", \1, 1},/;p;}' \
>          -e '/EXPORT_VAR *([a-zA-Z0-9_]*)/{s/.*EXPORT_VAR *(\([a-zA-Z0-9_]*\)).*/      {"\1", (void *) \&\1, 0},/;p;}' \
> --
> 2.31.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
Regards
Vladimir 'phcoder' Serbinenko

