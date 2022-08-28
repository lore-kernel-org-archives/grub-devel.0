Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oSOz5-0007YK-Hz
	for mharc-grub-devel@gnu.org; Sun, 28 Aug 2022 16:34:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53398)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oSOz3-0007YB-GN
 for grub-devel@gnu.org; Sun, 28 Aug 2022 16:34:18 -0400
Received: from mail-oi1-x22a.google.com ([2607:f8b0:4864:20::22a]:43984)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oSOz0-0002vm-5x
 for grub-devel@gnu.org; Sun, 28 Aug 2022 16:34:17 -0400
Received: by mail-oi1-x22a.google.com with SMTP id w196so8327765oiw.10
 for <grub-devel@gnu.org>; Sun, 28 Aug 2022 13:34:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=Nx4MGrvYZlwdTlMEQtUxuG7hBa9WCdmW/Tg8spuPkXA=;
 b=RytrZ86Vqm8bCRMmi8n4Lrd4QseIbc6ogmFuP9m4o4Mt+T9BmG4nUMn3Nr6weAqpoa
 TELdD74Odj2eauzVNJeosjPYPQeBK3ZDzAZveINSpW5+pMz+ZjTFQ/qswDvSR4vXMDGK
 OWHIt8EEW0Alg2y68PqvuhT5T4030icQfgOU6NHXE7f6l9Y1W1p2GituEV6F2/MyjAry
 kO0UUOm9ot7N/nViiruiK+0ZnDWYHYB16SSufdHHm7ZTwSreM8paUPA4yHy6CocrlsEj
 jXaDT/9sxsnez+QeXKKIBb4gTgML0QVja4107S7e9IXegb9aZhKNm+hCOlPLvXLdAUbj
 /VDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=Nx4MGrvYZlwdTlMEQtUxuG7hBa9WCdmW/Tg8spuPkXA=;
 b=qrCMUVZlqt+JwEl/jNPWE4s+uDDjdKGAYtukc9/mupHIpyk5no0JiHZsxAL7Q1fw+9
 J09Uvg7Tc28zUbTxtZrYUMBlB5az9OZCG1zZZarGxTVF5/O3sPK5oqVWab367smzO5EW
 Au2jmflipOq0F4Hxuk7eM1RUbwrl2UIRlZ2LiQcOANsOXkW/qkihLPFLYAPiJduwkp2e
 COqoytN0ylUGcuuHcx/sUtIO79f4qlOfjyXISQhdtNJLL3cXpbwNy793460ZPPLCfWI1
 HVWF41qJl5ZAQzEvRaBVgahR29hSKDQrts+ey9fnoyNFFl2gcH3PbHlUgBJriB9vrW5G
 mGtg==
X-Gm-Message-State: ACgBeo1FJ4Ql+xFapiY+Vvkq/vUuxL9cA17w9XlkRvopwdQbdoKtDCBr
 9npIzFQMzBzRidVOVow2s5ly2Q==
X-Google-Smtp-Source: AA6agR7oFcDH52p5/imF/dDBTZ7Ck8r4gUn4dPpeLjjNYdU39nQX0wja1QKwmdb4d1lV2ItNvzzjzg==
X-Received: by 2002:a05:6808:495:b0:343:4df9:2596 with SMTP id
 z21-20020a056808049500b003434df92596mr5814440oid.279.1661718852086; 
 Sun, 28 Aug 2022 13:34:12 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 t10-20020a9d774a000000b006373175cde0sm4500265otl.44.2022.08.28.13.34.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 28 Aug 2022 13:34:11 -0700 (PDT)
Date: Sun, 28 Aug 2022 15:34:08 -0500
From: Glenn Washburn <development@efficientek.com>
To: Renaud =?UTF-8?B?TcOpdHJpY2g=?= <rmetrich@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH v3 2/2] efi: new 'connectefi' command
Message-ID: <20220828153408.6c6a11cc@crass-HP-ZBook-15-G2>
In-Reply-To: <20220215130522.88835-3-rmetrich@redhat.com>
References: <20220215130522.88835-1-rmetrich@redhat.com>
 <20220215130522.88835-3-rmetrich@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::22a;
 envelope-from=development@efficientek.com; helo=mail-oi1-x22a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 28 Aug 2022 20:34:18 -0000

On Tue, 15 Feb 2022 14:05:22 +0100
Renaud M=C3=A9trich <rmetrich@redhat.com> wrote:

> When efi.quickboot is enabled on VMWare (which is the default for
> hardware release 16 and later), it may happen that not all EFI devices
> are connected. Due to this, browsing the devices in make_devices() just
> fails to find devices, in particular disks or partitions for a given
> disk.
> This typically happens when network booting, then trying to chainload to
> local disk (this is used in deployment tools such as Red Hat Satellite),
> which is done through using the following grub.cfg snippet:
> -------- 8< ---------------- 8< ---------------- 8< --------
> unset prefix
> search --file --set=3Dprefix /EFI/redhat/grubx64.efi
> if [ -n "$prefix" ]; then
>   chainloader ($prefix)/EFI/redhat/grubx64/efi
> ...
> -------- 8< ---------------- 8< ---------------- 8< --------
>=20
> With efi.quickboot, none of the devices are connected, causing "search"
> to fail. Sometimes devices are connected but not the partition of the
> disk matching $prefix, causing partition to not be found by
> "chainloader".
>=20
> This patch introduces a new "connectefi pciroot|scsi" command which
> recursively connects all EFI devices starting from a given controller
> type:
> - if 'pciroot' is specified, recursion is performed for all PCI root
>   handles
> - if 'scsi' is specified, recursion is performed for all SCSI I/O
>   handles (recommended usage to avoid connecting unwanted handles which
>   may impact Grub performances)
>=20
> Typical grub.cfg snippet would then be:
> -------- 8< ---------------- 8< ---------------- 8< --------
> connectefi scsi
> unset prefix
> search --file --set=3Dprefix /EFI/redhat/grubx64.efi
> if [ -n "$prefix" ]; then
>   chainloader ($prefix)/EFI/redhat/grubx64/efi
> ...
> -------- 8< ---------------- 8< ---------------- 8< --------
>=20
> The code is easily extensible to handle other arguments in the future if
> needed.
>=20
> Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>
> ---
>  NEWS                                |   2 +-
>  grub-core/Makefile.core.def         |   6 +
>  grub-core/commands/efi/connectefi.c | 205 ++++++++++++++++++++++++++++
>  grub-core/commands/efi/lsefi.c      |   1 +
>  grub-core/disk/efi/efidisk.c        |  13 ++
>  grub-core/kern/efi/efi.c            |  13 ++
>  include/grub/efi/disk.h             |   2 +
>  include/grub/efi/efi.h              |   5 +
>  8 files changed, 246 insertions(+), 1 deletion(-)
>  create mode 100644 grub-core/commands/efi/connectefi.c
>=20
> diff --git a/NEWS b/NEWS
> index 73b8492bc..d7c1d23ae 100644
> --- a/NEWS
> +++ b/NEWS
> @@ -98,7 +98,7 @@ New in 2.02:
>    * Prefer pmtimer for TSC calibration.
> =20
>  * New/improved platform support:
> -  * New `efifwsetup' and `lsefi' commands on EFI platforms.
> +  * New `efifwsetup', `lsefi' and `connectefi` commands on EFI platforms.
>    * New `cmosdump' and `cmosset' commands on platforms with CMOS support.
>    * New command `pcidump' for PCI platforms.
>    * Improve opcode parsing in ACPI halt implementation.
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 8022e1c0a..196231be9 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -808,6 +808,12 @@ module =3D {
>    enable =3D efi;
>  };
> =20
> +module =3D {
> +  name =3D connectefi;
> +  common =3D commands/efi/connectefi.c;

I think this is better named as eficonnect.

> +  enable =3D efi;
> +};
> +
>  module =3D {
>    name =3D blocklist;
>    common =3D commands/blocklist.c;
> diff --git a/grub-core/commands/efi/connectefi.c b/grub-core/commands/efi=
/connectefi.c
> new file mode 100644
> index 000000000..8ab75bd51
> --- /dev/null
> +++ b/grub-core/commands/efi/connectefi.c
> @@ -0,0 +1,205 @@
> +/*
> + *  GRUB  --  GRand Unified Bootloader
> + *  Copyright (C) 2022  Free Software Foundation, Inc.
> + *
> + *  GRUB is free software: you can redistribute it and/or modify
> + *  it under the terms of the GNU General Public License as published by
> + *  the Free Software Foundation, either version 3 of the License, or
> + *  (at your option) any later version.
> + *
> + *  GRUB is distributed in the hope that it will be useful,
> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> + *  GNU General Public License for more details.
> + *
> + *  You should have received a copy of the GNU General Public License
> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> + */
> +#include <grub/types.h>
> +#include <grub/mm.h>
> +#include <grub/misc.h>
> +#include <grub/efi/api.h>
> +#include <grub/efi/pci.h>
> +#include <grub/efi/efi.h>
> +#include <grub/command.h>
> +#include <grub/err.h>
> +#include <grub/i18n.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +typedef struct handle_list
> +{
> +  grub_efi_handle_t handle;
> +  struct handle_list *next;
> +} handle_list_t;

Why not use GRUB's existing list code? Its for a doubly linked list,
but I think the wasted memory will be small enough to not be a concern.
On the other hand, I'm not sure it buys much code reduction.

> +
> +static handle_list_t *already_handled =3D NULL;
> +
> +static grub_err_t
> +add_handle (grub_efi_handle_t handle)
> +{
> +  handle_list_t *e;
> +  e =3D grub_malloc (sizeof (*e));
> +  if (! e)
> +    return grub_errno;
> +  e->handle =3D handle;
> +  e->next =3D already_handled;
> +  already_handled =3D e;
> +  return GRUB_ERR_NONE;
> +}
> +
> +static int
> +is_in_list (grub_efi_handle_t handle)
> +{
> +  handle_list_t *e;
> +  for (e =3D already_handled; e !=3D NULL; e =3D e->next)
> +    if (e->handle =3D=3D handle)
> +      return 1;
> +  return 0;
> +}
> +
> +static void
> +free_handle_list (void)
> +{
> +  handle_list_t *e;
> +  while ((e =3D already_handled) !=3D NULL)
> +    {
> +      already_handled =3D already_handled->next;
> +      grub_free (e);
> +    }
> +}
> +
> +typedef enum searched_item_flag
> +{
> +  SEARCHED_ITEM_FLAG_LOOP =3D 1,
> +  SEARCHED_ITEM_FLAG_RECURSIVE =3D 2
> +} searched_item_flags;
> +
> +typedef struct searched_item
> +{
> +  grub_efi_guid_t guid;
> +  const char *name;
> +  searched_item_flags flags;
> +} searched_items;
> +
> +static grub_err_t
> +grub_cmd_connectefi (grub_command_t cmd __attribute__ ((unused)),
> +		     int argc, char **args)
> +{
> +  unsigned s;
> +  searched_items pciroot_items[] =3D
> +    {
> +      { GRUB_EFI_PCI_ROOT_IO_GUID, "PCI root", SEARCHED_ITEM_FLAG_RECURS=
IVE }
> +    };
> +  searched_items scsi_items[] =3D
> +    {
> +      { GRUB_EFI_PCI_ROOT_IO_GUID, "PCI root", 0 },
> +      { GRUB_EFI_PCI_IO_GUID, "PCI", SEARCHED_ITEM_FLAG_LOOP },
> +      { GRUB_EFI_SCSI_IO_PROTOCOL_GUID, "SCSI I/O", SEARCHED_ITEM_FLAG_R=
ECURSIVE }
> +    };
> +  searched_items *items =3D NULL;
> +  unsigned nitems =3D 0;
> +  grub_err_t grub_err =3D GRUB_ERR_NONE;
> +  unsigned total_connected =3D 0;
> +
> +  if (argc !=3D 1)
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("one argument expected"=
));
> +

I think it would be nice to support "all", which recursively connects
all handles. Its been discussed here how that can be problematic.
However, perhaps we should allow it, if its something requested by the
user explicitly.

> +  if (grub_strcmp(args[0], N_("pciroot")) =3D=3D 0)

Do we really want to internationalize this? Would other languages really
want to have something different?

Glenn

> +    {
> +      items =3D pciroot_items;
> +      nitems =3D ARRAY_SIZE (pciroot_items);
> +    }
> +  else if (grub_strcmp(args[0], N_("scsi")) =3D=3D 0)
> +    {
> +      items =3D scsi_items;
> +      nitems =3D ARRAY_SIZE (scsi_items);
> +    }
> +  else
> +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +		       N_("unexpected argument `%s'"), args[0]);
> +
> +  for (s =3D 0; s < nitems; s++)
> +    {
> +      grub_efi_handle_t *handles;
> +      grub_efi_uintn_t num_handles;
> +      unsigned i, connected =3D 0, loop =3D 0;
> +
> +loop:
> +      loop++;
> +      grub_dprintf ("efi", "step '%s' loop %d:\n", items[s].name, loop);
> +
> +      handles =3D grub_efi_locate_handle (GRUB_EFI_BY_PROTOCOL,
> +					&items[s].guid, 0, &num_handles);
> +
> +      if (!handles)
> +	continue;
> +
> +      for (i =3D 0; i < num_handles; i++)
> +	{
> +	  grub_efi_handle_t handle =3D handles[i];
> +	  grub_efi_status_t status;
> +	  unsigned j;
> +
> +	  /* Skip already handled handles  */
> +	  if (is_in_list (handle))
> +	    {
> +	      grub_dprintf ("efi", "  handle %p: already processed\n",
> +				   handle);
> +	      continue;
> +	    }
> +
> +	  status =3D grub_efi_connect_controller(handle, NULL, NULL,
> +			items[s].flags & SEARCHED_ITEM_FLAG_RECURSIVE ? 1 : 0);
> +	  if (status =3D=3D GRUB_EFI_SUCCESS)
> +	    {
> +	      connected++;
> +	      total_connected++;
> +	      grub_dprintf ("efi", "  handle %p: connected\n", handle);
> +	    }
> +	  else
> +	    grub_dprintf ("efi", "  handle %p: failed to connect (%d)\n",
> +				 handle, (grub_efi_int8_t) status);
> +
> +	  if ((grub_err =3D add_handle (handle)) !=3D GRUB_ERR_NONE)
> +	    break; /* fatal  */
> +	}
> +
> +      grub_free (handles);
> +      if (grub_err !=3D GRUB_ERR_NONE)
> +	break; /* fatal  */
> +
> +      if (items[s].flags & SEARCHED_ITEM_FLAG_LOOP && connected)
> +	{
> +	  connected =3D 0;
> +	  goto loop;
> +	}
> +
> +      free_handle_list ();
> +    }
> +
> +  free_handle_list ();
> +
> +  if (total_connected)
> +    grub_efidisk_reenumerate_disks ();
> +
> +  return grub_err;
> +}
> +
> +static grub_command_t cmd;
> +
> +GRUB_MOD_INIT(connectefi)
> +{
> +  cmd =3D grub_register_command ("connectefi", grub_cmd_connectefi,
> +			       N_("pciroot|scsi"),
> +			       N_("Connect EFI handles."
> +				  " If 'pciroot' is specified, connect PCI"
> +				  " root EFI handles recursively."
> +				  " If 'scsi' is specified, connect SCSI"
> +				  " I/O EFI handles recursively."));
> +}
> +
> +GRUB_MOD_FINI(connectefi)
> +{
> +  grub_unregister_command (cmd);
> +}
> diff --git a/grub-core/commands/efi/lsefi.c b/grub-core/commands/efi/lsef=
i.c
> index b1f2d4695..7a35bd4f9 100644
> --- a/grub-core/commands/efi/lsefi.c
> +++ b/grub-core/commands/efi/lsefi.c
> @@ -19,6 +19,7 @@
>  #include <grub/mm.h>
>  #include <grub/misc.h>
>  #include <grub/efi/api.h>
> +#include <grub/efi/disk.h>
>  #include <grub/efi/edid.h>
>  #include <grub/efi/pci.h>
>  #include <grub/efi/efi.h>
> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
> index f077b5f55..eb0de5625 100644
> --- a/grub-core/disk/efi/efidisk.c
> +++ b/grub-core/disk/efi/efidisk.c
> @@ -396,6 +396,19 @@ enumerate_disks (void)
>    free_devices (devices);
>  }
> =20
> +void
> +grub_efidisk_reenumerate_disks (void)
> +{
> +  free_devices (fd_devices);
> +  free_devices (hd_devices);
> +  free_devices (cd_devices);
> +  fd_devices =3D 0;
> +  hd_devices =3D 0;
> +  cd_devices =3D 0;
> +
> +  enumerate_disks ();
> +}
> +
>  static int
>  grub_efidisk_iterate (grub_disk_dev_iterate_hook_t hook, void *hook_data,
>  		      grub_disk_pull_t pull)
> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> index 18858c327..bdfff3dd0 100644
> --- a/grub-core/kern/efi/efi.c
> +++ b/grub-core/kern/efi/efi.c
> @@ -95,6 +95,19 @@ grub_efi_locate_handle (grub_efi_locate_search_type_t =
search_type,
>    return buffer;
>  }
> =20
> +grub_efi_status_t
> +grub_efi_connect_controller (grub_efi_handle_t controller_handle,
> +			     grub_efi_handle_t *driver_image_handle,
> +			     grub_efi_device_path_protocol_t *remaining_device_path,
> +			     grub_efi_boolean_t recursive)
> +{
> +  grub_efi_boot_services_t *b;
> +
> +  b =3D grub_efi_system_table->boot_services;
> +  return efi_call_4 (b->connect_controller, controller_handle,
> +		     driver_image_handle, remaining_device_path, recursive);
> +}
> +
>  void *
>  grub_efi_open_protocol (grub_efi_handle_t handle,
>  			grub_efi_guid_t *protocol,
> diff --git a/include/grub/efi/disk.h b/include/grub/efi/disk.h
> index 254475c84..6845c2f1f 100644
> --- a/include/grub/efi/disk.h
> +++ b/include/grub/efi/disk.h
> @@ -27,6 +27,8 @@ grub_efi_handle_t
>  EXPORT_FUNC(grub_efidisk_get_device_handle) (grub_disk_t disk);
>  char *EXPORT_FUNC(grub_efidisk_get_device_name) (grub_efi_handle_t *hand=
le);
> =20
> +void EXPORT_FUNC(grub_efidisk_reenumerate_disks) (void);
> +
>  void grub_efidisk_init (void);
>  void grub_efidisk_fini (void);
> =20
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index fc723962d..62dbd9788 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -32,6 +32,11 @@ EXPORT_FUNC(grub_efi_locate_handle) (grub_efi_locate_s=
earch_type_t search_type,
>  				     grub_efi_guid_t *protocol,
>  				     void *search_key,
>  				     grub_efi_uintn_t *num_handles);
> +grub_efi_status_t
> +EXPORT_FUNC(grub_efi_connect_controller) (grub_efi_handle_t controller_h=
andle,
> +					  grub_efi_handle_t *driver_image_handle,
> +					  grub_efi_device_path_protocol_t *remaining_device_path,
> +					  grub_efi_boolean_t recursive);
>  void *EXPORT_FUNC(grub_efi_open_protocol) (grub_efi_handle_t handle,
>  					   grub_efi_guid_t *protocol,
>  					   grub_efi_uint32_t attributes);

