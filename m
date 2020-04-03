Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKRvC-0008Po-9l
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2020 15:24:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39958)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jKRv9-0008Pd-Ra
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:24:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jKRv6-0000fD-QC
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:24:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:50210)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jKRv6-0000aY-F4
 for grub-devel@gnu.org; Fri, 03 Apr 2020 15:24:00 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46212 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1948521AbgDCTX5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 3 Apr 2020 21:23:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 3 Apr 2020 21:23:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Peter Jones <pjones@redhat.com>
Subject: Re: [PATCH 09/10] kern: Make it possible to subtract conditions from
 debug=
Message-ID: <20200403192355.sinh6fieg7gspkfs@tomti.i.net-space.pl>
References: <20200313191659.829012-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200313191659.829012-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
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
X-List-Received-Date: Fri, 03 Apr 2020 19:24:05 -0000

On Fri, Mar 13, 2020 at 08:16:59PM +0100, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> This makes it so you can do set debug to "all,-scripting,-lexer" and get the
> obvious outcome.  Any negation present will take preference over that
> conditional, so "all,-scripting,scripting" is the same thing as
> "all,-scripting".
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>
> ---
>
>  grub-core/kern/misc.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index ce92ddd076d..e5fd8c1915f 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -162,12 +162,24 @@ int
>  grub_debug_enabled (const char * condition)
>  {
>    const char *debug;
> +  char *negcond;
> +  int negated = 0;
>
>    debug = grub_env_get ("debug");
>    if (!debug)
>      return 0;
>
> -  if (grub_strword (debug, "all") || grub_strword (debug, condition))
> +  negcond = grub_zalloc (grub_strlen (condition) + 2);

I would use grub_malloc() here and zero last char... And in general
I would try to avoid grub_malloc()/grub_free(). Static buffer? This
is part of debug function and calling into memory allocator can have
bad impact on debugging capabilities. So, it has to be simple as much
as possible.

> +  if (negcond)
> +    {
> +      grub_strcpy (negcond, "-");

         *negcond = '-';

The function can be called thousand times. So, this change can matter here.

> +      grub_strcpy (negcond+1, condition);

                      negcond + 1

Or we can avoid copying at all by using grub_strword((debug, condition)
and checking backwards for "-". Or maybe /,[ \t]*-/ (perlre)...

> +      negated = grub_strword (debug, negcond);
> +      grub_free (negcond);
> +    }
> +
> +  if (!negated &&
> +      (grub_strword (debug, "all") || grub_strword (debug, condition)))
>      return 1;
>
>    return 0;

Daniel

