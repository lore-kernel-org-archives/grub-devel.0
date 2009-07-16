Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MRSml-0007h5-E0
	for mharc-grub-devel@gnu.org; Thu, 16 Jul 2009 11:22:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MRSmj-0007g5-U9
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:22:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MRSme-0007eD-Vt
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:22:13 -0400
Received: from [199.232.76.173] (port=57945 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MRSme-0007e3-QV
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:22:08 -0400
Received: from mail-ew0-f217.google.com ([209.85.219.217]:53403)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MRSmd-0003TX-NQ
	for grub-devel@gnu.org; Thu, 16 Jul 2009 11:22:08 -0400
Received: by ewy17 with SMTP id 17so60180ewy.42
	for <grub-devel@gnu.org>; Thu, 16 Jul 2009 08:22:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=cBva87kcBWs9B7HtQWaxT9X73m3bGqncrs3beu9jviY=;
	b=PKP43HpN0ihQUZFcXaVslATMa9rBKYxST7dQzfTfE4JKVAyhS3dgpq3DV1TzW0dcgm
	TOqtpXbv5K17dNMXRVRO91uvktpjd9aJt0SlJu9CCB5hwVPlBH4qVFV3eG0l+hfloqFF
	X6Mhz87fwWlDCBfFOcLa0jTKQ9G7Vkmex6srQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=o3vcUV9t9/To3vi3IEUrPJqH5ZT8yvJHW6w53kGtoQ+IqIs4/S8l9aS1jJU5TMhLv0
	sFqX8q8GMowO5E90QyRV23eEtQ+BooLW4X4w2w2Q63V2p5o+2QgpSgx4dj6u1Q33MDMa
	SyjErf7Xo+7hVu3cPqyS6T5jUDePQN9MgynFk=
MIME-Version: 1.0
Received: by 10.210.119.16 with SMTP id r16mr11088697ebc.99.1247757726149; 
	Thu, 16 Jul 2009 08:22:06 -0700 (PDT)
In-Reply-To: <20090715234038.31016.40532.stgit@mj.roinet.com>
References: <20090715234038.31016.40532.stgit@mj.roinet.com>
Date: Thu, 16 Jul 2009 17:22:06 +0200
Message-ID: <d7ead6de0907160822w2e653e16k2440f3ecb12b7a25@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH 1/2] Introduce grub_malloc0()
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Jul 2009 15:22:14 -0000

On Thu, Jul 16, 2009 at 1:40 AM, Pavel Roskin<proski@gnu.org> wrote:
> Even though it's a new function added to the core, its use makes
> core.img smaller. =A0And it makes modules smaller too.
I like the idea even if function name is inexplicit. Do you have a
better alterative?
>
> ChangeLog:
>
> =A0 =A0 =A0 =A0* kern/mm.c (grub_malloc0): New function.
> =A0 =A0 =A0 =A0(grub_debug_malloc0): Likewise.
> =A0 =A0 =A0 =A0* include/grub/mm.h: Declare grub_malloc0() and
> =A0 =A0 =A0 =A0grub_debug_malloc0().
> =A0 =A0 =A0 =A0* util/misc.c (grub_malloc0): New function.
> =A0 =A0 =A0 =A0* bus/usb/uhci.c (grub_uhci_pci_iter): Use grub_malloc0()
> =A0 =A0 =A0 =A0instead of grub_malloc(), remove unneeded initializations.
> =A0 =A0 =A0 =A0* bus/usb/usbhub.c (grub_usb_hub_add_dev): Likewise.
> =A0 =A0 =A0 =A0* commands/extcmd.c (grub_extcmd_dispatcher): Likewise.
> =A0 =A0 =A0 =A0* commands/parttool.c (grub_cmd_parttool): Likewise.
> =A0 =A0 =A0 =A0* disk/i386/pc/biosdisk.c (grub_biosdisk_open): Likewise.
> =A0 =A0 =A0 =A0* disk/raid5_recover.c (grub_raid5_recover): Likewise.
> =A0 =A0 =A0 =A0* disk/raid6_recover.c (grub_raid6_recover): Likewise.
> =A0 =A0 =A0 =A0* disk/usbms.c (grub_usbms_finddevs): Likewise.
> =A0 =A0 =A0 =A0* efiemu/mm.c (grub_efiemu_request_memalign): Likewise.
> =A0 =A0 =A0 =A0* efiemu/pnvram.c (grub_efiemu_pnvram): Likewise.
> =A0 =A0 =A0 =A0(grub_cmd_efiemu_pnvram): Likewise.
> =A0 =A0 =A0 =A0* fs/i386/pc/pxe.c (grub_pxefs_open): Likewise.
> =A0 =A0 =A0 =A0* fs/iso9660.c (grub_iso9660_mount): Likewise.
> =A0 =A0 =A0 =A0(grub_iso9660_iterate_dir): Likewise.
> =A0 =A0 =A0 =A0* fs/jfs.c (grub_jfs_opendir): Likewise.
> =A0 =A0 =A0 =A0* fs/ntfs.c (list_file): Likewise.
> =A0 =A0 =A0 =A0(grub_ntfs_mount): Likewise.
> =A0 =A0 =A0 =A0* kern/disk.c (grub_disk_open): Likewise.
> =A0 =A0 =A0 =A0* kern/dl.c (grub_dl_load_core): Likewise.
> =A0 =A0 =A0 =A0* kern/elf.c (grub_elf_file): Likewise.
> =A0 =A0 =A0 =A0* kern/env.c (grub_env_context_open): Likewise.
> =A0 =A0 =A0 =A0(grub_env_set): Likewise.
> =A0 =A0 =A0 =A0(grub_env_set_data_slot): Likewise.
> =A0 =A0 =A0 =A0* kern/file.c (grub_file_open): Likewise.
> =A0 =A0 =A0 =A0* kern/fs.c (grub_fs_blocklist_open): Likewise.
> =A0 =A0 =A0 =A0* loader/i386/multiboot.c (grub_module): Likewise.
> =A0 =A0 =A0 =A0* loader/xnu.c (grub_xnu_create_key): Likewise.
> =A0 =A0 =A0 =A0(grub_xnu_create_value): Likewise.
> =A0 =A0 =A0 =A0* normal/main.c (grub_normal_add_menu_entry): Likewise.
> =A0 =A0 =A0 =A0(read_config_file): Likewise.
> =A0 =A0 =A0 =A0* normal/menu_entry.c (make_screen): Likewise.
> =A0 =A0 =A0 =A0* partmap/sun.c (sun_partition_map_iterate): Likewise.
> =A0 =A0 =A0 =A0* script/sh/lexer.c (grub_script_lexer_init): Likewise.
> =A0 =A0 =A0 =A0* script/sh/script.c (grub_script_parse): Likewise.
> =A0 =A0 =A0 =A0* video/bitmap.c (grub_video_bitmap_create): Likewise.
> =A0 =A0 =A0 =A0* video/readers/jpeg.c (grub_video_reader_jpeg): Likewise.
> =A0 =A0 =A0 =A0* video/readers/png.c (grub_png_output_byte): Likewise.
> =A0 =A0 =A0 =A0(grub_video_reader_png): Likewise.
> ---
> =A0bus/usb/uhci.c =A0 =A0 =A0 =A0 =A0| =A0 =A05 +----
> =A0bus/usb/usbhub.c =A0 =A0 =A0 =A0| =A0 =A04 +---
> =A0commands/extcmd.c =A0 =A0 =A0 | =A0 =A03 +--
> =A0commands/parttool.c =A0 =A0 | =A0 =A07 ++-----
> =A0disk/i386/pc/biosdisk.c | =A0 =A03 +--
> =A0disk/raid5_recover.c =A0 =A0| =A0 =A04 +---
> =A0disk/raid6_recover.c =A0 =A0| =A0 =A07 ++-----
> =A0disk/usbms.c =A0 =A0 =A0 =A0 =A0 =A0| =A0 =A04 +---
> =A0efiemu/mm.c =A0 =A0 =A0 =A0 =A0 =A0 | =A0 =A04 +---
> =A0efiemu/pnvram.c =A0 =A0 =A0 =A0 | =A0 =A06 ++----
> =A0fs/i386/pc/pxe.c =A0 =A0 =A0 =A0| =A0 =A03 +--
> =A0fs/iso9660.c =A0 =A0 =A0 =A0 =A0 =A0| =A0 =A07 ++-----
> =A0fs/jfs.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0| =A0 =A04 +---
> =A0fs/ntfs.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 | =A0 =A07 ++-----
> =A0include/grub/mm.h =A0 =A0 =A0 | =A0 =A06 ++++++
> =A0kern/disk.c =A0 =A0 =A0 =A0 =A0 =A0 | =A0 =A06 +-----
> =A0kern/dl.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 | =A0 =A07 +------
> =A0kern/elf.c =A0 =A0 =A0 =A0 =A0 =A0 =A0| =A0 =A03 +--
> =A0kern/env.c =A0 =A0 =A0 =A0 =A0 =A0 =A0| =A0 11 +++--------
> =A0kern/file.c =A0 =A0 =A0 =A0 =A0 =A0 | =A0 =A05 +----
> =A0kern/fs.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 | =A0 =A05 +----
> =A0kern/mm.c =A0 =A0 =A0 =A0 =A0 =A0 =A0 | =A0 27 +++++++++++++++++++++++=
++++
> =A0loader/i386/multiboot.c | =A0 =A03 +--
> =A0loader/xnu.c =A0 =A0 =A0 =A0 =A0 =A0| =A0 =A07 ++-----
> =A0normal/main.c =A0 =A0 =A0 =A0 =A0 | =A0 14 ++++----------
> =A0normal/menu_entry.c =A0 =A0 | =A0 =A09 +--------
> =A0partmap/sun.c =A0 =A0 =A0 =A0 =A0 | =A0 =A04 +---
> =A0script/sh/lexer.c =A0 =A0 =A0 | =A0 11 +----------
> =A0script/sh/script.c =A0 =A0 =A0| =A0 =A07 +------
> =A0util/misc.c =A0 =A0 =A0 =A0 =A0 =A0 | =A0 10 ++++++++++
> =A0video/bitmap.c =A0 =A0 =A0 =A0 =A0| =A0 =A05 +----
> =A0video/readers/jpeg.c =A0 =A0| =A0 =A03 +--
> =A0video/readers/png.c =A0 =A0 | =A0 =A06 ++----
> =A033 files changed, 85 insertions(+), 132 deletions(-)
>
> diff --git a/bus/usb/uhci.c b/bus/usb/uhci.c
> index 84cd48d..f902488 100644
> --- a/bus/usb/uhci.c
> +++ b/bus/usb/uhci.c
> @@ -170,14 +170,11 @@ grub_uhci_pci_iter (int bus, int device, int func,
> =A0 =A0 return 0;
>
> =A0 /* Allocate memory for the controller and register it. =A0*/
> - =A0u =3D grub_malloc (sizeof (*u));
> + =A0u =3D grub_malloc0 (sizeof (*u));
> =A0 if (! u)
> =A0 =A0 return 1;
>
> =A0 u->iobase =3D base & GRUB_UHCI_IOMASK;
> - =A0u->framelist =3D 0;
> - =A0u->qh =3D 0;
> - =A0u->td =3D 0;
> =A0 grub_dprintf ("uhci", "class=3D0x%02x 0x%02x interface 0x%02x base=3D=
0x%x\n",
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0class, subclass, interf, u->iobase);
>
> diff --git a/bus/usb/usbhub.c b/bus/usb/usbhub.c
> index ba0925a..336d657 100644
> --- a/bus/usb/usbhub.c
> +++ b/bus/usb/usbhub.c
> @@ -33,13 +33,11 @@ grub_usb_hub_add_dev (grub_usb_controller_t controlle=
r, grub_usb_speed_t speed)
> =A0 grub_usb_device_t dev;
> =A0 int i;
>
> - =A0dev =3D grub_malloc (sizeof (struct grub_usb_device));
> + =A0dev =3D grub_malloc0 (sizeof (struct grub_usb_device));
> =A0 if (! dev)
> =A0 =A0 return NULL;
>
> =A0 dev->controller =3D *controller;
> - =A0dev->addr =3D 0;
> - =A0dev->initialized =3D 0;
> =A0 dev->speed =3D speed;
>
> =A0 grub_usb_device_initialize (dev);
> diff --git a/commands/extcmd.c b/commands/extcmd.c
> index a605387..2e0d993 100644
> --- a/commands/extcmd.c
> +++ b/commands/extcmd.c
> @@ -40,8 +40,7 @@ grub_extcmd_dispatcher (struct grub_command *cmd,
> =A0 =A0 maxargs++;
>
> =A0 /* Set up the option state. =A0*/
> - =A0state =3D grub_malloc (sizeof (struct grub_arg_list) * maxargs);
> - =A0grub_memset (state, 0, sizeof (struct grub_arg_list) * maxargs);
> + =A0state =3D grub_malloc0 (sizeof (struct grub_arg_list) * maxargs);
>
> =A0 if (grub_arg_parse (ext, argc, args, state, &new_args, &new_argc))
> =A0 =A0 {
> diff --git a/commands/parttool.c b/commands/parttool.c
> index c807f06..7e72791 100644
> --- a/commands/parttool.c
> +++ b/commands/parttool.c
> @@ -242,8 +242,7 @@ grub_cmd_parttool (grub_command_t cmd __attribute__ (=
(unused)),
> =A0 =A0 if (grub_strcmp (args[i], "help") =3D=3D 0)
> =A0 =A0 =A0 return show_help ();
>
> - =A0parsed =3D (int *) grub_malloc (argc * sizeof (int));
> - =A0grub_memset (parsed, 0, argc * sizeof (int));
> + =A0parsed =3D (int *) grub_malloc0 (argc * sizeof (int));
>
> =A0 for (i =3D 1; i < argc; i++)
> =A0 =A0 if (! parsed[i])
> @@ -272,9 +271,7 @@ grub_cmd_parttool (grub_command_t cmd __attribute__ (=
(unused)),
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 args[i]);
> =A0 =A0 =A0 =A0ptool =3D cur;
> =A0 =A0 =A0 =A0pargs =3D (struct grub_parttool_args *)
> - =A0 =A0 =A0 =A0 grub_malloc (ptool->nargs * sizeof (struct grub_parttoo=
l_args));
> - =A0 =A0 =A0 grub_memset (pargs, 0,
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0ptool->nargs * sizeof (struct gr=
ub_parttool_args));
> + =A0 =A0 =A0 =A0 grub_malloc0 (ptool->nargs * sizeof (struct grub_partto=
ol_args));
> =A0 =A0 =A0 =A0for (j =3D i; j < argc; j++)
> =A0 =A0 =A0 =A0 =A0if (! parsed[j])
> =A0 =A0 =A0 =A0 =A0 =A0{
> diff --git a/disk/i386/pc/biosdisk.c b/disk/i386/pc/biosdisk.c
> index 09f0ce7..a71a8f4 100644
> --- a/disk/i386/pc/biosdisk.c
> +++ b/disk/i386/pc/biosdisk.c
> @@ -109,12 +109,11 @@ grub_biosdisk_open (const char *name, grub_disk_t d=
isk)
> =A0 disk->has_partitions =3D ((drive & 0x80) && (drive !=3D cd_drive));
> =A0 disk->id =3D drive;
>
> - =A0data =3D (struct grub_biosdisk_data *) grub_malloc (sizeof (*data));
> + =A0data =3D (struct grub_biosdisk_data *) grub_malloc0 (sizeof (*data))=
;
> =A0 if (! data)
> =A0 =A0 return grub_errno;
>
> =A0 data->drive =3D drive;
> - =A0data->flags =3D 0;
>
> =A0 if ((cd_drive) && (drive =3D=3D cd_drive))
> =A0 =A0 {
> diff --git a/disk/raid5_recover.c b/disk/raid5_recover.c
> index 31cef88..e4f1f78 100644
> --- a/disk/raid5_recover.c
> +++ b/disk/raid5_recover.c
> @@ -32,12 +32,10 @@ grub_raid5_recover (struct grub_raid_array *array, in=
t disknr,
> =A0 int i;
>
> =A0 size <<=3D GRUB_DISK_SECTOR_BITS;
> - =A0buf2 =3D grub_malloc (size);
> + =A0buf2 =3D grub_malloc0 (size);
> =A0 if (!buf2)
> =A0 =A0 return grub_errno;
>
> - =A0grub_memset (buf, 0, size);
> -
> =A0 for (i =3D 0; i < (int) array->total_devs; i++)
> =A0 =A0 {
> =A0 =A0 =A0 grub_err_t err;
> diff --git a/disk/raid6_recover.c b/disk/raid6_recover.c
> index 3a994af..0b7242c 100644
> --- a/disk/raid6_recover.c
> +++ b/disk/raid6_recover.c
> @@ -96,11 +96,11 @@ grub_raid6_recover (struct grub_raid_array *array, in=
t disknr, int p,
> =A0 char *pbuf =3D 0, *qbuf =3D 0;
>
> =A0 size <<=3D GRUB_DISK_SECTOR_BITS;
> - =A0pbuf =3D grub_malloc (size);
> + =A0pbuf =3D grub_malloc0 (size);
> =A0 if (!pbuf)
> =A0 =A0 goto quit;
>
> - =A0qbuf =3D grub_malloc (size);
> + =A0qbuf =3D grub_malloc0 (size);
> =A0 if (!qbuf)
> =A0 =A0 goto quit;
>
> @@ -108,9 +108,6 @@ grub_raid6_recover (struct grub_raid_array *array, in=
t disknr, int p,
> =A0 if (q =3D=3D (int) array->total_devs)
> =A0 =A0 q =3D 0;
>
> - =A0grub_memset (pbuf, 0, size);
> - =A0grub_memset (qbuf, 0, size);
> -
> =A0 pos =3D q + 1;
> =A0 if (pos =3D=3D (int) array->total_devs)
> =A0 =A0 pos =3D 0;
> diff --git a/disk/usbms.c b/disk/usbms.c
> index 3c7ebaf..4c5e216 100644
> --- a/disk/usbms.c
> +++ b/disk/usbms.c
> @@ -107,14 +107,12 @@ grub_usbms_finddevs (void)
> =A0 =A0 =A0 =A0 =A0 =A0}
>
> =A0 =A0 =A0 =A0 =A0devcnt++;
> - =A0 =A0 =A0 =A0 usbms =3D grub_malloc (sizeof (struct grub_usbms_dev));
> + =A0 =A0 =A0 =A0 usbms =3D grub_malloc0 (sizeof (struct grub_usbms_dev))=
;
> =A0 =A0 =A0 =A0 =A0if (! usbms)
> =A0 =A0 =A0 =A0 =A0 =A0return 1;
>
> =A0 =A0 =A0 =A0 =A0usbms->dev =3D usbdev;
> =A0 =A0 =A0 =A0 =A0usbms->interface =3D i;
> - =A0 =A0 =A0 =A0 usbms->in =3D NULL;
> - =A0 =A0 =A0 =A0 usbms->out =3D NULL;
>
> =A0 =A0 =A0 =A0 =A0/* Iterate over all endpoints of this interface, at le=
ast a
> =A0 =A0 =A0 =A0 =A0 =A0 IN and OUT bulk endpoint are required. =A0*/
> diff --git a/efiemu/mm.c b/efiemu/mm.c
> index 7d6a5d4..290ca11 100644
> --- a/efiemu/mm.c
> +++ b/efiemu/mm.c
> @@ -104,14 +104,12 @@ grub_efiemu_request_memalign (grub_size_t align, gr=
ub_size_t size,
> =A0 requested_memory[type] +=3D align_overhead + size;
>
> =A0 /* Remember the request */
> - =A0ret =3D grub_malloc (sizeof (*ret));
> + =A0ret =3D grub_malloc0 (sizeof (*ret));
> =A0 if (!ret)
> =A0 =A0 return -1;
> =A0 ret->type =3D type;
> =A0 ret->size =3D size;
> =A0 ret->align_overhead =3D align_overhead;
> - =A0ret->val =3D 0;
> - =A0ret->next =3D 0;
> =A0 prev =3D 0;
>
> =A0 /* Add request to the end of the chain.
> diff --git a/efiemu/pnvram.c b/efiemu/pnvram.c
> index d5daaab..21f7d93 100644
> --- a/efiemu/pnvram.c
> +++ b/efiemu/pnvram.c
> @@ -339,11 +339,10 @@ grub_efiemu_pnvram (void)
> =A0 accuracy =3D 50000000;
> =A0 daylight =3D 0;
>
> - =A0nvram =3D grub_malloc (nvramsize);
> + =A0nvram =3D grub_malloc0 (nvramsize);
> =A0 if (!nvram)
> =A0 =A0 return grub_error (GRUB_ERR_OUT_OF_MEMORY,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "Couldn't allocate space for =
temporary pnvram storage");
> - =A0grub_memset (nvram, 0, nvramsize);
>
> =A0 return grub_efiemu_make_nvram ();
> =A0}
> @@ -365,11 +364,10 @@ grub_cmd_efiemu_pnvram (struct grub_extcmd *cmd,
> =A0 accuracy =3D state[3].set ? grub_strtoul (state[3].arg, 0, 0) : 50000=
000;
> =A0 daylight =3D state[4].set ? grub_strtoul (state[4].arg, 0, 0) : 0;
>
> - =A0nvram =3D grub_malloc (nvramsize);
> + =A0nvram =3D grub_malloc0 (nvramsize);
> =A0 if (!nvram)
> =A0 =A0 return grub_error (GRUB_ERR_OUT_OF_MEMORY,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 "Couldn't allocate space for =
temporary pnvram storage");
> - =A0grub_memset (nvram, 0, nvramsize);
>
> =A0 if (argc =3D=3D 1 && (err =3D read_pnvram (args[0])))
> =A0 =A0 {
> diff --git a/fs/i386/pc/pxe.c b/fs/i386/pc/pxe.c
> index 1fc5680..5ee5fb7 100644
> --- a/fs/i386/pc/pxe.c
> +++ b/fs/i386/pc/pxe.c
> @@ -146,11 +146,10 @@ grub_pxefs_open (struct grub_file *file, const char=
 *name)
> =A0 if (c.c2.status)
> =A0 =A0 return grub_error (GRUB_ERR_BAD_FS, "open fails");
>
> - =A0data =3D grub_malloc (sizeof (struct grub_pxe_data) + grub_strlen (n=
ame) + 1);
> + =A0data =3D grub_malloc0 (sizeof (struct grub_pxe_data) + grub_strlen (=
name) + 1);
> =A0 if (! data)
> =A0 =A0 return grub_errno;
>
> - =A0data->packet_number =3D 0;
> =A0 data->block_size =3D grub_pxe_blksize;
> =A0 grub_strcpy (data->filename, name);
>
> diff --git a/fs/iso9660.c b/fs/iso9660.c
> index c79ad4f..6e5c3a9 100644
> --- a/fs/iso9660.c
> +++ b/fs/iso9660.c
> @@ -263,13 +263,11 @@ grub_iso9660_mount (grub_disk_t disk)
> =A0 =A0 =A0 return 0;
> =A0 =A0 }
>
> - =A0data =3D grub_malloc (sizeof (struct grub_iso9660_data));
> + =A0data =3D grub_malloc0 (sizeof (struct grub_iso9660_data));
> =A0 if (! data)
> =A0 =A0 return 0;
>
> =A0 data->disk =3D disk;
> - =A0data->rockridge =3D 0;
> - =A0data->joliet =3D 0;
>
> =A0 block =3D 16;
> =A0 do
> @@ -509,8 +507,7 @@ grub_iso9660_iterate_dir (grub_fshelp_node_t dir,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0else
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0{
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0size =3D entry->len - 5;
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 filename =3D grub_malloc (size + 1);
> - =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 filename[0] =3D '\0';
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 filename =3D grub_malloc0 (size + 1);
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0}
> =A0 =A0 =A0 =A0 =A0 =A0 =A0filename_alloc =3D 1;
> =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_strncpy (filename, (char *) &entry->data[=
1], size);
> diff --git a/fs/jfs.c b/fs/jfs.c
> index 4f91825..fae2800 100644
> --- a/fs/jfs.c
> +++ b/fs/jfs.c
> @@ -382,11 +382,10 @@ grub_jfs_opendir (struct grub_jfs_data *data, struc=
t grub_jfs_inode *inode)
> =A0 =A0 =A0 return 0;
> =A0 =A0 }
>
> - =A0diro =3D grub_malloc (sizeof (struct grub_jfs_diropen));
> + =A0diro =3D grub_malloc0 (sizeof (struct grub_jfs_diropen));
> =A0 if (!diro)
> =A0 =A0 return 0;
>
> - =A0diro->index =3D 0;
> =A0 diro->data =3D data;
> =A0 diro->inode =3D inode;
>
> @@ -397,7 +396,6 @@ grub_jfs_opendir (struct grub_jfs_data *data, struct =
grub_jfs_inode *inode)
> =A0 =A0 =A0 diro->next_leaf =3D (struct grub_jfs_leaf_next_dirent *) de;
> =A0 =A0 =A0 diro->sorted =3D (char *) (inode->dir.header.sorted);
> =A0 =A0 =A0 diro->count =3D inode->dir.header.count;
> - =A0 =A0 =A0diro->dirpage =3D 0;
>
> =A0 =A0 =A0 return diro;
> =A0 =A0 }
> diff --git a/fs/ntfs.c b/fs/ntfs.c
> index c312b8b..bcbbdae 100644
> --- a/fs/ntfs.c
> +++ b/fs/ntfs.c
> @@ -601,11 +601,10 @@ list_file (struct grub_ntfs_file *diro, char *pos,
> =A0 =A0 =A0 =A0 =A0 =A0(u32at (pos, 0x48) & ATTR_DIRECTORY) ? GRUB_FSHELP=
_DIR :
> =A0 =A0 =A0 =A0 =A0 =A0GRUB_FSHELP_REG;
>
> - =A0 =A0 =A0 =A0 fdiro =3D grub_malloc (sizeof (struct grub_ntfs_file));
> + =A0 =A0 =A0 =A0 fdiro =3D grub_malloc0 (sizeof (struct grub_ntfs_file))=
;
> =A0 =A0 =A0 =A0 =A0if (!fdiro)
> =A0 =A0 =A0 =A0 =A0 =A0return 0;
>
> - =A0 =A0 =A0 =A0 grub_memset (fdiro, 0, sizeof (*fdiro));
> =A0 =A0 =A0 =A0 =A0fdiro->data =3D diro->data;
> =A0 =A0 =A0 =A0 =A0fdiro->ino =3D u32at (pos, 0);
>
> @@ -791,12 +790,10 @@ grub_ntfs_mount (grub_disk_t disk)
> =A0 if (!disk)
> =A0 =A0 goto fail;
>
> - =A0data =3D (struct grub_ntfs_data *) grub_malloc (sizeof (*data));
> + =A0data =3D (struct grub_ntfs_data *) grub_malloc0 (sizeof (*data));
> =A0 if (!data)
> =A0 =A0 goto fail;
>
> - =A0grub_memset (data, 0, sizeof (*data));
> -
> =A0 data->disk =3D disk;
>
> =A0 /* Read the BPB. =A0*/
> diff --git a/include/grub/mm.h b/include/grub/mm.h
> index 4dd1363..413e439 100644
> --- a/include/grub/mm.h
> +++ b/include/grub/mm.h
> @@ -30,6 +30,7 @@
>
> =A0void grub_mm_init_region (void *addr, grub_size_t size);
> =A0void *EXPORT_FUNC(grub_malloc) (grub_size_t size);
> +void *EXPORT_FUNC(grub_malloc0) (grub_size_t size);
> =A0void EXPORT_FUNC(grub_free) (void *ptr);
> =A0void *EXPORT_FUNC(grub_realloc) (void *ptr, grub_size_t size);
> =A0void *EXPORT_FUNC(grub_memalign) (grub_size_t align, grub_size_t size)=
;
> @@ -45,6 +46,9 @@ void grub_mm_dump (unsigned lineno);
> =A0#define grub_malloc(size) =A0 =A0 =A0\
> =A0 grub_debug_malloc (__FILE__, __LINE__, size)
>
> +#define grub_malloc0(size) =A0 =A0 \
> + =A0grub_debug_malloc0 (__FILE__, __LINE__, size)
> +
> =A0#define grub_realloc(ptr,size) \
> =A0 grub_debug_realloc (__FILE__, __LINE__, ptr, size)
>
> @@ -56,6 +60,8 @@ void grub_mm_dump (unsigned lineno);
>
> =A0void *EXPORT_FUNC(grub_debug_malloc) (const char *file, int line,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0grub_size_t size);
> +void *EXPORT_FUNC(grub_debug_malloc0) (const char *file, int line,
> + =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0=
 =A0grub_size_t size);
> =A0void EXPORT_FUNC(grub_debug_free) (const char *file, int line, void *p=
tr);
> =A0void *EXPORT_FUNC(grub_debug_realloc) (const char *file, int line, voi=
d *ptr,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 grub_size_t size);
> diff --git a/kern/disk.c b/kern/disk.c
> index e167fb6..d1e3da3 100644
> --- a/kern/disk.c
> +++ b/kern/disk.c
> @@ -244,14 +244,10 @@ grub_disk_open (const char *name)
>
> =A0 grub_dprintf ("disk", "Opening `%s'...\n", name);
>
> - =A0disk =3D (grub_disk_t) grub_malloc (sizeof (*disk));
> + =A0disk =3D (grub_disk_t) grub_malloc0 (sizeof (*disk));
> =A0 if (! disk)
> =A0 =A0 return 0;
>
> - =A0disk->dev =3D 0;
> - =A0disk->read_hook =3D 0;
> - =A0disk->partition =3D 0;
> - =A0disk->data =3D 0;
> =A0 disk->name =3D grub_strdup (name);
> =A0 if (! disk->name)
> =A0 =A0 goto fail;
> diff --git a/kern/dl.c b/kern/dl.c
> index 122b6b9..ad6fc49 100644
> --- a/kern/dl.c
> +++ b/kern/dl.c
> @@ -535,16 +535,11 @@ grub_dl_load_core (void *addr, grub_size_t size)
> =A0 =A0 =A0 return 0;
> =A0 =A0 }
>
> - =A0mod =3D (grub_dl_t) grub_malloc (sizeof (*mod));
> + =A0mod =3D (grub_dl_t) grub_malloc0 (sizeof (*mod));
> =A0 if (! mod)
> =A0 =A0 return 0;
>
> - =A0mod->name =3D 0;
> =A0 mod->ref_count =3D 1;
> - =A0mod->dep =3D 0;
> - =A0mod->segment =3D 0;
> - =A0mod->init =3D 0;
> - =A0mod->fini =3D 0;
>
> =A0 grub_dprintf ("modules", "relocating to %p\n", mod);
> =A0 if (grub_dl_resolve_name (mod, e)
> diff --git a/kern/elf.c b/kern/elf.c
> index 2590552..a9f4649 100644
> --- a/kern/elf.c
> +++ b/kern/elf.c
> @@ -61,12 +61,11 @@ grub_elf_file (grub_file_t file)
> =A0{
> =A0 grub_elf_t elf;
>
> - =A0elf =3D grub_malloc (sizeof (*elf));
> + =A0elf =3D grub_malloc0 (sizeof (*elf));
> =A0 if (! elf)
> =A0 =A0 return 0;
>
> =A0 elf->file =3D file;
> - =A0elf->phdrs =3D 0;
>
> =A0 if (grub_file_seek (elf->file, 0) =3D=3D (grub_off_t) -1)
> =A0 =A0 goto fail;
> diff --git a/kern/env.c b/kern/env.c
> index e85627b..faca4c0 100644
> --- a/kern/env.c
> +++ b/kern/env.c
> @@ -80,11 +80,10 @@ grub_env_context_open (int export)
> =A0 struct grub_env_context *context;
> =A0 int i;
>
> - =A0context =3D grub_malloc (sizeof (*context));
> + =A0context =3D grub_malloc0 (sizeof (*context));
> =A0 if (! context)
> =A0 =A0 return grub_errno;
>
> - =A0grub_memset (context, 0, sizeof (*context));
> =A0 context->prev =3D current_context;
> =A0 current_context =3D context;
>
> @@ -204,12 +203,10 @@ grub_env_set (const char *name, const char *val)
> =A0 =A0 }
>
> =A0 /* The variable does not exist, so create a new one. =A0*/
> - =A0var =3D grub_malloc (sizeof (*var));
> + =A0var =3D grub_malloc0 (sizeof (*var));
> =A0 if (! var)
> =A0 =A0 return grub_errno;
>
> - =A0grub_memset (var, 0, sizeof (*var));
> -
> =A0 /* This is not necessary, because GRUB_ENV_VAR_LOCAL =3D=3D 0. But le=
ave
> =A0 =A0 =A0this for readability. =A0*/
> =A0 var->type =3D GRUB_ENV_VAR_LOCAL;
> @@ -379,12 +376,10 @@ grub_env_set_data_slot (const char *name, const voi=
d *ptr)
> =A0 =A0 }
>
> =A0 /* The variable does not exist, so create a new one. =A0*/
> - =A0var =3D grub_malloc (sizeof (*var));
> + =A0var =3D grub_malloc0 (sizeof (*var));
> =A0 if (! var)
> =A0 =A0 goto fail;
>
> - =A0grub_memset (var, 0, sizeof (*var));
> -
> =A0 var->type =3D GRUB_ENV_VAR_DATA;
> =A0 var->name =3D mangled_name;
> =A0 var->value =3D (char *) ptr;
> diff --git a/kern/file.c b/kern/file.c
> index 5d5e640..2d7d967 100644
> --- a/kern/file.c
> +++ b/kern/file.c
> @@ -75,14 +75,11 @@ grub_file_open (const char *name)
> =A0 if (! device)
> =A0 =A0 goto fail;
>
> - =A0file =3D (grub_file_t) grub_malloc (sizeof (*file));
> + =A0file =3D (grub_file_t) grub_malloc0 (sizeof (*file));
> =A0 if (! file)
> =A0 =A0 goto fail;
>
> =A0 file->device =3D device;
> - =A0file->offset =3D 0;
> - =A0file->data =3D 0;
> - =A0file->read_hook =3D 0;
>
> =A0 if (device->disk && file_name[0] !=3D '/')
> =A0 =A0 /* This is a block list. =A0*/
> diff --git a/kern/fs.c b/kern/fs.c
> index c8f4970..f17347e 100644
> --- a/kern/fs.c
> +++ b/kern/fs.c
> @@ -161,7 +161,7 @@ grub_fs_blocklist_open (grub_file_t file, const char =
*name)
> =A0 while (p);
>
> =A0 /* Allocate a block list. =A0*/
> - =A0blocks =3D grub_malloc (sizeof (struct grub_fs_block) * (num + 1));
> + =A0blocks =3D grub_malloc0 (sizeof (struct grub_fs_block) * (num + 1));
> =A0 if (! blocks)
> =A0 =A0 return 0;
>
> @@ -179,8 +179,6 @@ grub_fs_blocklist_open (grub_file_t file, const char =
*name)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0goto fail;
> =A0 =A0 =A0 =A0 =A0 =A0}
> =A0 =A0 =A0 =A0}
> - =A0 =A0 =A0else
> - =A0 =A0 =A0 blocks[i].offset =3D 0;
>
> =A0 =A0 =A0 p++;
> =A0 =A0 =A0 blocks[i].length =3D grub_strtoul (p, &p, 0);
> @@ -203,7 +201,6 @@ grub_fs_blocklist_open (grub_file_t file, const char =
*name)
> =A0 =A0 =A0 p++;
> =A0 =A0 }
>
> - =A0blocks[i].length =3D 0;
> =A0 file->data =3D blocks;
>
> =A0 return GRUB_ERR_NONE;
> diff --git a/kern/mm.c b/kern/mm.c
> index 9a0ae56..a07bd42 100644
> --- a/kern/mm.c
> +++ b/kern/mm.c
> @@ -68,6 +68,7 @@
>
> =A0#ifdef MM_DEBUG
> =A0# undef grub_malloc
> +# undef grub_malloc0
> =A0# undef grub_realloc
> =A0# undef grub_free
> =A0# undef grub_memalign
> @@ -348,6 +349,19 @@ grub_malloc (grub_size_t size)
> =A0 return grub_memalign (0, size);
> =A0}
>
> +/* Allocate SIZE bytes, clear them and return the pointer. =A0*/
> +void *
> +grub_malloc0 (grub_size_t size)
> +{
> + =A0void *ret;
> +
> + =A0ret =3D grub_memalign (0, size);
> + =A0if (ret)
> + =A0 =A0grub_memset (ret, 0, size);
> +
> + =A0return ret;
> +}
> +
> =A0/* Deallocate the pointer PTR. =A0*/
> =A0void
> =A0grub_free (void *ptr)
> @@ -522,6 +536,19 @@ grub_debug_malloc (const char *file, int line, grub_=
size_t size)
> =A0 return ptr;
> =A0}
>
> +void *
> +grub_debug_malloc0 (const char *file, int line, grub_size_t size)
> +{
> + =A0void *ptr;
> +
> + =A0if (grub_mm_debug)
> + =A0 =A0grub_printf ("%s:%d: malloc0 (0x%zx) =3D ", file, line, size);
> + =A0ptr =3D grub_malloc0 (size);
> + =A0if (grub_mm_debug)
> + =A0 =A0grub_printf ("%p\n", ptr);
> + =A0return ptr;
> +}
> +
> =A0void
> =A0grub_debug_free (const char *file, int line, void *ptr)
> =A0{
> diff --git a/loader/i386/multiboot.c b/loader/i386/multiboot.c
> index 8ce315e..7e9ac66 100644
> --- a/loader/i386/multiboot.c
> +++ b/loader/i386/multiboot.c
> @@ -456,13 +456,12 @@ grub_module =A0(int argc, char *argv[])
> =A0 =A0 }
> =A0 else
> =A0 =A0 {
> - =A0 =A0 =A0struct grub_mod_list *modlist =3D grub_malloc (sizeof (struc=
t grub_mod_list));
> + =A0 =A0 =A0struct grub_mod_list *modlist =3D grub_malloc0 (sizeof (stru=
ct grub_mod_list));
> =A0 =A0 =A0 if (! modlist)
> =A0 =A0 =A0 =A0goto fail;
> =A0 =A0 =A0 modlist->mod_start =3D (grub_uint32_t) module;
> =A0 =A0 =A0 modlist->mod_end =3D (grub_uint32_t) module + size;
> =A0 =A0 =A0 modlist->cmdline =3D (grub_uint32_t) cmdline;
> - =A0 =A0 =A0modlist->pad =3D 0;
> =A0 =A0 =A0 mbi->mods_count =3D 1;
> =A0 =A0 =A0 mbi->mods_addr =3D (grub_uint32_t) modlist;
> =A0 =A0 =A0 mbi->flags |=3D MULTIBOOT_INFO_MODS;
> diff --git a/loader/xnu.c b/loader/xnu.c
> index b2c6c05..0861b83 100644
> --- a/loader/xnu.c
> +++ b/loader/xnu.c
> @@ -278,7 +278,7 @@ grub_xnu_create_key (struct grub_xnu_devtree_key **pa=
rent, char *name)
> =A0 ret =3D grub_xnu_find_key (*parent, name);
> =A0 if (ret)
> =A0 =A0 return ret;
> - =A0ret =3D (struct grub_xnu_devtree_key *) grub_malloc (sizeof (*ret));
> + =A0ret =3D (struct grub_xnu_devtree_key *) grub_malloc0 (sizeof (*ret))=
;
> =A0 if (! ret)
> =A0 =A0 {
> =A0 =A0 =A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, "can't create key %s", na=
me);
> @@ -292,7 +292,6 @@ grub_xnu_create_key (struct grub_xnu_devtree_key **pa=
rent, char *name)
> =A0 =A0 =A0 return 0;
> =A0 =A0 }
> =A0 ret->datasize =3D -1;
> - =A0ret->first_child =3D 0;
> =A0 ret->next =3D *parent;
> =A0 *parent =3D ret;
> =A0 return ret;
> @@ -313,7 +312,7 @@ grub_xnu_create_value (struct grub_xnu_devtree_key **=
parent, char *name)
> =A0 =A0 =A0 ret->data =3D 0;
> =A0 =A0 =A0 return ret;
> =A0 =A0 }
> - =A0ret =3D (struct grub_xnu_devtree_key *) grub_malloc (sizeof (*ret));
> + =A0ret =3D (struct grub_xnu_devtree_key *) grub_malloc0 (sizeof (*ret))=
;
> =A0 if (! ret)
> =A0 =A0 {
> =A0 =A0 =A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, "can't create value %s", =
name);
> @@ -326,8 +325,6 @@ grub_xnu_create_value (struct grub_xnu_devtree_key **=
parent, char *name)
> =A0 =A0 =A0 grub_error (GRUB_ERR_OUT_OF_MEMORY, "can't create value %s", =
name);
> =A0 =A0 =A0 return 0;
> =A0 =A0 }
> - =A0ret->datasize =3D 0;
> - =A0ret->data =3D 0;
> =A0 ret->next =3D *parent;
> =A0 *parent =3D ret;
> =A0 return ret;
> diff --git a/normal/main.c b/normal/main.c
> index 7f6336e..878b947 100644
> --- a/normal/main.c
> +++ b/normal/main.c
> @@ -166,11 +166,9 @@ grub_normal_add_menu_entry (int argc, const char **a=
rgs,
> =A0 struct grub_menu_entry_class *classes_tail;
>
> =A0 /* Allocate dummy head node for class list. =A0*/
> - =A0classes_head =3D grub_malloc (sizeof (struct grub_menu_entry_class))=
;
> + =A0classes_head =3D grub_malloc0 (sizeof (struct grub_menu_entry_class)=
);
> =A0 if (! classes_head)
> =A0 =A0 return grub_errno;
> - =A0classes_head->name =3D 0;
> - =A0classes_head->next =3D 0;
> =A0 classes_tail =3D classes_head;
>
> =A0 menu =3D grub_env_get_data_slot ("menu");
> @@ -206,7 +204,7 @@ grub_normal_add_menu_entry (int argc, const char **ar=
gs,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0}
>
> =A0 =A0 =A0 =A0 =A0 =A0 =A0/* Create a new class and add it at the tail o=
f the list. =A0*/
> - =A0 =A0 =A0 =A0 =A0 =A0 new_class =3D grub_malloc (sizeof (struct grub_=
menu_entry_class));
> + =A0 =A0 =A0 =A0 =A0 =A0 new_class =3D grub_malloc0 (sizeof (struct grub=
_menu_entry_class));
> =A0 =A0 =A0 =A0 =A0 =A0 =A0if (! new_class)
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0{
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0grub_free (class_name);
> @@ -215,7 +213,6 @@ grub_normal_add_menu_entry (int argc, const char **ar=
gs,
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0}
> =A0 =A0 =A0 =A0 =A0 =A0 =A0/* Fill in the new class node. =A0*/
> =A0 =A0 =A0 =A0 =A0 =A0 =A0new_class->name =3D class_name;
> - =A0 =A0 =A0 =A0 =A0 =A0 new_class->next =3D 0;
> =A0 =A0 =A0 =A0 =A0 =A0 =A0/* Link the tail to it, and make it the new ta=
il. =A0*/
> =A0 =A0 =A0 =A0 =A0 =A0 =A0classes_tail->next =3D new_class;
> =A0 =A0 =A0 =A0 =A0 =A0 =A0classes_tail =3D new_class;
> @@ -267,7 +264,7 @@ grub_normal_add_menu_entry (int argc, const char **ar=
gs,
> =A0 while (*last)
> =A0 =A0 last =3D &(*last)->next;
>
> - =A0*last =3D grub_malloc (sizeof (**last));
> + =A0*last =3D grub_malloc0 (sizeof (**last));
> =A0 if (! *last)
> =A0 =A0 {
> =A0 =A0 =A0 free_menu_entry_classes (classes_head);
> @@ -278,7 +275,6 @@ grub_normal_add_menu_entry (int argc, const char **ar=
gs,
>
> =A0 (*last)->title =3D menutitle;
> =A0 (*last)->classes =3D classes_head;
> - =A0(*last)->next =3D 0;
> =A0 (*last)->sourcecode =3D menusourcecode;
>
> =A0 menu->size++;
> @@ -346,11 +342,9 @@ read_config_file (const char *config)
> =A0 newmenu =3D grub_env_get_data_slot ("menu");
> =A0 if (! newmenu)
> =A0 =A0 {
> - =A0 =A0 =A0newmenu =3D grub_malloc (sizeof (*newmenu));
> + =A0 =A0 =A0newmenu =3D grub_malloc0 (sizeof (*newmenu));
> =A0 =A0 =A0 if (! newmenu)
> =A0 =A0 =A0 =A0return 0;
> - =A0 =A0 =A0newmenu->size =3D 0;
> - =A0 =A0 =A0newmenu->entry_list =3D 0;
>
> =A0 =A0 =A0 grub_env_set_data_slot ("menu", newmenu);
> =A0 =A0 }
> diff --git a/normal/menu_entry.c b/normal/menu_entry.c
> index 86e581e..86cad0a 100644
> --- a/normal/menu_entry.c
> +++ b/normal/menu_entry.c
> @@ -416,18 +416,11 @@ make_screen (grub_menu_entry_t entry)
> =A0 struct screen *screen;
>
> =A0 /* Initialize the screen. =A0*/
> - =A0screen =3D grub_malloc (sizeof (*screen));
> + =A0screen =3D grub_malloc0 (sizeof (*screen));
> =A0 if (! screen)
> =A0 =A0 return 0;
>
> =A0 screen->num_lines =3D 1;
> - =A0screen->column =3D 0;
> - =A0screen->real_column =3D 0;
> - =A0screen->line =3D 0;
> - =A0screen->x =3D 0;
> - =A0screen->y =3D 0;
> - =A0screen->killed_text =3D 0;
> - =A0screen->completion_shown =3D 0;
> =A0 screen->lines =3D grub_malloc (sizeof (struct line));
> =A0 if (! screen->lines)
> =A0 =A0 goto fail;
> diff --git a/partmap/sun.c b/partmap/sun.c
> index 6094777..e442ff7 100644
> --- a/partmap/sun.c
> +++ b/partmap/sun.c
> @@ -95,12 +95,10 @@ sun_partition_map_iterate (grub_disk_t disk,
> =A0 raw =3D *disk;
> =A0 raw.partition =3D 0;
>
> - =A0p =3D (grub_partition_t) grub_malloc (sizeof (struct grub_partition)=
);
> + =A0p =3D (grub_partition_t) grub_malloc0 (sizeof (struct grub_partition=
));
> =A0 if (! p)
> =A0 =A0 return grub_errno;
>
> - =A0p->offset =3D 0;
> - =A0p->data =3D 0;
> =A0 p->partmap =3D &grub_sun_partition_map;
> =A0 if (grub_disk_read (&raw, 0, 0, sizeof (struct grub_sun_block),
> =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0&block) =3D=3D GRUB_ERR_NONE)
> diff --git a/script/sh/lexer.c b/script/sh/lexer.c
> index 17f18e2..cbc33d7 100644
> --- a/script/sh/lexer.c
> +++ b/script/sh/lexer.c
> @@ -49,22 +49,13 @@ grub_script_lexer_init (char *script, grub_reader_get=
line_t getline)
> =A0{
> =A0 struct grub_lexer_param *param;
>
> - =A0param =3D grub_malloc (sizeof (*param));
> + =A0param =3D grub_malloc0 (sizeof (*param));
> =A0 if (! param)
> =A0 =A0 return 0;
>
> =A0 param->state =3D GRUB_PARSER_STATE_TEXT;
> =A0 param->getline =3D getline;
> - =A0param->refs =3D 0;
> - =A0param->done =3D 0;
> - =A0param->newscript =3D 0;
> =A0 param->script =3D script;
> - =A0param->record =3D 0;
> - =A0param->recording =3D 0;
> - =A0param->recordpos =3D 0;
> - =A0param->recordlen =3D 0;
> - =A0param->tokenonhold =3D 0;
> - =A0param->was_newline =3D 0;
>
> =A0 return param;
> =A0}
> diff --git a/script/sh/script.c b/script/sh/script.c
> index 89fa947..3019cd7 100644
> --- a/script/sh/script.c
> +++ b/script/sh/script.c
> @@ -304,15 +304,10 @@ grub_script_parse (char *script, grub_reader_getlin=
e_t getline)
> =A0 if (! parsed)
> =A0 =A0 return 0;
>
> - =A0parsestate =3D grub_malloc (sizeof (*parsestate));
> + =A0parsestate =3D grub_malloc0 (sizeof (*parsestate));
> =A0 if (! parsestate)
> =A0 =A0 return 0;
>
> - =A0parsestate->err =3D 0;
> - =A0parsestate->func_mem =3D 0;
> - =A0parsestate->memused =3D 0;
> - =A0parsestate->parsed =3D 0;
> -
> =A0 /* Initialize the lexer. =A0*/
> =A0 lexstate =3D grub_script_lexer_init (script, getline);
> =A0 if (! lexstate)
> diff --git a/util/misc.c b/util/misc.c
> index f615a42..19a4244 100644
> --- a/util/misc.c
> +++ b/util/misc.c
> @@ -257,6 +257,16 @@ grub_malloc (grub_size_t size)
> =A0 return xmalloc (size);
> =A0}
>
> +void *
> +grub_malloc0 (grub_size_t size)
> +{
> + =A0void *ret;
> +
> + =A0ret =3D xmalloc (size);
> + =A0memset (ret, 0, size);
> + =A0return ret;
> +}
> +
> =A0void
> =A0grub_free (void *ptr)
> =A0{
> diff --git a/video/bitmap.c b/video/bitmap.c
> index d399fd7..009d3e4 100644
> --- a/video/bitmap.c
> +++ b/video/bitmap.c
> @@ -137,7 +137,7 @@ grub_video_bitmap_create (struct grub_video_bitmap **=
bitmap,
> =A0 /* Calculate size needed for the data. =A0*/
> =A0 size =3D (width * mode_info->bytes_per_pixel) * height;
>
> - =A0(*bitmap)->data =3D grub_malloc (size);
> + =A0(*bitmap)->data =3D grub_malloc0 (size);
> =A0 if (! (*bitmap)->data)
> =A0 =A0 {
> =A0 =A0 =A0 grub_free (*bitmap);
> @@ -146,9 +146,6 @@ grub_video_bitmap_create (struct grub_video_bitmap **=
bitmap,
> =A0 =A0 =A0 return grub_errno;
> =A0 =A0 }
>
> - =A0/* Clear bitmap. =A0*/
> - =A0grub_memset ((*bitmap)->data, 0, size);
> -
> =A0 return GRUB_ERR_NONE;
> =A0}
>
> diff --git a/video/readers/jpeg.c b/video/readers/jpeg.c
> index b64bf3f..076f6fd 100644
> --- a/video/readers/jpeg.c
> +++ b/video/readers/jpeg.c
> @@ -667,12 +667,11 @@ grub_video_reader_jpeg (struct grub_video_bitmap **=
bitmap,
> =A0 if (!file)
> =A0 =A0 return grub_errno;
>
> - =A0data =3D grub_malloc (sizeof (*data));
> + =A0data =3D grub_malloc0 (sizeof (*data));
> =A0 if (data !=3D NULL)
> =A0 =A0 {
> =A0 =A0 =A0 int i;
>
> - =A0 =A0 =A0grub_memset (data, 0, sizeof (*data));
> =A0 =A0 =A0 data->file =3D file;
> =A0 =A0 =A0 data->bitmap =3D bitmap;
> =A0 =A0 =A0 grub_jpeg_decode_jpeg (data);
> diff --git a/video/readers/png.c b/video/readers/png.c
> index 733fa73..3ae8fb2 100644
> --- a/video/readers/png.c
> +++ b/video/readers/png.c
> @@ -543,11 +543,10 @@ grub_png_output_byte (struct grub_png_data *data, g=
rub_uint8_t n)
>
> =A0 =A0 =A0 if (data->first_line)
> =A0 =A0 =A0 =A0{
> - =A0 =A0 =A0 =A0 blank_line =3D grub_malloc (row_bytes);
> + =A0 =A0 =A0 =A0 blank_line =3D grub_malloc0 (row_bytes);
> =A0 =A0 =A0 =A0 =A0if (blank_line =3D=3D NULL)
> =A0 =A0 =A0 =A0 =A0 =A0return grub_errno;
>
> - =A0 =A0 =A0 =A0 grub_memset (blank_line, 0, row_bytes);
> =A0 =A0 =A0 =A0 =A0up =3D blank_line;
> =A0 =A0 =A0 =A0}
> =A0 =A0 =A0 else
> @@ -843,10 +842,9 @@ grub_video_reader_png (struct grub_video_bitmap **bi=
tmap,
> =A0 if (!file)
> =A0 =A0 return grub_errno;
>
> - =A0data =3D grub_malloc (sizeof (*data));
> + =A0data =3D grub_malloc0 (sizeof (*data));
> =A0 if (data !=3D NULL)
> =A0 =A0 {
> - =A0 =A0 =A0grub_memset (data, 0, sizeof (*data));
> =A0 =A0 =A0 data->file =3D file;
> =A0 =A0 =A0 data->bitmap =3D bitmap;
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


