Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nGdMD-0006x9-Ep
	for mharc-grub-devel@gnu.org; Sun, 06 Feb 2022 03:57:17 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39944)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGdMA-0006wU-B1
 for grub-devel@gnu.org; Sun, 06 Feb 2022 03:57:14 -0500
Received: from [2607:f8b0:4864:20::731] (port=44720
 helo=mail-qk1-x731.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nGdM5-0006sw-R4
 for grub-devel@gnu.org; Sun, 06 Feb 2022 03:57:13 -0500
Received: by mail-qk1-x731.google.com with SMTP id c189so8546200qkg.11
 for <grub-devel@gnu.org>; Sun, 06 Feb 2022 00:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=yId7cbZG6u4ZYnYH2/AFRzyUkQXWdtbBAtvm/SxWQPo=;
 b=HFCrhsrEV5x/Ttnfh8QMSeR8TO2wghQ8GNtosbWd8cl9LQm+1Eqa23Lx1pcMv7+I6B
 UgHWeuF4jlaA78hxbD9UAosZXlXNPXWNAsA3k2XFdFKWAD61p12kEo6BtKojfQro3I91
 yd33gTgGfb+YwqfHoPMRArGAv3YlwAFfz8AIF5h2CLqgsNi7PbQb/Lk0hwsdwC8YScXF
 Pe03Y5wwDAJtJ+x0bYoY9G0dfW0Wh6RGJzIg0rAujvyojfsn6LfqB1+YzF+/jRqdGr/m
 Q1dLbicaL//1fz3A+8Q+yKjmVD1d+OtvIz6nwc+70W+cAlawHS0SPYC7CQBWLin9OQkL
 5tRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=yId7cbZG6u4ZYnYH2/AFRzyUkQXWdtbBAtvm/SxWQPo=;
 b=1LqeQrf2mRnrAw61uf1J6wpJf6S6jOStKng9ObhmclTH0o40lWCxJ28yZ4DKNqq4wg
 BLH+rg8ZxqisbeoO7S3VY/QQgiULaZV40HEQkiZeCeBCgS+IucK7U4SU8fD70Ya3A13z
 RDRFewkKaLsc1eUgpm1GvzGqCm3RlMGETCDEiG6PCW1b1aBoqbXC7ND6noeFIixxT9oe
 O2isaBiK+RahkWScFE3qqyYPmY/fN/Gts4LOwVOmQMozq7TrP4Z5tQ+NwdQYbIODyUnN
 /K2RNZE8IVS8dwnlHuIJHjwB1UofboAB4yHXqdbGagHPh4b1TvpXOC2VEy+0eoM+irdF
 cCSw==
X-Gm-Message-State: AOAM533YyBjuXrAhhQhLFDXqRUPRzesae17vAYKk8HIPyShWe7k273hn
 9xc+EEVyorlczS6KKMLCo/Bk0Q==
X-Google-Smtp-Source: ABdhPJzAL38biWt5qPr9Bxrvi5RVoQA4j+4Kjg4PpMjpE++7ygJ3B/bWoWmdxXbu7A0wmsuX3H/c3w==
X-Received: by 2002:a05:620a:1aa7:: with SMTP id
 bl39mr3636380qkb.216.1644137828729; 
 Sun, 06 Feb 2022 00:57:08 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id 134sm3545647qkl.50.2022.02.06.00.57.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Feb 2022 00:57:08 -0800 (PST)
Date: Sun, 6 Feb 2022 02:56:58 -0600
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl, darren.kenny@oracle.com
Subject: Re: [PATCH v4 0/4] Update gnulib and drop some patches
Message-ID: <20220206025658.5fd3b06f@crass-HP-ZBook-15-G2>
In-Reply-To: <20220202193333.430922-1-rharwood@redhat.com>
References: <20220202193333.430922-1-rharwood@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::731
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=development@efficientek.com; helo=mail-qk1-x731.google.com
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
X-List-Received-Date: Sun, 06 Feb 2022 08:57:14 -0000

On Wed,  2 Feb 2022 14:33:29 -0500
Robbie Harwood <rharwood@redhat.com> wrote:

> Changes in this version:
>=20
> - Address fix several warnings Glenn pointed out.  Note that gnulib isn't
>   clean with our default cflags - they prefer different ones.  (I had
>   previously missed these because of how much stuff I turn off to build w=
ith
>   our old gnulib copy.)

Can you explain a bit the cflags issue? I'm not following.

This update is failing to build at a couple of places. I'm not sure if
this is new with the subsequent gnulib update or if this was there in
the previous series, but didn't get triggered. Here's the error
messages I'm seeing. Could these be because I should be using some
cflags that I'm not?

In file included from /home/g10/grub-tests-uml-update-gnulib/grub/grub-core=
/lib/
gnulib/base64.c:48:
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/ialloc.h: =
In fu
nction =E2=80=98ireallocarray=E2=80=99:
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/ialloc.h:9=
2:13: error: implicit declaration of function =E2=80=98reallocarray=E2=80=
=99; did you mean =E2=80=98ireallocarray=E2=80=99? [-Werror=3Dimplicit-func=
tion-declaration]
   92 |           ? reallocarray (p, n, s)
      |             ^~~~~~~~~~~~
      |             ireallocarray
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/ialloc.h:9=
2:13: error: nested extern declaration of =E2=80=98reallocarray=E2=80=99 [-=
Werror=3Dnested-externs]
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/ialloc.h:9=
3:11: error: pointer/integer type mismatch in conditional expression [-Werr=
or]
   93 |           : _gl_alloc_nomem ());
      |           ^

and another...

/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/base64.c: =
At to
p level:
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/ialloc.h:8=
1:10: error: =E2=80=98calloc=E2=80=99 is static but used in inline function=
 =E2=80=98icalloc=E2=80=99 which is not static [-Werror]
   81 |   return calloc (n, s);
      |          ^~~~~~
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/ialloc.h:6=
1:26: error: =E2=80=98realloc=E2=80=99 is static but used in inline functio=
n =E2=80=98irealloc=E2=80=99 which is not static [-Werror]
   61 |   return s <=3D SIZE_MAX ? realloc (p, s | !s) : _gl_alloc_nomem ();
      |                          ^~~~~~~
+ REAL_SHELL=3D/usr/bin/bash
/home/g10/grub-tests-uml-update-gnulib/grub/grub-core/lib/gnulib/ialloc.h:5=
1:26: error: =E2=80=98malloc=E2=80=99 is static but used in inline function=
 =E2=80=98imalloc=E2=80=99 which is not static [-Werror]
   51 |   return s <=3D SIZE_MAX ? malloc (s) : _gl_alloc_nomem ();
      |                          ^~~~~~

Glenn

>=20
> - Update gnulib target version again while we're here
>=20
> Be well,
> --Robbie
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
>  config.h.in                                   |  76 +++--
>  configure.ac                                  |   2 +-
>  grub-core/Makefile.core.def                   |   1 +
>  grub-core/disk/luks2.c                        |   4 +-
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
>  include/grub/compiler.h                       |   4 +-
>  include/grub/list.h                           |   2 +-
>  20 files changed, 256 insertions(+), 320 deletions(-)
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

