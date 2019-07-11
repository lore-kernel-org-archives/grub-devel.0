Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlbEP-0004yp-OA
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 11:43:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57281)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <phcoder@gmail.com>) id 1hlbEN-0004vj-AQ
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:43:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1hlbEJ-0003Gv-C7
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:43:35 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:46464)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hlbEJ-0003Fo-5c
 for grub-devel@gnu.org; Thu, 11 Jul 2019 11:43:31 -0400
Received: by mail-ed1-x542.google.com with SMTP id d4so6255900edr.13
 for <grub-devel@gnu.org>; Thu, 11 Jul 2019 08:43:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=pytbj9uft5xFltj2lV6PgyrGxNtYVNMddipAIsR1diI=;
 b=GVrBAsAkryElphHAmgClVbsESaJIM8vHm9OmY1QQLbq9gQKJo4cQHAJWG9jLoEbC9O
 UflRjyZzD4SOqn73tidyK4mowhS6QCkjy0370NGaEYSmFevitgWEVmTmT+s0JGcP89vB
 u0Eoh2DMn3IAzPt9Al13wsirYDODBy3AStj0PrwqegoQ3nG+QhCwb8KyBlyFnYxCJq8R
 449GpPilGnsGbBa3ZnPzyTMmG61LRJQ7edJg5+G0PTwAQCgA64owDUSUS26HgdiUvAEJ
 qdWkaNwsQhn04x8WupMZclsfkejSOy2NVUM+b6EHGzrSVcYi423eKsCWOLOE0f2c70G8
 5FZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=pytbj9uft5xFltj2lV6PgyrGxNtYVNMddipAIsR1diI=;
 b=Ip+5xzmQQrUfxHPTWrMHVNyZmaRzpfF+1+6mZM3mS9ClPPCEODs0L5cDzSgjmGdWnR
 UFvVi1gBSDwbjQpDzymjIzkPvb4fOF+0N1yLyTAEi7QXjYGoUZkOxIOP3d2bkCuCwz64
 6DIiAsAxolN7GZ6BjXM3Wo40+OPa4AY2gh3xjqE8drs/bhrnwDpad1Rr5Yyb+9Vi/kzy
 a7s1XyW+2HXoaZuchqYHeh/X90gNEHWiLua0ER5Me8+VuGxgpmffwvY1NJujo+IlsZ97
 LQetgo61YtUs2esu88khbCswBeogkhncxZ/GVxYlZ7gy/uKF9lHxcDkEJnpaykx01b7i
 05iA==
X-Gm-Message-State: APjAAAUHOMIGJWhR4BxvHq1vpea08VMbNqmUmOprShc63VvJbRMuEJiC
 FjpaA0ventHpjMIsC0/mz3BZP9U5pcQNM9pqgx8=
X-Google-Smtp-Source: APXvYqyU5o2hNGM5fcLa2h601mIsL8ROenXoEcsBydWsRA/J3MIS+N4uijPl6ZH6Pll96Fo+PupKapIAGXsd8sEIFtA=
X-Received: by 2002:a50:eac6:: with SMTP id u6mr4250758edp.83.1562859809402;
 Thu, 11 Jul 2019 08:43:29 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JNFYADo-gxoEbE0XuhPTnJ=T6N-WxZKGp2XLOTDc4b5kA@mail.gmail.com>
 <20190711103211.xrltiw5oaeajprqq@tomti.i.net-space.pl>
In-Reply-To: <20190711103211.xrltiw5oaeajprqq@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 11 Jul 2019 17:43:17 +0200
Message-ID: <CAEaD8JMZ7uu6G=q-_71Z0X5x8EM8HL3Su=5QYJHeNxWtbQ_p-w@mail.gmail.com>
Subject: Re: [PATCH] configure: Add -fno-ident when available
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::542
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
X-List-Received-Date: Thu, 11 Jul 2019 15:43:36 -0000

From 03707a618d13a67f947833a7752c97ce3dda55a6 Mon Sep 17 00:00:00 2001
From: Vladimir Serbinenko <phcoder@gmail.com>
Date: Tue, 9 Jul 2019 17:46:25 +0200
Subject: [PATCH] configure: Add -fno-ident when available

With mingw for i386-pc without this option mingw generates a
rdata$zzz symbol that is page-aligned and hence lzma_decompress no
longer fits in its allocated space.
With mingw this also saves a bit of space in modules
With other compilers we already strip the relevant sections,
so no effect

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
---
 configure.ac | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/configure.ac b/configure.ac
index 7656f2434..ce7760930 100644
--- a/configure.ac
+++ b/configure.ac
@@ -999,7 +999,18 @@ if test "x$grub_cv_cc_fno_unwind_tables" = xyes; then
   TARGET_CFLAGS="$TARGET_CFLAGS -fno-unwind-tables"
 fi

+# Do not generate .ident sections
+AC_CACHE_CHECK([whether -fno-ident works], [grub_cv_cc_fno_ident], [
+  CFLAGS="$TARGET_CFLAGS -fno-ident"
+  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
+      [grub_cv_cc_fno_ident=yes],
+      [grub_cv_cc_fno_ident=no])
+])

+if test "x$grub_cv_cc_fno_ident" = xyes; then
+  TARGET_CFLAGS="$TARGET_CFLAGS -fno-ident"
+fi
+
 CFLAGS="$TARGET_CFLAGS"


-- 
2.11.0

On Thu, Jul 11, 2019 at 12:32 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Tue, Jul 09, 2019 at 05:52:58PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> > On mingw i386-pc without this option mingw generates a
> > rdata$zzz symbol that is page-aligned and hence lzma_decompress no
> > longer fits in its allocated space.
>
> Out of curiosity, why is the size of lzma_decompress limited to an
> value? I thought that the total size of core.img is limited not
> lzma_decompress module.
>
> > With mingw this also saves a bit of space in modules
> > On other platforms we should already strip this, so no effect
>
> May I ask you to polish a comment a bit. And please add your SOB.
>
> > ---
> >  configure.ac | 23 +++++++++++++++++++++++
> >  1 file changed, 23 insertions(+)
> >
> > diff --git a/configure.ac b/configure.ac
> > index 7656f2434..a86951b90 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -999,6 +999,29 @@ if test "x$grub_cv_cc_fno_unwind_tables" = xyes; then
> >    TARGET_CFLAGS="$TARGET_CFLAGS -fno-unwind-tables"
> >  fi
> >
> > +# Do not generate .ident sections
> > +AC_CACHE_CHECK([whether -fno-ident works], [grub_cv_cc_fno_ident], [
> > +  CFLAGS="$TARGET_CFLAGS -fno-ident"
> > +  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> > +      [grub_cv_cc_fno_ident=yes],
> > +      [grub_cv_cc_fno_ident=no])
> > +])
> > +
> > +if test "x$grub_cv_cc_fno_ident" = xyes; then
> > +  TARGET_CFLAGS="$TARGET_CFLAGS -fno-ident"
> > +fi
>
> OK...
>
> > +
> > +AC_CACHE_CHECK([whether -fno-unwind-tables works],
> > [grub_cv_cc_fno_unwind_tables], [
> > +  CFLAGS="$TARGET_CFLAGS -fno-unwind-tables"
> > +  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> > +      [grub_cv_cc_fno_unwind_tables=yes],
> > +      [grub_cv_cc_fno_unwind_tables=no])
> > +])
> > +
> > +if test "x$grub_cv_cc_fno_unwind_tables" = xyes; then
> > +  TARGET_CFLAGS="$TARGET_CFLAGS -fno-unwind-tables"
> > +fi
> > +
>
> ...but I am afraid that you copied this part from above by mistake.
> Could you drop that?
>
> Daniel



-- 
Regards
Vladimir 'phcoder' Serbinenko

