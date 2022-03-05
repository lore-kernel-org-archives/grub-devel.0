Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nQHrd-0007PM-Bd
	for mharc-grub-devel@gnu.org; Fri, 04 Mar 2022 19:01:37 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51972)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nQHrc-0007OC-5d
 for grub-devel@gnu.org; Fri, 04 Mar 2022 19:01:36 -0500
Received: from [2607:f8b0:4864:20::732] (port=33475
 helo=mail-qk1-x732.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nQHrX-0003tY-TT
 for grub-devel@gnu.org; Fri, 04 Mar 2022 19:01:35 -0500
Received: by mail-qk1-x732.google.com with SMTP id bm39so7761671qkb.0
 for <grub-devel@gnu.org>; Fri, 04 Mar 2022 16:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=xtiQT3LKMtnZSnbTqyao9OeYHvFuOTzTOYPjwa2hH7U=;
 b=Al65Q+UYVY6anIYcgIY8dkIV7D3PuKfyffZiO1KPSZLTACmMWRmDGqaHF0cUnZ6mhg
 Rfms7SCGbGcuiIZez2wRY5tsMQh9DqnhvvjtumqibPG2SJKvNcVtNHkfUkf+7Yfi3y6X
 Kv0DAseuZ2+kQXSNcc49O4taQl5QIAiItjF0APzDX/LPSkJSYGJIHVnrec8nzWyjzIVG
 8Ycheg16O47yFPzyE3VPbB3d174aF/9V2kClbm/Mmie3Mj1cz49L05NO9wA/jpCRLBsV
 B5p/6QjK3l0yXv+k1jvO4TivkjgLfKzcN2hw137qvu56V3q0A4JZBIZ8CJ5+niwiQK/8
 p3jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=xtiQT3LKMtnZSnbTqyao9OeYHvFuOTzTOYPjwa2hH7U=;
 b=ytT1e5Y4ICgnPTOmKzlUohxHimnDBqQfIslorfMNqtZUo9KkWLhpS6uLbjKKcSAQIB
 Sl/6xGetkFTH9HVCmf8d1k0CcuAnzdXmcvPF3idlseDzBUgw2Bvi2FnYglJnf37FY9Bl
 2T/JER/dDBQ6Gga9h5QS/85hkVvBiYNbFAcAosZBeMCrRG/GsHXJzSoH2T2IkvRwAg9x
 Nc9o1upFei34dMgGZDEHLe/GhOBkFTKhnzvJSBDLYxoBWYBuqG5AeWaGzvDOpmbL0x4W
 kAsD7DQfxqtbH3KsyM0OBUg08SVN6dcaRzUD1LX3UsqeQ8Xp/2R9Akez2qaAp9D0KWw5
 EXtw==
X-Gm-Message-State: AOAM530c4POQzqq2d4hMJPgJ6igXEDfWrTKDz2Pk/FkMAd6xtjYtPzBS
 0VMAjXSwPpHMf5+zy3GSrWZavQAotS5YXQ==
X-Google-Smtp-Source: ABdhPJx4Fj2oNmUOlpmK5PYMFJ0JdeWVIo06kxCNhvarWgYu1va7TpppaI1VwS3DdV8a2zeJA2K9UA==
X-Received: by 2002:a05:620a:3725:b0:67a:f346:97b2 with SMTP id
 de37-20020a05620a372500b0067af34697b2mr93916qkb.767.1646438490641; 
 Fri, 04 Mar 2022 16:01:30 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id
 v26-20020a05622a189a00b002ddd1f76c2fsm4202655qtc.17.2022.03.04.16.01.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Mar 2022 16:01:30 -0800 (PST)
Date: Fri, 4 Mar 2022 18:01:10 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl
Subject: Re: [PATCH v8 0/6] Update gnulib version and drop most gnulib patches
Message-ID: <20220304180110.3b29b70d@crass-HP-ZBook-15-G2>
In-Reply-To: <20220302190829.195337-1-rharwood@redhat.com>
References: <20220302190829.195337-1-rharwood@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::732
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::732;
 envelope-from=development@efficientek.com; helo=mail-qk1-x732.google.com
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
X-List-Received-Date: Sat, 05 Mar 2022 00:01:36 -0000

On Wed,  2 Mar 2022 14:08:23 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> Changes this version:
>=20
> - Reorder last two commits so that warning fixes come after the change th=
at
>   introduces them.
> - Fix comment formatting to comply with grub2 style.

Either I missed it before or something changed. But I'm getting this
build error now for x86_64-efi, and I'm not getting it without this patch
series.

In file included from /root/grub-tests.update-gnulib/grub/include/grub/disk=
.h:31
,
                 from /root/grub-tests.update-gnulib/grub/include/grub/file=
.h:26
,
                 from /root/grub-tests.update-gnulib/grub/include/grub/load=
er.h:
23,
                 from /root/grub-tests.update-gnulib/grub/grub-core/loader/=
i386/
bsd.c:19:
/root/grub-tests.update-gnulib/grub/grub-core/loader/i386/bsd.c: In functio=
n =E2=80=98gr
ub_freebsd_add_meta_module=E2=80=99:
/root/grub-tests.update-gnulib/grub/include/grub/misc.h:71:10: error: =E2=
=80=98ptr=E2=80=99 may be used uninitialized in this function [-Werror=3Dma=
ybe-uninitialized]
   71 |   return grub_memmove (dest, src, n);
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
/root/grub-tests.update-gnulib/grub/grub-core/loader/i386/bsd.c:266:9: note=
: =E2=80=98ptr=E2=80=99 was declared here
  266 |   void *ptr;
      |         ^~~

Reviewing the code it doesn't look like ptr can actually be used
uninitialized, so it seems like GCC 10.1.0 isn't smart enough to figure
that out. Initializing to NULL fixes the build issue.

Glenn

>=20
> No functional code changes.
>=20
> Be well,
> --Robbie
>=20
> Robbie Harwood (6):
>   Use visual indentation in config.h.in
>   Where present, ensure config-util.h precedes config.h
>   Drop gnulib fix-base64.patch
>   Drop gnulib no-abort.patch
>   Update gnulib version and drop most gnulib patches
>   Handle warnings introduced by updated gnulib
>=20
>  INSTALL                                       |   4 +-
>  bootstrap                                     | 319 ++++++++++--------
>  bootstrap.conf                                |  23 +-
>  conf/Makefile.extra-dist                      |   8 -
>  config.h.in                                   | 142 ++++++--
>  configure.ac                                  |   2 +-
>  grub-core/Makefile.core.def                   |   3 +
>  grub-core/disk/host.c                         |   2 +-
>  grub-core/disk/luks2.c                        |   4 +-
>  grub-core/gensymlist.sh                       |   1 +
>  grub-core/kern/emu/argp_common.c              |   2 +-
>  grub-core/kern/emu/main.c                     |   2 +-
>  grub-core/lib/gnulib-patches/fix-base64.patch |  21 --
>  .../lib/gnulib-patches/fix-null-deref.patch   |  13 -
>  .../gnulib-patches/fix-null-state-deref.patch |  12 -
>  .../fix-regcomp-uninit-token.patch            |  15 -
>  .../fix-regexec-null-deref.patch              |  12 -
>  .../gnulib-patches/fix-uninit-structure.patch |  11 -
>  .../lib/gnulib-patches/fix-unused-value.patch |  14 -
>  grub-core/lib/gnulib-patches/no-abort.patch   |  26 --
>  grub-core/lib/posix_wrap/limits.h             |   6 +-
>  grub-core/lib/posix_wrap/sys/types.h          |   7 +-
>  grub-core/lib/xzembed/xz.h                    |   5 +-
>  grub-core/osdep/aros/config.c                 |   2 +-
>  grub-core/osdep/basic/emunet.c                |   2 +-
>  grub-core/osdep/basic/init.c                  |   2 +-
>  grub-core/osdep/haiku/getroot.c               |   2 +-
>  grub-core/osdep/linux/emunet.c                |   2 +-
>  grub-core/osdep/unix/config.c                 |   2 +-
>  grub-core/osdep/unix/cputime.c                |   2 +-
>  grub-core/osdep/unix/dl.c                     |   2 +-
>  grub-core/osdep/unix/emuconsole.c             |   2 +-
>  grub-core/osdep/unix/getroot.c                |   2 +-
>  grub-core/osdep/windows/config.c              |   2 +-
>  grub-core/osdep/windows/cputime.c             |   2 +-
>  grub-core/osdep/windows/dl.c                  |   2 +-
>  grub-core/osdep/windows/emuconsole.c          |   2 +-
>  grub-core/osdep/windows/init.c                |   2 +-
>  include/grub/compiler.h                       |   4 +-
>  include/grub/list.h                           |   2 +-
>  40 files changed, 347 insertions(+), 343 deletions(-)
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

