Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nR8XL-0003JO-B5
	for mharc-grub-devel@gnu.org; Mon, 07 Mar 2022 03:16:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44812)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nR8XI-0003Gi-Ip
 for grub-devel@gnu.org; Mon, 07 Mar 2022 03:16:08 -0500
Received: from [2607:f8b0:4864:20::734] (port=40728
 helo=mail-qk1-x734.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nR8XB-0003QQ-Ly
 for grub-devel@gnu.org; Mon, 07 Mar 2022 03:16:06 -0500
Received: by mail-qk1-x734.google.com with SMTP id c7so11261287qka.7
 for <grub-devel@gnu.org>; Mon, 07 Mar 2022 00:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=h05sLA3k1G3gtxHlji3Z2W8WmXVLDaFE3F+X/Fsjpkc=;
 b=RzEcIQRvayxKO7jSqyGpAMFV8S2TV0LcQBQId+9Ls0fhdzuBnfWXF4p97Jfx6ZF5l9
 vSXDGvbJK2sL7hzqGJTaU3X7nshFu3i5qyth3+MDH9fKmCcZMjP8tbjzLipjhfvVmQ79
 MDwgmpAge3hKi/tM+S7fqoLXkti1Bld2kgGQAdJruKker17F4SATO3HzEufEW/UQkh1A
 vBvBxnEbi2R5lmPty73qXtoIz7ER/ZCa8Xc7NGLnh6fiNpLdK/mRnlR/3wIFZvas76q2
 uCcwWCnD4ZJv90alq6MDIjCRECqgpuT0lxR6VpzNHJs2b8bVPYKQ34DEvF4q4khTF35x
 e9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=h05sLA3k1G3gtxHlji3Z2W8WmXVLDaFE3F+X/Fsjpkc=;
 b=ABTZmVYRVS+gkUCVHpdI/C2CbsTXICi/FwfxF2rq2aogsRw94WhmTVwj0XhaWI9o7L
 4v3Tkzy3PbYU1gxT+ZwaOaThjIyGHtrHRIRyTxIuLwvePEfhZDM6kNoFNsmsYVjyny0G
 YEPtvCXF8+7YT2a4bGR9CLH9ZIzXtnSw9zoaCLZa2WW8zjouCiVmloA1J4B5IoueD1/C
 g1+4PAHUo+r8ZOAzovJKMWis1V93HM5etoXnRGe6kD/Z6L44OVRNpy17SVTPJq3vjC3Y
 Pmh91lzq/kp9B/+cgmcduEmZY/4Qglrwy39ojjn1j6+3e+bBeAwiLSMu44+deI7BpIp0
 6UAA==
X-Gm-Message-State: AOAM5308LiGfBIppD8fzoV7OZeZDJ3E9a8dO4SOqQ24RHBCFr5tRz4hp
 qsUwNA8YssabjMK7acGH6HE0vw==
X-Google-Smtp-Source: ABdhPJwCcBke18bozNyaL+SprsUDONGd+VjPKzQpnSX3x9qoAYwZPh8CasczhHO3j5ezUI9FT0y3Mw==
X-Received: by 2002:a05:620a:2995:b0:663:6540:a91f with SMTP id
 r21-20020a05620a299500b006636540a91fmr6024132qkp.11.1646640960140; 
 Mon, 07 Mar 2022 00:16:00 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 a19-20020ac85b93000000b002e0023473edsm8426150qta.95.2022.03.07.00.15.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Mar 2022 00:15:59 -0800 (PST)
Date: Mon, 7 Mar 2022 02:15:49 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl
Subject: Re: [PATCH v8 0/6] Update gnulib version and drop most gnulib patches
Message-ID: <20220307021549.5ee6fa68@crass-HP-ZBook-15-G2>
In-Reply-To: <20220304180110.3b29b70d@crass-HP-ZBook-15-G2>
References: <20220302190829.195337-1-rharwood@redhat.com>
 <20220304180110.3b29b70d@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::734
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-List-Received-Date: Mon, 07 Mar 2022 08:16:08 -0000

On Fri, 4 Mar 2022 18:01:10 -0600
Glenn Washburn <development@efficientek.com> wrote:

> On Wed,  2 Mar 2022 14:08:23 -0500
> Robbie Harwood <rharwood@redhat.com> wrote:
>=20
> > Changes this version:
> >=20
> > - Reorder last two commits so that warning fixes come after the change =
that
> >   introduces them.
> > - Fix comment formatting to comply with grub2 style.
>=20
> Either I missed it before or something changed. But I'm getting this
> build error now for x86_64-efi, and I'm not getting it without this patch
> series.
>=20
> In file included from /root/grub-tests.update-gnulib/grub/include/grub/di=
sk.h:31
> ,
>                  from /root/grub-tests.update-gnulib/grub/include/grub/fi=
le.h:26
> ,
>                  from /root/grub-tests.update-gnulib/grub/include/grub/lo=
ader.h:
> 23,
>                  from /root/grub-tests.update-gnulib/grub/grub-core/loade=
r/i386/
> bsd.c:19:
> /root/grub-tests.update-gnulib/grub/grub-core/loader/i386/bsd.c: In funct=
ion =E2=80=98gr
> ub_freebsd_add_meta_module=E2=80=99:
> /root/grub-tests.update-gnulib/grub/include/grub/misc.h:71:10: error: =E2=
=80=98ptr=E2=80=99 may be used uninitialized in this function [-Werror=3Dma=
ybe-uninitialized]
>    71 |   return grub_memmove (dest, src, n);
>       |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
> /root/grub-tests.update-gnulib/grub/grub-core/loader/i386/bsd.c:266:9: no=
te: =E2=80=98ptr=E2=80=99 was declared here
>   266 |   void *ptr;
>       |         ^~~
>=20
> Reviewing the code it doesn't look like ptr can actually be used
> uninitialized, so it seems like GCC 10.1.0 isn't smart enough to figure
> that out. Initializing to NULL fixes the build issue.

For completeness, I just realized that I wasn't using the compiler I
thought I was using. Turns out this issue is with x86_64 Debian 11's
GCC, which is 10.2.1. I don't think this is relevant to the issue, but
may help in reproducing if needed.

After some more testing, I've narrowed it down to passing -O2 to gcc,
without which the series builds fine.

Glenn

>=20
> >=20
> > No functional code changes.
> >=20
> > Be well,
> > --Robbie
> >=20
> > Robbie Harwood (6):
> >   Use visual indentation in config.h.in
> >   Where present, ensure config-util.h precedes config.h
> >   Drop gnulib fix-base64.patch
> >   Drop gnulib no-abort.patch
> >   Update gnulib version and drop most gnulib patches
> >   Handle warnings introduced by updated gnulib
> >=20
> >  INSTALL                                       |   4 +-
> >  bootstrap                                     | 319 ++++++++++--------
> >  bootstrap.conf                                |  23 +-
> >  conf/Makefile.extra-dist                      |   8 -
> >  config.h.in                                   | 142 ++++++--
> >  configure.ac                                  |   2 +-
> >  grub-core/Makefile.core.def                   |   3 +
> >  grub-core/disk/host.c                         |   2 +-
> >  grub-core/disk/luks2.c                        |   4 +-
> >  grub-core/gensymlist.sh                       |   1 +
> >  grub-core/kern/emu/argp_common.c              |   2 +-
> >  grub-core/kern/emu/main.c                     |   2 +-
> >  grub-core/lib/gnulib-patches/fix-base64.patch |  21 --
> >  .../lib/gnulib-patches/fix-null-deref.patch   |  13 -
> >  .../gnulib-patches/fix-null-state-deref.patch |  12 -
> >  .../fix-regcomp-uninit-token.patch            |  15 -
> >  .../fix-regexec-null-deref.patch              |  12 -
> >  .../gnulib-patches/fix-uninit-structure.patch |  11 -
> >  .../lib/gnulib-patches/fix-unused-value.patch |  14 -
> >  grub-core/lib/gnulib-patches/no-abort.patch   |  26 --
> >  grub-core/lib/posix_wrap/limits.h             |   6 +-
> >  grub-core/lib/posix_wrap/sys/types.h          |   7 +-
> >  grub-core/lib/xzembed/xz.h                    |   5 +-
> >  grub-core/osdep/aros/config.c                 |   2 +-
> >  grub-core/osdep/basic/emunet.c                |   2 +-
> >  grub-core/osdep/basic/init.c                  |   2 +-
> >  grub-core/osdep/haiku/getroot.c               |   2 +-
> >  grub-core/osdep/linux/emunet.c                |   2 +-
> >  grub-core/osdep/unix/config.c                 |   2 +-
> >  grub-core/osdep/unix/cputime.c                |   2 +-
> >  grub-core/osdep/unix/dl.c                     |   2 +-
> >  grub-core/osdep/unix/emuconsole.c             |   2 +-
> >  grub-core/osdep/unix/getroot.c                |   2 +-
> >  grub-core/osdep/windows/config.c              |   2 +-
> >  grub-core/osdep/windows/cputime.c             |   2 +-
> >  grub-core/osdep/windows/dl.c                  |   2 +-
> >  grub-core/osdep/windows/emuconsole.c          |   2 +-
> >  grub-core/osdep/windows/init.c                |   2 +-
> >  include/grub/compiler.h                       |   4 +-
> >  include/grub/list.h                           |   2 +-
> >  40 files changed, 347 insertions(+), 343 deletions(-)
> >  delete mode 100644 grub-core/lib/gnulib-patches/fix-base64.patch
> >  delete mode 100644 grub-core/lib/gnulib-patches/fix-null-deref.patch
> >  delete mode 100644 grub-core/lib/gnulib-patches/fix-null-state-deref.p=
atch
> >  delete mode 100644 grub-core/lib/gnulib-patches/fix-regcomp-uninit-tok=
en.patch
> >  delete mode 100644 grub-core/lib/gnulib-patches/fix-regexec-null-deref=
.patch
> >  delete mode 100644 grub-core/lib/gnulib-patches/fix-uninit-structure.p=
atch
> >  delete mode 100644 grub-core/lib/gnulib-patches/fix-unused-value.patch
> >  delete mode 100644 grub-core/lib/gnulib-patches/no-abort.patch
> >=20

