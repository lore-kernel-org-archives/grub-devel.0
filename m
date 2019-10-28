Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iP7dT-0004lI-H8
	for mharc-grub-devel@gnu.org; Mon, 28 Oct 2019 12:12:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37672)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iP7dQ-0004hv-IM
 for grub-devel@gnu.org; Mon, 28 Oct 2019 12:12:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iP7dP-0000ZT-5G
 for grub-devel@gnu.org; Mon, 28 Oct 2019 12:12:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39311)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iP7dO-0000Z4-OU
 for grub-devel@gnu.org; Mon, 28 Oct 2019 12:12:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41346 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1930156AbfJ1QMn (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 28 Oct 2019 17:12:43 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 28 Oct 2019 17:12:40 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Jonathan Lebon <jlebon@redhat.com>, Adam Jackson <ajax@redhat.com>
Subject: Re: [PATCH v2 2/2] Make editenv chase symlinks including those
 across devices
Message-ID: <20191028161240.kf6ljjdr5bs3rjdz@tomti.i.net-space.pl>
References: <20191028131110.17464-1-javierm@redhat.com>
 <20191028131110.17464-2-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191028131110.17464-2-javierm@redhat.com>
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
X-List-Received-Date: Mon, 28 Oct 2019 16:12:50 -0000

On Mon, Oct 28, 2019 at 02:11:10PM +0100, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> The grub-editenv create command will wrongly overwrite /boot/grub2/grubenv
> with a regular file if grubenv is a symbolic link. But instead, it should
> create a new file in the path the symlink points to.
>
> This lets /boot/grub2/grubenv be a symlink to /boot/efi/EFI/fedora/grubenv
> even when they're different mount points, which allows grub2-editenv to be
> the same across platforms (i.e. UEFI vs BIOS).
>
> For example, in Fedora the GRUB EFI builds have prefix set to /EFI/fedora
> (on the EFI System Partition), but for BIOS machine it'll be /boot/grub2
> (which may or may not be its own mountpoint).
>
> With this patch, on EFI machines we can make /boot/grub2/grubenv a symlink
> to /boot/efi/EFI/fedora/grubenv, and the same copy of grub-set-default will
> work on both kinds of systems.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Jonathan Lebon <jlebon@redhat.com>
> Reviewed-by: Adam Jackson <ajax@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>
> ---
>
> Changes in v2:
> - Address issues pointed out by Daniel Kiper in the previous version.
>
>  Makefile.util.def | 11 +++++++++
>  util/editenv.c    | 59 +++++++++++++++++++++++++++++++++++++++++++++--
>  2 files changed, 68 insertions(+), 2 deletions(-)
>
> diff --git Makefile.util.def Makefile.util.def
> index 969d32f0097..733a397cb2b 100644
> --- Makefile.util.def
> +++ Makefile.util.def
> @@ -240,8 +240,19 @@ program = {
>
>    common = util/grub-editenv.c;
>    common = util/editenv.c;
> +  common = util/grub-install-common.c;
>    common = grub-core/osdep/init.c;
> +  common = grub-core/osdep/compress.c;
> +  extra_dist = grub-core/osdep/unix/compress.c;
> +  extra_dist = grub-core/osdep/basic/compress.c;
> +  common = util/mkimage.c;
> +  common = util/grub-mkimage32.c;
> +  common = util/grub-mkimage64.c;
> +  common = grub-core/osdep/config.c;
> +  common = util/config.c;
> +  common = util/resolve.c;
>
> +  ldadd = '$(LIBLZMA)';
>    ldadd = libgrubmods.a;
>    ldadd = libgrubgcry.a;
>    ldadd = libgrubkern.a;
> diff --git util/editenv.c util/editenv.c
> index eb2d0c03a98..accc08407d9 100644
> --- util/editenv.c
> +++ util/editenv.c
> @@ -28,15 +28,19 @@
>
>  #include <errno.h>
>  #include <string.h>
> +#include <libgen.h>
>
>  #define DEFAULT_ENVBLK_SIZE	1024
>
>  void
>  grub_util_create_envblk_file (const char *name)
>  {
> +  int rc;
>    FILE *fp;
>    char *buf;
>    char *namenew;
> +  ssize_t size = 1;
> +  char *rename_target = xstrdup (name);

What will happen if rename_target is NULL?

>    buf = xmalloc (DEFAULT_ENVBLK_SIZE);
>
> @@ -60,7 +64,58 @@ grub_util_create_envblk_file (const char *name)
>    free (buf);
>    fclose (fp);
>
> -  if (grub_util_rename (namenew, name) < 0)
> -    grub_util_error (_("cannot rename the file %s to %s"), namenew, name);
> +  while (1)
> +    {
> +      char *linkbuf;
> +      ssize_t retsize;
> +
> +      linkbuf = xmalloc (size+1);

Please check for NULL here. And "size + 1". In general I will not accept
any patch which does not check for NULL for malloc() et consortes.

> +      retsize = grub_util_readlink (rename_target, linkbuf, size);
> +      if (retsize < 0 && (errno == ENOENT || errno == EINVAL))
> +	{
> +	  free (linkbuf);
> +	  break;
> +	}
> +      else if (retsize < 0)
> +	{
> +	  grub_util_error (_("cannot rename the file %s to %s: %m"), namenew, name);
> +	  free (linkbuf);
> +	  free (namenew);
> +	  return;
> +	}
> +      else if (retsize == size)
> +	{
> +	  free (linkbuf);
> +	  size += 128;
> +	  continue;
> +	}
> +
> +      linkbuf[retsize] = '\0';
> +      if (linkbuf[0] == '/')
> +        {
> +          free (rename_target);
> +          rename_target = linkbuf;
> +        }
> +      else
> +        {
> +          char *dbuf = xstrdup (rename_target);

What happens if dbuf is NULL?

> +          const char *dir = dirname (dbuf);

Empty line please...

> +          free (rename_target);
> +          rename_target = xasprintf ("%s/%s", dir, linkbuf);

NULL?

Daniel

