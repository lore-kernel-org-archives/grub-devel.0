Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pk56b-0002ag-AJ
	for mharc-grub-devel@gnu.org; Wed, 05 Apr 2023 11:31:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pk56J-0002Xp-3u
 for grub-devel@gnu.org; Wed, 05 Apr 2023 11:31:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pk56E-0002KB-4z
 for grub-devel@gnu.org; Wed, 05 Apr 2023 11:31:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52998 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2184069AbjDEPX4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 5 Apr 2023 17:23:56 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 5 Apr 2023 17:23:53 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Oliver Steffen <osteffen@redhat.com>
Cc: grub-devel@gnu.org, Gerd Hoffmann <kraxel@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v5 3/8] kern/misc: Add a format specifier GUIDs.
Message-ID: <20230405152353.e5f5c5mxf67esztu@tomti.i.net-space.pl>
References: <20230330111813.480628-1-osteffen@redhat.com>
 <20230330111813.480628-4-osteffen@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230330111813.480628-4-osteffen@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 05 Apr 2023 15:31:07 -0000

On Thu, Mar 30, 2023 at 01:18:08PM +0200, Oliver Steffen wrote:
> Extend the printf format specifier for pointers (%p) to accept a suffix
> specifier G to print GUIDs: %pG can be used to print grub_guid structs.
> This does not interfere with the -Wformat checking of gcc.  Note that
> the data type is not checked though (%p accepts void*).
>
> Signed-off-by: Oliver Steffen <osteffen@redhat.com>
> ---
>  grub-core/kern/misc.c | 86 ++++++++++++++++++++++++++++++++-----------
>  1 file changed, 65 insertions(+), 21 deletions(-)
>
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index dfae4f9d7..1a8aff543 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -24,6 +24,7 @@
>  #include <grub/term.h>
>  #include <grub/env.h>
>  #include <grub/i18n.h>
> +#include <grub/types.h>
>
>  union printf_arg
>  {
> @@ -34,7 +35,8 @@ union printf_arg
>      {
>        INT, LONG, LONGLONG,
>        UNSIGNED_INT = 3, UNSIGNED_LONG, UNSIGNED_LONGLONG,
> -      STRING
> +      STRING,
> +      GUID
>      } type;
>    long long ll;
>  };
> @@ -772,6 +774,9 @@ parse_printf_arg_fmt (const char *fmt0, struct printf_args *args,
>        switch (c)
>  	{
>  	case 'p':
> +	  if (*(fmt) == 'G')
> +	    ++fmt;
> +	  /* Fall through. */
>  	case 'x':
>  	case 'X':
>  	case 'u':
> @@ -885,6 +890,10 @@ parse_printf_arg_fmt (const char *fmt0, struct printf_args *args,
>  	    args->ptr[curn].type = UNSIGNED_LONGLONG;
>  	  else
>  	    args->ptr[curn].type = UNSIGNED_INT;
> +	  if (*(fmt) == 'G') {
> +	    args->ptr[curn].type = GUID;
> +	    ++fmt;
> +	  }
>  	  break;
>  	case 's':
>  	  args->ptr[curn].type = STRING;
> @@ -931,6 +940,12 @@ parse_printf_args (const char *fmt0, struct printf_args *args, va_list args_in)
>  	else
>  	  args->ptr[n].ll = va_arg (args_in, unsigned int);
>  	break;
> +      case GUID:
> +	if (sizeof (void *) == sizeof (long long))
> +	  args->ptr[n].ll = va_arg (args_in, long long);
> +	else
> +	  args->ptr[n].ll = va_arg (args_in, unsigned int);
> +	break;

You duplicate code for the STRING. Why not
  case STRING:
  case GUID: ?

Daniel

