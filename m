Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mIE9p-0000L9-W0
	for mharc-grub-devel@gnu.org; Mon, 23 Aug 2021 13:54:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34594)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maskray@google.com>)
 id 1mIE9o-0000HA-Ir
 for grub-devel@gnu.org; Mon, 23 Aug 2021 13:54:48 -0400
Received: from mail-yb1-xb36.google.com ([2607:f8b0:4864:20::b36]:35492)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <maskray@google.com>)
 id 1mIE9j-0004pn-4k
 for grub-devel@gnu.org; Mon, 23 Aug 2021 13:54:48 -0400
Received: by mail-yb1-xb36.google.com with SMTP id z5so35743144ybj.2
 for <grub-devel@gnu.org>; Mon, 23 Aug 2021 10:54:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=sRfk3OTQSEQ2l/yOJDiKU5COcLivKxycb+g4vU3CCLM=;
 b=NT+iFoABzCap6bFgynoCPJTRJWbiJuxqDha+IB0ER7B807Plj8mO9NOSBGiIIsFZWl
 SNBnORzYQ5nig4FR4e2zHMzetw2+L4VHYL+u3Hr/Rkg8eL+sd6smfG2ok8VAsLhGYbz2
 r69x2jhqAu00Y37/VIur2tP+dpUdaFfPbfYo8oL3S5Sahh/4qVAAgyp2nHP7g4pUvq5E
 zdw+mnhGXF4Yph9qx9h/MTdOJOxSvvi6PlM6bhuPBmA7Xfd67AM9Kxuj4VwXTquF4s0u
 WbKqVqO4BB2K+CK2MtxP35JRegx40VMDnQblWb1Sxf0OdtLL3MyG5x+nYOgfb5PdpsuG
 myzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=sRfk3OTQSEQ2l/yOJDiKU5COcLivKxycb+g4vU3CCLM=;
 b=Afb6iTPENei5GwcHQ+I7NXo47o0IflSXlBjZ25w1a56XU3ABxZXc0+u+TIw+EP1tdl
 zWfAnH61eC4yGcKJw9A+hqtnNJ9souTLgEAcxjgxaeW0NMLUTsn8I3JY783MM5MBe+sF
 hGsvLMuqnCYTeEyMz9IMvwGa0hphKiq4AJ/i08ykqW2q1pJ4xFOGyTHWmaMhGCxc+R59
 fmVEx1tfrGhMYiwBrRY15OLAsY4o+dg1EKVhnqHKTwcxtGBxa+7k3VRAsUcSEx27Vh7N
 oqS+EwYUjyLpXZ83PifpAp2Z2lnTVWzmebtqwf9TsJ+5UhJNZ1eVD+G4nVd3SMcfw+Db
 nsOA==
X-Gm-Message-State: AOAM532E/4zYS/a9f4ep1jcYiFIkPC/hYM6QOUENEyjnRnalNe5IBAjZ
 IxbkaCOIDUSLSv7Xp7KIpCM7ffeytBGERiZfchmC4ecqSZY=
X-Google-Smtp-Source: ABdhPJxNDr0UZpy04X8ibMAzpSez4I7zBS4VlUtupMKNC3JgZrIzQlnmPfsDEA2hiKFk022zZfv9s78qy3/rG+ksfYo=
X-Received: by 2002:a25:dbcc:: with SMTP id g195mr3414657ybf.382.1629741280434; 
 Mon, 23 Aug 2021 10:54:40 -0700 (PDT)
MIME-Version: 1.0
References: <20210816190625.2878309-1-maskray@google.com>
In-Reply-To: <20210816190625.2878309-1-maskray@google.com>
From: =?UTF-8?B?RsSBbmctcnXDrCBTw7JuZw==?= <maskray@google.com>
Date: Mon, 23 Aug 2021 10:54:28 -0700
Message-ID: <CAFP8O3LMwYn_oDV-CiHp1EgTLL+JCPLVWrsAeFu42YfQL9_Mvw@mail.gmail.com>
Subject: Re: [PATCH] configure: Check -falign-jumps=1 -falign-functions=1
 beside -falign-loops=1
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b36;
 envelope-from=maskray@google.com; helo=mail-yb1-xb36.google.com
X-Spam_score_int: -175
X-Spam_score: -17.6
X-Spam_bar: -----------------
X-Spam_report: (-17.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 23 Aug 2021 17:54:48 -0000

Ping.

This is needed to allow Clang 14.0.0 to build grub.

On Mon, Aug 16, 2021 at 12:06 PM Fangrui Song <maskray@google.com> wrote:
>
> Clang 14.0.0 has implemented -falign-loops=3D1 but -falign-jumps=3D1 is
> still unsupported. The check should test all flags which may be added
> into CFLAGS.
>
> Signed-off-by: Fangrui Song <maskray@google.com>
> ---
>  configure.ac | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/configure.ac b/configure.ac
> index bee28dbeb..b2fd0c3e4 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -799,14 +799,14 @@ fi
>  # Force no alignment to save space on i386.
>  if test "x$target_cpu" =3D xi386; then
>    AC_CACHE_CHECK([whether -falign-loops works], [grub_cv_cc_falign_loop]=
, [
> -    CFLAGS=3D"$TARGET_CFLAGS -falign-loops=3D1 -Werror"
> +    CFLAGS=3D"$TARGET_CFLAGS -falign-jumps=3D1 -falign-loops=3D1 -falign=
-functions=3D1 -Werror"
>      AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
>          [grub_cv_cc_falign_loop=3Dyes],
>         [grub_cv_cc_falign_loop=3Dno])
>    ])
>
>    AC_CACHE_CHECK([whether -malign-loops works], [grub_cv_cc_malign_loop]=
, [
> -    CFLAGS=3D"$TARGET_CFLAGS -malign-loops=3D1 -Werror"
> +    CFLAGS=3D"$TARGET_CFLAGS -malign-jumps=3D1 -malign-loops=3D1 -malign=
-functions=3D1 -Werror"
>      AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
>          [grub_cv_cc_malign_loop=3Dyes],
>         [grub_cv_cc_malign_loop=3Dno])
> --
> 2.33.0.rc1.237.g0d66db33f3-goog
>


--=20
=E5=AE=8B=E6=96=B9=E7=9D=BF

