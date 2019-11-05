Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iRxEK-00006T-Ve
	for mharc-grub-devel@gnu.org; Tue, 05 Nov 2019 06:42:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47688)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iRxEI-00006M-WC
 for grub-devel@gnu.org; Tue, 05 Nov 2019 06:42:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iRxEH-0008Sm-Qa
 for grub-devel@gnu.org; Tue, 05 Nov 2019 06:42:34 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52559)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iRxEH-0008RX-Ey
 for grub-devel@gnu.org; Tue, 05 Nov 2019 06:42:33 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50706 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1844378AbfKELma (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 5 Nov 2019 12:42:30 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 5 Nov 2019 12:42:25 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Adam Jackson <ajax@redhat.com>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v3 1/2] Add grub_util_readlink()
Message-ID: <20191105114225.cez3earozdphv2om@tomti.i.net-space.pl>
References: <20191030104815.25837-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191030104815.25837-1-javierm@redhat.com>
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
X-List-Received-Date: Tue, 05 Nov 2019 11:42:36 -0000

On Wed, Oct 30, 2019 at 11:48:13AM +0100, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> Currently grub-editenv and related tools are not able to follow symbolic
> links when finding their config file. For example the grub-editenv create
> command will wrongly overwrite a symlink in /boot/grub2/grubenv with a new
> regular file, instead of creating a file in the path the symlink points to.
>
> A following patch will change that and add support in grub-editenv to
> follow symbolic links when finding the grub environment variables file.
>
> Add a grub_util_readlink() helper function that is just a wrapper around
> the platform specific function to read the value of a symbolic link. This
> helper function will be used by the following patch for grub-editenv.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Reviewed-by: Adam Jackson <ajax@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> ---
>
> Changes in v3: None
> Changes in v2:
> - Add a better commit message explaining why the change is needed.
> - Add Reviewed-by tag from Daniel Kiper.
>
>  grub-core/osdep/windows/hostdisk.c    | 6 ++++++
>  include/grub/osdep/hostfile_aros.h    | 6 ++++++
>  include/grub/osdep/hostfile_unix.h    | 6 ++++++
>  include/grub/osdep/hostfile_windows.h | 2 ++
>  4 files changed, 20 insertions(+)
>
> diff --git grub-core/osdep/windows/hostdisk.c grub-core/osdep/windows/hostdisk.c
> index 355100789a7..87a106c9b82 100644
> --- grub-core/osdep/windows/hostdisk.c
> +++ grub-core/osdep/windows/hostdisk.c
> @@ -365,6 +365,12 @@ grub_util_mkdir (const char *dir)
>    free (windows_name);
>  }
>
> +ssize_t
> +grub_util_readlink (const char *name, char *buf, size_t bufsize)
> +{
> +  return readlink(name, buf, bufsize);
> +}
> +
>  int
>  grub_util_rename (const char *from, const char *to)
>  {

This change breaks Windows build. I think that you should drop it and
do some #ifdefery in patch #2. I mean I would leave existing code for
Windows only and add new code for POSIX compliant systems.

> diff --git include/grub/osdep/hostfile_aros.h include/grub/osdep/hostfile_aros.h
> index a059c0fa40a..161fbb7bdfd 100644
> --- include/grub/osdep/hostfile_aros.h
> +++ include/grub/osdep/hostfile_aros.h
> @@ -68,6 +68,12 @@ grub_util_rename (const char *from, const char *to)
>    return rename (from, to);
>  }
>
> +static inline ssize_t
> +grub_util_readlink (const char *name, char *buf, size_t bufsize)
> +{
> +  return readlink(name, buf, bufsize);
> +}
> +
>  #define grub_util_mkdir(a) mkdir ((a), 0755)
>
>  struct grub_util_fd
> diff --git include/grub/osdep/hostfile_unix.h include/grub/osdep/hostfile_unix.h
> index 9ffe46fa3ca..17cd3aa8b30 100644
> --- include/grub/osdep/hostfile_unix.h
> +++ include/grub/osdep/hostfile_unix.h
> @@ -71,6 +71,12 @@ grub_util_rename (const char *from, const char *to)
>    return rename (from, to);
>  }
>
> +static inline ssize_t
> +grub_util_readlink (const char *name, char *buf, size_t bufsize)
> +{
> +  return readlink(name, buf, bufsize);
> +}
> +
>  #define grub_util_mkdir(a) mkdir ((a), 0755)
>
>  #if defined (__NetBSD__)
> diff --git include/grub/osdep/hostfile_windows.h include/grub/osdep/hostfile_windows.h
> index bf6451b6db4..8c92d0591bb 100644
> --- include/grub/osdep/hostfile_windows.h
> +++ include/grub/osdep/hostfile_windows.h
> @@ -41,6 +41,8 @@ typedef struct grub_util_fd_dir *grub_util_fd_dir_t;
>
>  int
>  grub_util_rename (const char *from, const char *to);
> +ssize_t
> +grub_util_readlink (const char *name, char *buf, size_t bufsize);
>  int
>  grub_util_unlink (const char *name);
>  void

This change is also probably not needed then...

Daniel

