Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hlWNM-0007LS-Cj
	for mharc-grub-devel@gnu.org; Thu, 11 Jul 2019 06:32:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36224)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <dkiper@net-space.pl>) id 1hlWNJ-0007Kc-Dj
 for grub-devel@gnu.org; Thu, 11 Jul 2019 06:32:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1hlWNF-0007eH-Nq
 for grub-devel@gnu.org; Thu, 11 Jul 2019 06:32:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34796)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hlWNF-0007V0-Ck
 for grub-devel@gnu.org; Thu, 11 Jul 2019 06:32:25 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54094 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1914720AbfGKKcO (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 11 Jul 2019 12:32:14 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 11 Jul 2019 12:32:11 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] configure: Add -fno-ident when available
Message-ID: <20190711103211.xrltiw5oaeajprqq@tomti.i.net-space.pl>
References: <CAEaD8JNFYADo-gxoEbE0XuhPTnJ=T6N-WxZKGp2XLOTDc4b5kA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JNFYADo-gxoEbE0XuhPTnJ=T6N-WxZKGp2XLOTDc4b5kA@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Thu, 11 Jul 2019 10:32:30 -0000

On Tue, Jul 09, 2019 at 05:52:58PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On mingw i386-pc without this option mingw generates a
> rdata$zzz symbol that is page-aligned and hence lzma_decompress no
> longer fits in its allocated space.

Out of curiosity, why is the size of lzma_decompress limited to an
value? I thought that the total size of core.img is limited not
lzma_decompress module.

> With mingw this also saves a bit of space in modules
> On other platforms we should already strip this, so no effect

May I ask you to polish a comment a bit. And please add your SOB.

> ---
>  configure.ac | 23 +++++++++++++++++++++++
>  1 file changed, 23 insertions(+)
>
> diff --git a/configure.ac b/configure.ac
> index 7656f2434..a86951b90 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -999,6 +999,29 @@ if test "x$grub_cv_cc_fno_unwind_tables" = xyes; then
>    TARGET_CFLAGS="$TARGET_CFLAGS -fno-unwind-tables"
>  fi
>
> +# Do not generate .ident sections
> +AC_CACHE_CHECK([whether -fno-ident works], [grub_cv_cc_fno_ident], [
> +  CFLAGS="$TARGET_CFLAGS -fno-ident"
> +  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> +      [grub_cv_cc_fno_ident=yes],
> +      [grub_cv_cc_fno_ident=no])
> +])
> +
> +if test "x$grub_cv_cc_fno_ident" = xyes; then
> +  TARGET_CFLAGS="$TARGET_CFLAGS -fno-ident"
> +fi

OK...

> +
> +AC_CACHE_CHECK([whether -fno-unwind-tables works],
> [grub_cv_cc_fno_unwind_tables], [
> +  CFLAGS="$TARGET_CFLAGS -fno-unwind-tables"
> +  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> +      [grub_cv_cc_fno_unwind_tables=yes],
> +      [grub_cv_cc_fno_unwind_tables=no])
> +])
> +
> +if test "x$grub_cv_cc_fno_unwind_tables" = xyes; then
> +  TARGET_CFLAGS="$TARGET_CFLAGS -fno-unwind-tables"
> +fi
> +

...but I am afraid that you copied this part from above by mistake.
Could you drop that?

Daniel

