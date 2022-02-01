Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEyRD-0006Jc-3K
	for mharc-grub-devel@gnu.org; Tue, 01 Feb 2022 14:03:36 -0500
Received: from eggs.gnu.org ([209.51.188.92]:54536)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nEyR0-0006GX-2M
 for grub-devel@gnu.org; Tue, 01 Feb 2022 14:03:23 -0500
Received: from [2607:f8b0:4864:20::82c] (port=33588
 helo=mail-qt1-x82c.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nEyQn-0006jL-6T
 for grub-devel@gnu.org; Tue, 01 Feb 2022 14:03:14 -0500
Received: by mail-qt1-x82c.google.com with SMTP id i4so15359101qtr.0
 for <grub-devel@gnu.org>; Tue, 01 Feb 2022 11:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=SI9DrAbLSajNik6I43Oc9kZzea0WKnWemFaXncrOcmM=;
 b=5/HrZdXeS7wx+/WwCFN4tPn2VAGh6TS7jJpj/UezLJFuyahyqGPnr+pHlPAPblFKSV
 actr1OTDgdG8i1o/J3v3mHZUjZM1hPwBNcnEWhQzEojsj4uRjiAmxtxK4M7N4qMLbbQg
 eDlObDgdILsO/VgWfBd8tyzv7MdVQZfottAF0tPHGRmlo7yjuSr7BsX/VO5g+KxOO3hR
 5gB9779JYGCAvEk/NNIeJmCKYjpcQE0XOEeGUJROBgZxZkfafv32zA6J3KbYB1isMY0k
 3uswOFCZZRWgBma6pQXvrqxwcdf20PSMAUoUAW7CyoZc1r5NxbUxOoC+rXc259W8eKM9
 ERDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=SI9DrAbLSajNik6I43Oc9kZzea0WKnWemFaXncrOcmM=;
 b=GSbiXPfZABgun3ay2ayPJwTfUGSXGvvjK6YhOo45qENBP2S2OSGa2g3BkIuvty/3f5
 E4ufwHI/G8HfWQhfhHV/LIA2w5dqCmFfznVAB8rHdyNMpglLU1uUaWGAWgs6QUH7w4zZ
 MiGES0C6u40QUNQhPkrR2cFTKuxJAfgtSfu/vpJ840wZMHTG8rvT2ZKMxtuGsPKGl5fN
 dl665K/E1oCIBR7kjuQcEUVsHI6Ei32cw9aIv1lX/UEEhvUgS6qP1au+8kPOGJ7dZbo2
 3w02bqPVToaOdX8S8UKutEWjuwAnGfe5wCOcTvJDY2CyVmdVzbQ2oprLAB6w5PEqaGAJ
 62Pg==
X-Gm-Message-State: AOAM5307y03QW1psTODcVLtcFDkiXBcQYq9K6QPfNRRo7tJV916dF50F
 u+YYiN26lG+j5w7pL2yr71omvA==
X-Google-Smtp-Source: ABdhPJwhOEt9jgi+61LSgY1ECwziraRv97lX5JeWAEVIdHy2ddldNdXsbXt1xEfWKTGQl+F/OiXp9A==
X-Received: by 2002:a05:622a:30f:: with SMTP id
 q15mr20164593qtw.206.1643742155536; 
 Tue, 01 Feb 2022 11:02:35 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id w1sm2709043qkp.99.2022.02.01.11.02.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Feb 2022 11:02:35 -0800 (PST)
Date: Tue, 1 Feb 2022 12:59:52 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl, darren.kenny@oracle.com,
 ps@pks.im, dja@axtens.net
Subject: Re: [PATCH v3 0/4] Update gnulib and drop some patches
Message-ID: <20220201110932.531e3a8c@crass-HP-ZBook-15-G2>
In-Reply-To: <20220127194000.111318-1-rharwood@redhat.com>
References: <20220127194000.111318-1-rharwood@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82c
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82c;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82c.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 01 Feb 2022 19:03:28 -0000

On Thu, 27 Jan 2022 14:39:56 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> Changes in this version:
> - Make the version of bootstrap match what it's supposed to
> - Restore fix-width.patch at dkiper's request
>=20
> Be well,
> --Robbie

I presume this has been build tested, right?

I'm getting the following compiler error with gcc 10.1.0:

In file included from
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/disk /luks2.c:30:
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/disk/luks2.c: In
function =E2=80=98luks2_verify_key=E2=80=99:
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/disk/luks2.c:398:75:
error: pointer targets in passing argument 5 of =E2=80=98base64_decode_ctx=
=E2=80=99
differ in signedness [-Werror=3Dpointer-sign] 398 |   if (!base64_decode
(d->digest, grub_strlen (d->digest), (char *)digest, &digestlen)) |
                                                                      ^~~~~=
~~~~~
|
    | |
          grub_size_t * {aka long unsigned int *}
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/base64.h:5=
9:50:
note: in definition of macro =E2=80=98base64_decode=E2=80=99 59 |
base64_decode_ctx (NULL, in, inlen, out, outlen) |
                            ^~~~~~
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/base64.h:5=
2:59:
note: expected =E2=80=98idx_t *=E2=80=99 {aka =E2=80=98long int *=E2=80=99}=
 but argument is of type
=E2=80=98grub_size_t *=E2=80=99 {aka =E2=80=98long unsigned int *=E2=80=99}
   52 |                                char *restrict out, idx_t
*outlen); |
~~~~~~~^~~~~~
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/disk/luks2.c:400:69:
error: pointer targets in passing argument 5 of =E2=80=98base64_decode_ctx=
=E2=80=99
differ in signedness [-Werror=3Dpointer-sign] 400 |   if (!base64_decode
(d->salt, grub_strlen (d->salt), (char *)salt, &saltlen)) |
                                                        ^~~~~~~~ |
                                                               | |
                                                               grub_size_t
* {aka long unsigned int *}
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/base64.h:5=
9:50:
note: in definition of macro =E2=80=98base64_decode=E2=80=99 59 |
base64_decode_ctx (NULL, in, inlen, out, outlen) |
                            ^~~~~~
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/base64.h:5=
2:59:
note: expected =E2=80=98idx_t *=E2=80=99 {aka =E2=80=98long int *=E2=80=99}=
 but argument is of type
=E2=80=98grub_size_t *=E2=80=99 {aka =E2=80=98long unsigned int *=E2=80=99}=
 52 |
        char *restrict out, idx_t *outlen); |
                         ~~~~~~~^~~~~~
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/disk/luks2.c: In
function =E2=80=98luks2_decrypt_key=E2=80=99:
home/g10/grub-tests-uml-update-gnulib/grub/grub-core/disk/luks2.c:439:22:
error: pointer targets in passing argument 5 of =E2=80=98base64_decode_ctx=
=E2=80=99
differ in signedness [-Werror=3Dpointer-sign] 439 |        (char *)salt,
&saltlen)) |                      ^~~~~~~~ |                      |
      |                      grub_size_t * {aka long unsigned int *}
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/base64.h:5=
9:50:
note: in definition of macro =E2=80=98base64_decode=E2=80=99 59 |
base64_decode_ctx (NULL, in, inlen, out, outlen) |
                            ^~~~~~
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/base64.h:5=
2:59:
note: expected =E2=80=98idx_t *=E2=80=99 {aka =E2=80=98long int *=E2=80=99}=
 but argument is of type
=E2=80=98grub_size_t *=E2=80=99 {aka =E2=80=98long unsigned int *=E2=80=99}=
 52 |
        char *restrict out, idx_t *outlen); |
                         ~~~~~~~^~~~~~
cc1: all warnings being treated as errors

Should be an easy fix. What compiler version are you using?

Glenn

>=20
> Robbie Harwood (4):
>   Use visual indentation in config.h.in
>   Drop gnulib fix-base64.patch
>   Drop gnulib no-abort.patch
>   Update gnulib version and drop most gnulib patches
>=20
>  bootstrap                                     | 319 ++++++++++--------
>  bootstrap.conf                                |  18 +-
>  conf/Makefile.extra-dist                      |   8 -
>  config.h.in                                   |  78 +++--
>  configure.ac                                  |   2 +-
>  grub-core/Makefile.core.def                   |   1 +
>  grub-core/lib/gnulib-patches/fix-base64.patch |  21 --
>  .../lib/gnulib-patches/fix-null-deref.patch   |  13 -
>  .../gnulib-patches/fix-null-state-deref.patch |  12 -
>  .../fix-regcomp-uninit-token.patch            |  15 -
>  .../fix-regexec-null-deref.patch              |  12 -
>  .../gnulib-patches/fix-uninit-structure.patch |  11 -
>  .../lib/gnulib-patches/fix-unused-value.patch |  14 -
>  grub-core/lib/gnulib-patches/no-abort.patch   |  26 --
>  grub-core/lib/posix_wrap/sys/types.h          |   7 +-
>  grub-core/lib/xzembed/xz.h                    |   5 +-
>  16 files changed, 248 insertions(+), 314 deletions(-)
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-base64.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-null-deref.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-null-state-deref.pat=
ch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-regcomp-uninit-token=
.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-regexec-null-deref.p=
atch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-uninit-structure.pat=
ch
>  delete mode 100644 grub-core/lib/gnulib-patches/fix-unused-value.patch
>  delete mode 100644 grub-core/lib/gnulib-patches/no-abort.patch
>=20

