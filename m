Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8OeW-00023T-EZ
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 08:24:32 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47658)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8OeU-00022G-Cj
	for grub-devel@gnu.org; Mon, 25 Mar 2019 08:24:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8OeT-0004EQ-C6
	for grub-devel@gnu.org; Mon, 25 Mar 2019 08:24:30 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56107)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8OeS-0004Cl-Um
	for grub-devel@gnu.org; Mon, 25 Mar 2019 08:24:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59256 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1900705AbfCYMY0 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 25 Mar 2019 13:24:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 25 Mar 2019 13:24:23 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] Propagate GNU_PRINTF from gnulib vfprintf
Message-ID: <20190325122423.72ltpzxvjf44fu32@tomti.i.net-space.pl>
References: <CAEaD8JM1TPctyjhdtFXC1ojOq4w30KmehdBJUetrFZSrh1HOsA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JM1TPctyjhdtFXC1ojOq4w30KmehdBJUetrFZSrh1HOsA@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Mar 2019 12:24:31 -0000

On Fri, Mar 22, 2019 at 04:15:35PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> From ce156e3274e53089b7a9ba432262b8aab75d8ad0 Mon Sep 17 00:00:00 2001
> From: Vladimir Serbinenko <phcoder@gmail.com>
> Date: Fri, 22 Mar 2019 16:13:11 +0100
> Subject: [PATCH] Propagate GNU_PRINTF from gnulib vfprintf
>
> gnulib now replaces vfprintf and hence it becomes GNU_PRINTF

Missing SOB.

> ---
>  include/grub/emu/misc.h | 14 +++++---------
>  include/grub/err.h      |  3 ++-
>  2 files changed, 7 insertions(+), 10 deletions(-)
>
> diff --git a/include/grub/emu/misc.h b/include/grub/emu/misc.h
> index 59b8b35fc..ce464cfd0 100644
> --- a/include/grub/emu/misc.h
> +++ b/include/grub/emu/misc.h
> @@ -24,6 +24,7 @@
>
>  #include <stdio.h>
>
> +#include <grub/compiler.h>
>  #include <grub/symbol.h>
>  #include <grub/types.h>
>  #include <grub/misc.h>
> @@ -43,22 +44,17 @@ char *grub_make_system_path_relative_to_its_root (const char *path)
>  int
>  grub_util_device_is_mapped (const char *dev);
>
> -#ifdef __MINGW32__
> -#define GRUB_HOST_PRIuLONG_LONG "I64u"
> -#define GRUB_HOST_PRIxLONG_LONG "I64x"
> -#else
>  #define GRUB_HOST_PRIuLONG_LONG "llu"
>  #define GRUB_HOST_PRIxLONG_LONG "llx"
> -#endif

It seems to me that this does not belong to the patch.

>  void * EXPORT_FUNC(xmalloc) (grub_size_t size) WARN_UNUSED_RESULT;
>  void * EXPORT_FUNC(xrealloc) (void *ptr, grub_size_t size) WARN_UNUSED_RESULT;
>  char * EXPORT_FUNC(xstrdup) (const char *str) WARN_UNUSED_RESULT;
> -char * EXPORT_FUNC(xasprintf) (const char *fmt, ...) __attribute__ ((format (__printf__, 1, 2))) WARN_UNUSED_RESULT;
> +char * EXPORT_FUNC(xasprintf) (const char *fmt, ...) __attribute__ ((format (GNU_PRINTF, 1, 2))) WARN_UNUSED_RESULT;

Commit message seems confusing. You are refering to vfprintf() but here
and below you are replacing __printf__. Could fix that?

Daniel

