Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n8OWW-0003wh-7n
	for mharc-grub-devel@gnu.org; Fri, 14 Jan 2022 10:29:53 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37968)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1n8OWT-0003tC-6u
 for grub-devel@gnu.org; Fri, 14 Jan 2022 10:29:49 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:42254)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1n8OWO-0007al-MC
 for grub-devel@gnu.org; Fri, 14 Jan 2022 10:29:48 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44184 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2124778AbiANP3l (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Jan 2022 16:29:41 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Jan 2022 16:29:35 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Fabian Vogt <fvogt@suse.de>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-mount: Support libfuse 3
Message-ID: <20220114152935.zek277i3sfjmrrc4@tomti.i.net-space.pl>
References: <11406490.S1saASi1EY@linux-e202.suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <11406490.S1saASi1EY@linux-e202.suse.de>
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
X-List-Received-Date: Fri, 14 Jan 2022 15:29:50 -0000

On Wed, Jan 12, 2022 at 03:09:07PM +0100, Fabian Vogt wrote:
> libfuse 3.0.0 got released in 2016, with some API changes compared to 2.x.
> This commit introduces support for 3.x while keeping it compatible with 2.6
> as a fallback still.
>
> To detect fuse3, switch configure over to use pkg-config, which is simpler yet
> more reliable than looking for library and header manually. Also set
> FUSE_USE_VERSION that way, as it depends on the used libfuse version.
>
> Now that the CFLAGS are read from pkg-config, use just <fuse.h>, which works
> with 2.x as well as 3.x and is recommended by libfuse upstream.
>
> One behaviour change of libfuse3 is that FUSE_ATOMIC_O_TRUNC is set by default,
> which means that open with O_TRUNC is passed as-is instead of calling the
> truncate operation. With libfuse2, truncate failed with -ENOSYS and that was
> returned to the application. To make O_TRUNC fail with libfuse3, return -EROFS
> explicitly if writing was requested.
>
> Signed-off-by: Fabian Vogt <fvogt@suse.de>
> ---
> I tested building with libfuse 2.9.9 as well as 3.10.5, both successful.
> It appears to work properly when mounting a btrfs partition or ext4 image in
> some quick manual testing.
>
>  Makefile.util.def |  4 +++-
>  configure.ac      | 16 +++++-----------
>  util/grub-mount.c | 24 +++++++++++++++++++++---
>  3 files changed, 29 insertions(+), 15 deletions(-)
>
> diff --git a/Makefile.util.def b/Makefile.util.def
> index f8b356cc1..e92c1f346 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -309,11 +309,13 @@ program = {
>    common = grub-core/disk/host.c;
>    common = grub-core/osdep/init.c;
>
> +  cflags = '$(FUSE_CFLAGS)';
> +
>    ldadd = libgrubmods.a;
>    ldadd = libgrubgcry.a;
>    ldadd = libgrubkern.a;
>    ldadd = grub-core/lib/gnulib/libgnu.a;
> -  ldadd = '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) -lfuse';
> +  ldadd = '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM) $(FUSE_LIBS)';
>    condition = COND_GRUB_MOUNT;
>  };
>
> diff --git a/configure.ac b/configure.ac
> index 4f649edaf..1d40f9560 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1787,17 +1787,11 @@ if test x"$enable_grub_mount" = xno ; then
>  fi
>
>  if test x"$grub_mount_excuse" = x ; then
> -  AC_CHECK_LIB([fuse], [fuse_main_real], [],
> -               [grub_mount_excuse="need FUSE library"])
> -fi
> -
> -if test x"$grub_mount_excuse" = x ; then
> -  # Check for fuse headers.
> -  SAVED_CPPFLAGS="$CPPFLAGS"
> -  CPPFLAGS="$CPPFLAGS -DFUSE_USE_VERSION=26"
> -  AC_CHECK_HEADERS([fuse/fuse.h], [],
> -  	[grub_mount_excuse=["need FUSE headers"]])
> -  CPPFLAGS="$SAVED_CPPFLAGS"
> +  PKG_CHECK_MODULES([FUSE], [fuse3], [FUSE_CFLAGS="$FUSE_CFLAGS -DFUSE_USE_VERSION=32"], [
> +    PKG_CHECK_MODULES([FUSE], [fuse], [FUSE_CFLAGS="$FUSE_CFLAGS -DFUSE_USE_VERSION=26"], [
> +      grub_mount_excuse="need fuse or fuse3 libraries"
> +    ])
> +  ])
>  fi
>
>  if test x"$enable_grub_mount" = xyes && test x"$grub_mount_excuse" != x ; then
> diff --git a/util/grub-mount.c b/util/grub-mount.c
> index d7be2a427..f983dd765 100644
> --- a/util/grub-mount.c
> +++ b/util/grub-mount.c
> @@ -16,7 +16,6 @@
>   *  You should have received a copy of the GNU General Public License
>   *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>   */
> -#define FUSE_USE_VERSION 26
>  #include <config.h>
>  #include <grub/types.h>
>  #include <grub/emu/misc.h>
> @@ -34,7 +33,7 @@
>  #include <grub/command.h>
>  #include <grub/zfs/zfs.h>
>  #include <grub/i18n.h>
> -#include <fuse/fuse.h>
> +#include <fuse.h>
>
>  #include <stdio.h>
>  #include <unistd.h>
> @@ -146,8 +145,13 @@ fuse_getattr_find_file (const char *cur_filename,
>    return 0;
>  }
>
> +#if FUSE_USE_VERSION < 30
>  static int
>  fuse_getattr (const char *path, struct stat *st)
> +#else
> +static int
> +fuse_getattr (const char *path, struct stat *st, struct fuse_file_info *fi)

struct fuse_file_info *fi __attribute__ ((unused))) ?

> +#endif
>  {
>    struct fuse_getattr_ctx ctx;
>    char *pathname, *path2;
> @@ -241,8 +245,11 @@ static grub_file_t files[65536];
>  static int first_fd = 1;
>
>  static int
> -fuse_open (const char *path, struct fuse_file_info *fi __attribute__ ((unused)))
> +fuse_open (const char *path, struct fuse_file_info *fi)
>  {
> +  if ((fi->flags & O_ACCMODE) != O_RDONLY)
> +    return -EROFS;
> +
>    grub_file_t file;
>    file = grub_file_open (path, GRUB_FILE_TYPE_MOUNT);
>    if (! file)
> @@ -330,13 +337,24 @@ fuse_readdir_call_fill (const char *filename,
>    st.st_blocks = (st.st_size + 511) >> 9;
>    st.st_atime = st.st_mtime = st.st_ctime
>      = info->mtimeset ? info->mtime : 0;
> +#if FUSE_USE_VERSION < 30
>    ctx->fill (ctx->buf, filename, &st, 0);
> +#else
> +  ctx->fill (ctx->buf, filename, &st, 0, 0);
> +#endif
>    return 0;
>  }
>
> +#if FUSE_USE_VERSION < 30
>  static int
>  fuse_readdir (const char *path, void *buf,
>  	      fuse_fill_dir_t fill, off_t off, struct fuse_file_info *fi)
> +#else
> +static int
> +fuse_readdir (const char *path, void *buf,
> +	      fuse_fill_dir_t fill, off_t off, struct fuse_file_info *fi,
> +	      enum fuse_readdir_flags flags)

enum fuse_readdir_flags flags __attribute__ ((unused))) ?

Otherwise LGTM...

Daniel

