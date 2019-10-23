Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iNDDW-0003s0-OX
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2019 05:46:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36439)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iNDDU-0003pU-1L
 for grub-devel@gnu.org; Wed, 23 Oct 2019 05:46:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iNDDS-0003oz-RT
 for grub-devel@gnu.org; Wed, 23 Oct 2019 05:46:07 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56213)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iNDDS-0003my-Ej
 for grub-devel@gnu.org; Wed, 23 Oct 2019 05:46:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:33652 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1925328AbfJWJmh (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 23 Oct 2019 11:42:37 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 23 Oct 2019 11:42:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Adam Jackson <ajax@redhat.com>
Subject: Re: [PATCH 2/2] Make editenv chase symlinks including those across
 devices.
Message-ID: <20191023094235.5zh42wgu4uvacjag@tomti.i.net-space.pl>
References: <20191018124221.15934-1-javierm@redhat.com>
 <20191018124221.15934-2-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191018124221.15934-2-javierm@redhat.com>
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
X-List-Received-Date: Wed, 23 Oct 2019 09:46:09 -0000

On Fri, Oct 18, 2019 at 02:42:21PM +0200, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> This lets us make /boot/grub2/grubenv a symlink to

Who or what creates that link?

> /boot/efi/EFI/fedora/grubenv even though they're different mount points,
> which allows /usr/bin/grub2-editenv to be the same across platforms
> (i.e. UEFI vs BIOS).
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Reviewed-by: Adam Jackson <ajax@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  Makefile.util.def | 11 +++++++++++
>  util/editenv.c    | 46 ++++++++++++++++++++++++++++++++++++++++++++--
>  2 files changed, 55 insertions(+), 2 deletions(-)
>
> diff --git a/Makefile.util.def b/Makefile.util.def
> index 969d32f0097..733a397cb2b 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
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

Hmmm... Why do we need that change? Does not it belong to different patch?

>    ldadd = libgrubmods.a;
>    ldadd = libgrubgcry.a;
>    ldadd = libgrubkern.a;
> diff --git a/util/editenv.c b/util/editenv.c
> index eb2d0c03a98..e61dc1283a4 100644
> --- a/util/editenv.c
> +++ b/util/editenv.c
> @@ -37,6 +37,7 @@ grub_util_create_envblk_file (const char *name)
>    FILE *fp;
>    char *buf;
>    char *namenew;
> +  char *rename_target = xstrdup(name);
>
>    buf = xmalloc (DEFAULT_ENVBLK_SIZE);
>
> @@ -60,7 +61,48 @@ grub_util_create_envblk_file (const char *name)
>    free (buf);
>    fclose (fp);
>
> -  if (grub_util_rename (namenew, name) < 0)
> -    grub_util_error (_("cannot rename the file %s to %s"), namenew, name);
> +  ssize_t size = 1;

I do not like variables declarations mixed with the code in that way.
Please move it to the beginning of the function.

> +  while (1)
> +    {
> +      char *linkbuf;
> +      ssize_t retsize;

...but I am OK with that... Hmmm... And it seems to me that size
can be moved here.

> +
> +      linkbuf = xmalloc(size+1);

linkbuf = xmalloc (size + 1); Missing spaces...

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
> +	  free(linkbuf);

free (linkbuf);

> +	  size += 128;
> +	  continue;
> +	}
> +
> +      free (rename_target);
> +      linkbuf[retsize] = '\0';
> +      rename_target = linkbuf;
> +    }
> +
> +  int rc = grub_util_rename (namenew, rename_target);

Please move this variable declaration to the beginning of function.

Daniel

