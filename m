Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVYrR-0004N0-Qz
	for mharc-grub-devel@gnu.org; Tue, 28 May 2019 05:57:37 -0400
Received: from eggs.gnu.org ([209.51.188.92]:42882)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hVYrP-0004Kp-CD
	for grub-devel@gnu.org; Tue, 28 May 2019 05:57:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hVYrO-00033l-4O
	for grub-devel@gnu.org; Tue, 28 May 2019 05:57:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:50705)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hVYrN-00030E-Qx
	for grub-devel@gnu.org; Tue, 28 May 2019 05:57:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41286 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1909149AbfE1J5a (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 28 May 2019 11:57:30 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 28 May 2019 11:57:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Grzeschik <m.grzeschik@pengutronix.de>
Cc: grub-devel@gnu.org, kernel@pengutronix.de
Subject: Re: [PATCH] grub2: setup root in grub-setup and grub-install
Message-ID: <20190528095728.lsr44qvl7466cumi@tomti.i.net-space.pl>
References: <20190527080715.26987-1-m.grzeschik@pengutronix.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190527080715.26987-1-m.grzeschik@pengutronix.de>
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
X-List-Received-Date: Tue, 28 May 2019 09:57:36 -0000

On Mon, May 27, 2019 at 10:07:15AM +0200, Michael Grzeschik wrote:
> With this feature it is now possible to set the root
> device in userspace preperation like grub-mkimage.

Why this patch is needed? I would like to see an explanation here.

> Signed-off-by: Michael Grzeschik <m.grzeschik@pengutronix.de>
> ---
>  include/grub/util/install.h |  4 ++--
>  util/grub-install.c         |  4 ++--
>  util/grub-setup.c           | 12 +++++++++++-
>  util/setup.c                | 11 +++++++----
>  4 files changed, 22 insertions(+), 9 deletions(-)
>
> diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> index 2631b1074..ff02c365c 100644
> --- a/include/grub/util/install.h
> +++ b/include/grub/util/install.h
> @@ -191,13 +191,13 @@ grub_install_get_image_target (const char *arg);
>  void
>  grub_util_bios_setup (const char *dir,
>  		      const char *boot_file, const char *core_file,
> -		      const char *dest, int force,
> +		      const char *root, const char *dest, int force,
>  		      int fs_probe, int allow_floppy,
>  		      int add_rs_codes);
>  void
>  grub_util_sparc_setup (const char *dir,
>  		       const char *boot_file, const char *core_file,
> -		       const char *dest, int force,
> +		       const char *root, const char *dest, int force,
>  		       int fs_probe, int allow_floppy,
>  		       int add_rs_codes);
>
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 8a55ad4b8..f90cf2cf7 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -1712,7 +1712,7 @@ main (int argc, char *argv[])
>  	/*  Now perform the installation.  */
>  	if (install_bootsector)
>  	  grub_util_bios_setup (platdir, "boot.img", "core.img",
> -				install_drive, force,
> +				NULL, install_drive, force,
>  				fs_probe, allow_floppy, add_rs_codes);
>  	break;
>        }
> @@ -1738,7 +1738,7 @@ main (int argc, char *argv[])
>  	/*  Now perform the installation.  */
>  	if (install_bootsector)
>  	  grub_util_sparc_setup (platdir, "boot.img", "core.img",
> -				 install_drive, force,
> +				 NULL, install_device, force,
>  				 fs_probe, allow_floppy,
>  				 0 /* unused */ );
>  	break;
> diff --git a/util/grub-setup.c b/util/grub-setup.c
> index 42b98ad3c..ae1f98f75 100644
> --- a/util/grub-setup.c
> +++ b/util/grub-setup.c
> @@ -87,6 +87,8 @@ static struct argp_option options[] = {
>     N_("install even if problems are detected"), 0},
>    {"skip-fs-probe",'s',0,      0,
>     N_("do not probe for filesystems in DEVICE"), 0},
> +  {"root-device", 'r', N_("DEVICE"), 0,
> +   N_("use DEVICE as the root device"), 0},
>    {"verbose",     'v', 0,      0, N_("print verbose messages."), 0},
>    {"allow-floppy", 'a', 0,      0,
>     /* TRANSLATORS: The potential breakage isn't limited to floppies but it's
> @@ -130,6 +132,7 @@ struct arguments
>    char *core_file;
>    char *dir;
>    char *dev_map;
> +  char *root_dev;
>    int  force;
>    int  fs_probe;
>    int allow_floppy;
> @@ -178,6 +181,13 @@ argp_parser (int key, char *arg, struct argp_state *state)
>          arguments->dev_map = xstrdup (arg);
>          break;
>
> +      case 'r':
> +        if (arguments->root_dev)
> +          free (arguments->root_dev);
> +
> +        arguments->root_dev = xstrdup (arg);
> +        break;
> +
>        case 'f':
>          arguments->force = 1;
>          break;
> @@ -313,7 +323,7 @@ main (int argc, char *argv[])
>    GRUB_SETUP_FUNC (arguments.dir ? : DEFAULT_DIRECTORY,
>  		   arguments.boot_file ? : DEFAULT_BOOT_FILE,
>  		   arguments.core_file ? : DEFAULT_CORE_FILE,
> -		   dest_dev, arguments.force,
> +		   arguments.root_dev, dest_dev, arguments.force,
>  		   arguments.fs_probe, arguments.allow_floppy,
>  		   arguments.add_rs_codes);
>
> diff --git a/util/setup.c b/util/setup.c
> index 6f88f3cc4..9bef0a8a1 100644
> --- a/util/setup.c
> +++ b/util/setup.c
> @@ -252,13 +252,12 @@ identify_partmap (grub_disk_t disk __attribute__ ((unused)),
>  void
>  SETUP (const char *dir,
>         const char *boot_file, const char *core_file,
> -       const char *dest, int force,
> +       const char *root, const char *dest, int force,
>         int fs_probe, int allow_floppy,
>         int add_rs_codes __attribute__ ((unused))) /* unused on sparc64 */
>  {
>    char *core_path;
>    char *boot_img, *core_img, *boot_path;
> -  char *root = 0;
>    size_t boot_size, core_size;
>    grub_uint16_t core_sectors;
>    grub_device_t root_dev = 0, dest_dev, core_dev;
> @@ -307,7 +306,10 @@ SETUP (const char *dir,
>
>    core_dev = dest_dev;
>
> -  {
> +  if (root)
> +    root_dev = grub_device_open(root);
> +
> +  if (!root_dev) {

Incorrect coding style...

>      char **root_devices = grub_guess_root_devices (dir);
>      char **cur;
>      int found = 0;
> @@ -320,6 +322,8 @@ SETUP (const char *dir,
>  	char *drive;
>  	grub_device_t try_dev;
>
> +	if (root_dev)
> +	  break;

Hmmm... Why is this change needed?

>  	drive = grub_util_get_grub_dev (*cur);
>  	if (!drive)
>  	  continue;
> @@ -334,7 +338,6 @@ SETUP (const char *dir,
>  	  {
>  	    if (root_dev)
>  	      grub_device_close (root_dev);
> -	    free (root);

Why?

Daniel

