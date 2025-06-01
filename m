Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D3E55C54FB3
	for <grub-devel@archiver.kernel.org>; Sun,  1 Jun 2025 16:23:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uLlST-0007t7-8I; Sun, 01 Jun 2025 12:22:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uLlSR-0007sx-HY
 for grub-devel@gnu.org; Sun, 01 Jun 2025 12:22:47 -0400
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uLlSN-0001Oj-B2
 for grub-devel@gnu.org; Sun, 01 Jun 2025 12:22:47 -0400
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-6045a3a2c5eso4985684a12.2
 for <grub-devel@gnu.org>; Sun, 01 Jun 2025 09:22:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748794961; x=1749399761; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=Ybgyk/gaIqzeoXU6hWf5pURSsOr28AUNASmMw55sLQo=;
 b=SomBrkllwRlovfWPlx7tV1aUDCmcCRB1eXg9wYZx7Naf1po3/pVybMOXQy5PrCkmpi
 0hLaBi8ww4xNFVfZyS2MWYV4oZACXJdlo7TVJvzmRSb2ust9KdFPQTnybKHmtIIdtG/w
 zNlD87GF8POcrzOKbyFfwAHhAKI1CHJQRjmghv614Su+agzPYWLqmk3aHmcULHpeO6C0
 Na9Lg8DWYfsYN+Ypg8CIO3TDNS4ToDTs+dUw37KNHh5IoRSG/2aVuS1GPWK8ucYuLEqD
 lyT2SEKCm2H+fARVbYnrkx0pyDBT5k5Xiw9GEd+ViqYjCJ6iseTxtHOuwNEVh2fXo+sQ
 rC6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748794961; x=1749399761;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Ybgyk/gaIqzeoXU6hWf5pURSsOr28AUNASmMw55sLQo=;
 b=LdmjxzZbqwMAHwfoBqFy7Zsd2czojcbQVPfuB76WH0w+kwJ8aGjkePMcwanoccyGWl
 IMYavJr+S34ORYdqvgNDtjZ6aVxjcTOHnLYdlxYYnZxUJypS7VZ8+RdFmsjm5vtfWd3q
 9hWslQ4lAcsW2PybnLVIgV/w2LjYw79CO7R6QUdTrWts6SsghBjLSh3Bvmr3cP5MZau3
 BmsKfRO5qGi0FTAShC+AwUDS6XDH5hcA7olEpQ0A4/rUMSXLT9DBsKFVO80VXeOTY3ty
 ppw1MTEpFEhBoX65vxv6cegUs7Jq6Omnu2ECUUg39g/a8buQP7QMr96Dva3c/5GilaZd
 eu1w==
X-Gm-Message-State: AOJu0Ywkpt5dgXaSY/HWjg2uhXuxbSFxk2b2oIHDLQLQUchOifO2dJ5k
 O3lsoPECXEXWgkYdmtUuCzQFLiSz6mI3FaKXbOGM71sjYgR6Xq13oCzOUiEDCP9kGjKzNFnioy7
 GzdWTSBE8tIE2129BDl3VAv+UmJF14hAJ7pim
X-Gm-Gg: ASbGncsOehU/LW6PW/bJXuCz5cnFqa/9M8xfa0jr7m+XqRobtK5AOxvzcIMId0LioaU
 nXwUV8z9C8Af1EK8ecrpBKLlsUh1mMzNRtZUEWwQo0xogD8/RS0pu5Fw0DJFWNV7/PnyC/h99Dq
 4A083blbvemhRlzSb1wUnl2Q4H7ju+2KhBeY0=
X-Google-Smtp-Source: AGHT+IEQSmwVEQSELGm7s9GmzrShLa8h0RoFxk2qE5zJWx12I21BN1jdjZy4StAagL9hQXE0exYOvYKW7LaPDm9FXJY=
X-Received: by 2002:a17:906:c14e:b0:ad9:401b:84e2 with SMTP id
 a640c23a62f3a-adb494d651fmr510727566b.39.1748794960550; Sun, 01 Jun 2025
 09:22:40 -0700 (PDT)
MIME-Version: 1.0
References: <20250319124757.1805528-1-rmetrich@redhat.com>
 <20250319124757.1805528-2-rmetrich@redhat.com>
 <CA+04=DbrjWaXSfajdy6_gPbCcKyWn0qh_9qgm6Yvre-3B_020g@mail.gmail.com>
 <1ac22f79-2f18-4cf0-a4ed-99bdf45c265f@redhat.com>
In-Reply-To: <1ac22f79-2f18-4cf0-a4ed-99bdf45c265f@redhat.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sun, 1 Jun 2025 11:22:28 -0500
X-Gm-Features: AX0GCFsuCo0EFGQDyQtwYr86N9Py82iCDUlgz4W663ApIVwMnt7F3gkbMhlsn3I
Message-ID: <CA+04=DZ+Yzz7AHm2MNxWC9OgZrv=bW+hB1jQgwhDyMqw0kk5Tg@mail.gmail.com>
Subject: Re: [PATCH v6 2/2] efi: new 'connectefi' command
To: =?UTF-8?Q?Renaud_M=C3=A9trich?= <rmetrich@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl
Received-SPF: pass client-ip=2a00:1450:4864:20::532;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x532.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2756881162984339613=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2756881162984339613==
Content-Type: multipart/alternative; boundary="00000000000068a1490636850eb4"

--00000000000068a1490636850eb4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for explaining.  I would suggest adding some maximum number of
iterations to prevent an infinite loop if perhaps the EFI is misbehaving
inside the "loop:" section.  Not sure the right limit, but there must be
some maximum allowed assuming worst case conditions or maximum allow based
on protocols.


Thanks,
Andrew

On Sat, May 31, 2025 at 4:32=E2=80=AFAM Renaud M=C3=A9trich <rmetrich@redha=
t.com> wrote:

> Hi Andrew,
>
> Sorry I missed your email.
>
> IMHO the "goto" is useful here to be able to loop again at same "s"
> level: we actually want to redo the operation without going one step
> further.
>
> Let me explain with an example.
>
> We want to connect PCIROOT, then PCI level, then SCSI I/O level.
>
> There is only one PCIROOT, then you can have multiple levels of PCI.
>
> Whenever you enable a PCI handle, you may have new PCI handles showing
> up, so you want to enable them through listing all the handles again and
> processing them.
>
> Only once we didn't enable some new PCI handle in the current loop, we
> are ready to enable the next level, which is SCSI I/O devices.
>
> For these devices, however, all we do is let the UEFI function enable
> them recursively.
>
> If we were letting the UEFI function enable recursively the PCI devices,
> then almost everything would be enabled and this could potentially take
> a long time.
>
> Renaud.
>
> Le 3/20/25 =C3=A0 1:28 AM, Andrew Hamilton a =C3=A9crit :
> > Hello,
> >
> > I just had one question about the use of the 'goto' and the 'loop'
> > label in the below code... see my question below the 'loop' label.
> > Let me know if I just misunderstand or am wrong.
> >
> > Thank you!
> > Andrew
> >
> > On Wed, Mar 19, 2025 at 7:53=E2=80=AFAM Renaud M=C3=A9trich via Grub-de=
vel
> > <grub-devel@gnu.org> wrote:
> >> When network booting is used, trying to chainload to the local disk
> >> (which is used in deployment tools such as Red Hat Satellite) may fail
> >> when searching for the boot loader, e.g. /EFI/redhat/shimx64.efi:
> >> the boot loader file is listed, but not readable, because UEFI DISK I/=
O
> >> and/or SCSI DISK I/O devices are not connected.
> >> Sometimes devices are connected but not the partition of the disk
> >> matching $prefix, causing partition to not be found by"chainloader".
> >>
> >> This issue was seen already on:
> >> - VMWare systems with efi.quickboot enabled (which is the default)
> >> - QEMU/KVM when network booting and not enabling any disk
> >> - Physical hardware such as Cisco and HPE systems
> >>
> >> Typical chainload configuration used:
> >> -------- 8< ---------------- 8< ---------------- 8< --------
> >> unset prefix
> >> search --file --set=3Dprefix /EFI/redhat/shimx64.efi
> >> if [ -n "$prefix" ]; then
> >>    chainloader ($prefix)/EFI/redhat/shimx64.efi
> >> ...
> >> -------- 8< ---------------- 8< ---------------- 8< --------
> >>
> >> This patch introduces a new "connectefi pciroot|disk|all" command whic=
h
> >> recursively connects all EFI devices starting from a given controller
> >> type:
> >> - if 'pciroot' is specified, recursion is performed for all PCI root
> >>    handles
> >> - if 'disk' is specified, recursion is performed for all SCSI and DISK
> >>    I/O handles (recommended usage to avoid connecting unwanted handles
> >>    which may impact Grub performances)
> >> - if 'all' is specified, recursion is performed on all handles (not
> >>    recommended since it may heavily impact Grub performances)
> >>
> >> Typical grub.cfg snippet would then be:
> >> -------- 8< ---------------- 8< ---------------- 8< --------
> >> connectefi disk
> >> unset prefix
> >> search --file --set=3Dprefix /EFI/redhat/shimx64.efi
> >> if [ -n "$prefix" ]; then
> >>    chainloader ($prefix)/EFI/redhat/shimx64.efi
> >> ...
> >> -------- 8< ---------------- 8< ---------------- 8< --------
> >>
> >> The code is easily extensible to handle other arguments in the future =
if
> >> needed.
> >>
> >> Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>
> >> ---
> >>   NEWS                                |   5 +-
> >>   grub-core/Makefile.core.def         |   6 +
> >>   grub-core/commands/efi/connectefi.c | 212 ++++++++++++++++++++++++++=
++
> >>   grub-core/commands/efi/lsefi.c      |   3 +-
> >>   grub-core/disk/efi/efidisk.c        |  13 ++
> >>   grub-core/kern/efi/efi.c            |  13 ++
> >>   include/grub/efi/api.h              |   2 +-
> >>   include/grub/efi/disk.h             |   2 +
> >>   include/grub/efi/efi.h              |   5 +
> >>   9 files changed, 258 insertions(+), 3 deletions(-)
> >>   create mode 100644 grub-core/commands/efi/connectefi.c
> >>
> >> diff --git a/NEWS b/NEWS
> >> index 310130962..48d9dd4dd 100644
> >> --- a/NEWS
> >> +++ b/NEWS
> >> @@ -32,6 +32,9 @@ New in 2.06:
> >>   * BootHole and BootHole2 fixes.
> >>   * ...and tons of other fixes and cleanups...
> >>
> >> +* New/improved platform support:
> >> +  * New `connectefi' command on EFI platforms.
> >> +
> >>   New in 2.04:
> >>
> >>   * GCC 8 and 9 support.
> >> @@ -118,7 +121,7 @@ New in 2.02:
> >>     * Prefer pmtimer for TSC calibration.
> >>
> >>   * New/improved platform support:
> >> -  * New `efifwsetup' and `lsefi' commands on EFI platforms.
> >> +  * New `efifwsetup', `lsefi' commands on EFI platforms.
> >>     * New `cmosdump' and `cmosset' commands on platforms with CMOS
> support.
> >>     * New command `pcidump' for PCI platforms.
> >>     * Improve opcode parsing in ACPI halt implementation.
> >> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> >> index f70e02e69..55e43ea88 100644
> >> --- a/grub-core/Makefile.core.def
> >> +++ b/grub-core/Makefile.core.def
> >> @@ -840,6 +840,12 @@ module =3D {
> >>     enable =3D efi;
> >>   };
> >>
> >> +module =3D {
> >> +  name =3D connectefi;
> >> +  efi =3D commands/efi/connectefi.c;
> >> +  enable =3D efi;
> >> +};
> >> +
> >>   module =3D {
> >>     name =3D blocklist;
> >>     common =3D commands/blocklist.c;
> >> diff --git a/grub-core/commands/efi/connectefi.c
> b/grub-core/commands/efi/connectefi.c
> >> new file mode 100644
> >> index 000000000..5049c2abe
> >> --- /dev/null
> >> +++ b/grub-core/commands/efi/connectefi.c
> >> @@ -0,0 +1,212 @@
> >> +/*
> >> + *  GRUB  --  GRand Unified Bootloader
> >> + *  Copyright (C) 2022  Free Software Foundation, Inc.
> >> + *
> >> + *  GRUB is free software: you can redistribute it and/or modify
> >> + *  it under the terms of the GNU General Public License as published
> by
> >> + *  the Free Software Foundation, either version 3 of the License, or
> >> + *  (at your option) any later version.
> >> + *
> >> + *  GRUB is distributed in the hope that it will be useful,
> >> + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> >> + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> >> + *  GNU General Public License for more details.
> >> + *
> >> + *  You should have received a copy of the GNU General Public License
> >> + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> >> + */
> >> +#include <grub/types.h>
> >> +#include <grub/mm.h>
> >> +#include <grub/misc.h>
> >> +#include <grub/efi/api.h>
> >> +#include <grub/efi/pci.h>
> >> +#include <grub/efi/efi.h>
> >> +#include <grub/command.h>
> >> +#include <grub/err.h>
> >> +#include <grub/i18n.h>
> >> +
> >> +GRUB_MOD_LICENSE ("GPLv3+");
> >> +
> >> +struct grub_efi_already_handled
> >> +{
> >> +  struct grub_efi_already_handled *next;
> >> +  struct grub_efi_already_handled **prev;
> >> +  grub_efi_handle_t handle;
> >> +};
> >> +
> >> +static struct grub_efi_already_handled *already_handled;
> >> +
> >> +static struct grub_efi_already_handled *
> >> +is_in_list (grub_efi_handle_t handle)
> >> +{
> >> +  struct grub_efi_already_handled *e;
> >> +
> >> +  FOR_LIST_ELEMENTS (e, already_handled)
> >> +    if (e->handle =3D=3D handle)
> >> +      return e;
> >> +
> >> +  return NULL;
> >> +}
> >> +
> >> +static void
> >> +free_handle_list (void)
> >> +{
> >> +  struct grub_efi_already_handled *e;
> >> +  while ((e =3D already_handled) !=3D NULL)
> >> +    {
> >> +      already_handled =3D already_handled->next;
> >> +      grub_free (e);
> >> +    }
> >> +}
> >> +
> >> +typedef enum searched_item_flag
> >> +{
> >> +  SEARCHED_ITEM_FLAG_LOOP =3D 1,
> >> +  SEARCHED_ITEM_FLAG_RECURSIVE =3D 2
> >> +} searched_item_flags;
> >> +
> >> +typedef struct searched_item
> >> +{
> >> +  grub_efi_guid_t guid;
> >> +  const char *name;
> >> +  searched_item_flags flags;
> >> +} searched_items;
> >> +
> >> +static grub_err_t
> >> +grub_cmd_connectefi (grub_command_t cmd __attribute__ ((unused)),
> >> +                    int argc, char **args)
> >> +{
> >> +  unsigned s;
> >> +  searched_items pciroot_items[] =3D
> >> +    {
> >> +      { GRUB_EFI_PCI_ROOT_IO_GUID, "PCI root",
> SEARCHED_ITEM_FLAG_RECURSIVE }
> >> +    };
> >> +  searched_items disk_items[] =3D
> >> +    {
> >> +      { GRUB_EFI_PCI_ROOT_IO_GUID, "PCI root", 0 },
> >> +      { GRUB_EFI_PCI_IO_GUID, "PCI", SEARCHED_ITEM_FLAG_LOOP },
> >> +      { GRUB_EFI_SCSI_IO_PROTOCOL_GUID, "SCSI I/O",
> SEARCHED_ITEM_FLAG_RECURSIVE },
> >> +      { GRUB_EFI_DISK_IO_PROTOCOL_GUID, "DISK I/O",
> SEARCHED_ITEM_FLAG_RECURSIVE }
> >> +    };
> >> +  searched_items *items =3D NULL;
> >> +  unsigned nitems =3D 0;
> >> +  grub_err_t grub_err =3D GRUB_ERR_NONE;
> >> +  unsigned total_connected =3D 0;
> >> +
> >> +  if (argc !=3D 1)
> >> +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("one argument
> expected"));
> >> +
> >> +  if (grub_strcmp(args[0], "pciroot") =3D=3D 0)
> >> +    {
> >> +      items =3D pciroot_items;
> >> +      nitems =3D ARRAY_SIZE (pciroot_items);
> >> +    }
> >> +  else if (grub_strcmp(args[0], "disk") =3D=3D 0)
> >> +    {
> >> +      items =3D disk_items;
> >> +      nitems =3D ARRAY_SIZE (disk_items);
> >> +    }
> >> +  else if (grub_strcmp(args[0], N_("all")) =3D=3D 0)
> >> +    {
> >> +      items =3D NULL;
> >> +      nitems =3D 1;
> >> +    }
> >> +  else
> >> +    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> >> +                      N_("unexpected argument `%s'"), args[0]);
> >> +
> >> +  for (s =3D 0; s < nitems; s++)
> >> +    {
> >> +      grub_efi_handle_t *handles;
> >> +      grub_efi_uintn_t num_handles;
> >> +      unsigned i, connected =3D 0, loop =3D 0;
> >> +
> >> +loop:
> > In the section later that uses 'goto' to get back here, is there a
> > potential this code will enter an infinite loop since I assume the
> > increment of 's' is being skipped by the 'goto'?  Any reason the
> > 'goto' later in the code can't use a 'continue'?
> >
> >> +      loop++;
> >> +      if (items !=3D NULL)
> >> +       {
> >> +         grub_dprintf ("efi", "step '%s' loop %d:\n", items[s].name,
> loop);
> >> +         handles =3D grub_efi_locate_handle (GRUB_EFI_BY_PROTOCOL,
> >> +                                           &items[s].guid, 0,
> &num_handles);
> >> +       }
> >> +      else
> >> +       handles =3D grub_efi_locate_handle (GRUB_EFI_ALL_HANDLES,
> >> +                                         NULL, NULL, &num_handles);
> >> +
> >> +      if (!handles)
> >> +       continue;
> >> +
> >> +      for (i =3D 0; i < num_handles; i++)
> >> +       {
> >> +         grub_efi_handle_t handle =3D handles[i];
> >> +         grub_efi_status_t status;
> >> +         unsigned j;
> >> +
> >> +         /* Skip already handled handles  */
> >> +         if (is_in_list (handle) !=3D NULL)
> >> +           {
> >> +             grub_dprintf ("efi", "  handle %p: already processed\n",
> >> +                                  handle);
> >> +             continue;
> >> +           }
> >> +
> >> +         status =3D grub_efi_connect_controller(handle, NULL, NULL,
> >> +                       !items || items[s].flags &
> SEARCHED_ITEM_FLAG_RECURSIVE ? 1 : 0);
> >> +         if (status =3D=3D GRUB_EFI_SUCCESS)
> >> +           {
> >> +             connected++;
> >> +             total_connected++;
> >> +             grub_dprintf ("efi", "  handle %p: connected\n", handle)=
;
> >> +           }
> >> +         else
> >> +           grub_dprintf ("efi", "  handle %p: failed to connect
> (%d)\n",
> >> +                                handle, (grub_efi_int8_t) status);
> >> +
> >> +         struct grub_efi_already_handled *item =3D grub_malloc(sizeof
> (*item));
> >> +         if (!item)
> >> +           break; /* fatal  */
> >> +         grub_list_push (GRUB_AS_LIST_P (&already_handled),
> GRUB_AS_LIST (item));
> >> +         item->handle =3D handle;
> >> +       }
> >> +
> >> +      grub_free (handles);
> >> +      if (grub_err !=3D GRUB_ERR_NONE)
> >> +       break; /* fatal  */
> >> +
> >> +      if (items && items[s].flags & SEARCHED_ITEM_FLAG_LOOP &&
> connected)
> >> +       {
> >> +         connected =3D 0;
> >> +         goto loop;
> >> +       }
> >> +
> >> +      free_handle_list ();
> >> +    }
> >> +
> >> +  free_handle_list ();
> >> +
> >> +  if (total_connected)
> >> +    grub_efidisk_reenumerate_disks ();
> >> +
> >> +  return grub_err;
> >> +}
> >> +
> >> +static grub_command_t cmd;
> >> +
> >> +GRUB_MOD_INIT(connectefi)
> >> +{
> >> +  cmd =3D grub_register_command ("connectefi", grub_cmd_connectefi,
> >> +                              /* TRANSLATORS: only translate 'all'
> keyword */
> >> +                              N_("pciroot|disk|all"),
> >> +                              N_("Connect EFI handles."
> >> +                                 " If 'pciroot' is specified, connect
> PCI"
> >> +                                 " root EFI handles recursively."
> >> +                                 " If 'disk' is specified, connect
> SCSI"
> >> +                                 " and DISK I/O EFI handles
> recursively."
> >> +                                 " If 'all' is specified, connect all=
"
> >> +                                 " EFI handles recursively."));
> >> +}
> >> +
> >> +GRUB_MOD_FINI(connectefi)
> >> +{
> >> +  grub_unregister_command (cmd);
> >> +}
> >> diff --git a/grub-core/commands/efi/lsefi.c
> b/grub-core/commands/efi/lsefi.c
> >> index bda25a3a9..8a82ababf 100644
> >> --- a/grub-core/commands/efi/lsefi.c
> >> +++ b/grub-core/commands/efi/lsefi.c
> >> @@ -19,6 +19,7 @@
> >>   #include <grub/mm.h>
> >>   #include <grub/misc.h>
> >>   #include <grub/efi/api.h>
> >> +#include <grub/efi/disk.h>
> >>   #include <grub/efi/edid.h>
> >>   #include <grub/efi/pci.h>
> >>   #include <grub/efi/efi.h>
> >> @@ -35,7 +36,7 @@ static struct known_protocol
> >>     const char *name;
> >>   } known_protocols[] =3D
> >>     {
> >> -    { GRUB_EFI_DISK_IO_GUID, "disk" },
> >> +    { GRUB_EFI_DISK_IO_PROTOCOL_GUID, "disk" },
> >>       { GRUB_EFI_BLOCK_IO_GUID, "block" },
> >>       { GRUB_EFI_SERIAL_IO_GUID, "serial" },
> >>       { GRUB_EFI_SIMPLE_NETWORK_GUID, "network" },
> >> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk=
.c
> >> index 3b5ed5691..525d59838 100644
> >> --- a/grub-core/disk/efi/efidisk.c
> >> +++ b/grub-core/disk/efi/efidisk.c
> >> @@ -396,6 +396,19 @@ enumerate_disks (void)
> >>     free_devices (devices);
> >>   }
> >>
> >> +void
> >> +grub_efidisk_reenumerate_disks (void)
> >> +{
> >> +  free_devices (fd_devices);
> >> +  free_devices (hd_devices);
> >> +  free_devices (cd_devices);
> >> +  fd_devices =3D 0;
> >> +  hd_devices =3D 0;
> >> +  cd_devices =3D 0;
> >> +
> >> +  enumerate_disks ();
> >> +}
> >> +
> >>   static int
> >>   grub_efidisk_iterate (grub_disk_dev_iterate_hook_t hook, void
> *hook_data,
> >>                        grub_disk_pull_t pull)
> >> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> >> index b93ae3aba..b7c861b1e 100644
> >> --- a/grub-core/kern/efi/efi.c
> >> +++ b/grub-core/kern/efi/efi.c
> >> @@ -96,6 +96,19 @@ grub_efi_locate_handle
> (grub_efi_locate_search_type_t search_type,
> >>     return buffer;
> >>   }
> >>
> >> +grub_efi_status_t
> >> +grub_efi_connect_controller (grub_efi_handle_t controller_handle,
> >> +                            grub_efi_handle_t *driver_image_handle,
> >> +                            grub_efi_device_path_protocol_t
> *remaining_device_path,
> >> +                            grub_efi_boolean_t recursive)
> >> +{
> >> +  grub_efi_boot_services_t *b;
> >> +
> >> +  b =3D grub_efi_system_table->boot_services;
> >> +  return efi_call_4 (b->connect_controller, controller_handle,
> >> +                    driver_image_handle, remaining_device_path,
> recursive);
> >> +}
> >> +
> >>   void *
> >>   grub_efi_open_protocol (grub_efi_handle_t handle,
> >>                          grub_guid_t *protocol,
> >> diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> >> index b686e8afe..d73a10c28 100644
> >> --- a/include/grub/efi/api.h
> >> +++ b/include/grub/efi/api.h
> >> @@ -79,7 +79,7 @@
> >>       { 0x8e, 0x3f, 0x00, 0xa0, 0xc9, 0x69, 0x72, 0x3b } \
> >>     }
> >>
> >> -#define GRUB_EFI_DISK_IO_GUID  \
> >> +#define GRUB_EFI_DISK_IO_PROTOCOL_GUID \
> >>     { 0xce345171, 0xba0b, 0x11d2, \
> >>       { 0x8e, 0x4f, 0x00, 0xa0, 0xc9, 0x69, 0x72, 0x3b } \
> >>     }
> >> diff --git a/include/grub/efi/disk.h b/include/grub/efi/disk.h
> >> index 254475c84..6845c2f1f 100644
> >> --- a/include/grub/efi/disk.h
> >> +++ b/include/grub/efi/disk.h
> >> @@ -27,6 +27,8 @@ grub_efi_handle_t
> >>   EXPORT_FUNC(grub_efidisk_get_device_handle) (grub_disk_t disk);
> >>   char *EXPORT_FUNC(grub_efidisk_get_device_name) (grub_efi_handle_t
> *handle);
> >>
> >> +void EXPORT_FUNC(grub_efidisk_reenumerate_disks) (void);
> >> +
> >>   void grub_efidisk_init (void);
> >>   void grub_efidisk_fini (void);
> >>
> >> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> >> index a5cd99e5a..60d0b2bf8 100644
> >> --- a/include/grub/efi/efi.h
> >> +++ b/include/grub/efi/efi.h
> >> @@ -44,6 +44,11 @@ EXPORT_FUNC(grub_efi_locate_handle)
> (grub_efi_locate_search_type_t search_type,
> >>                                       grub_guid_t *protocol,
> >>                                       void *search_key,
> >>                                       grub_efi_uintn_t *num_handles);
> >> +grub_efi_status_t
> >> +EXPORT_FUNC(grub_efi_connect_controller) (grub_efi_handle_t
> controller_handle,
> >> +                                         grub_efi_handle_t
> *driver_image_handle,
> >> +
>  grub_efi_device_path_protocol_t *remaining_device_path,
> >> +                                         grub_efi_boolean_t recursive=
);
> >>   void *EXPORT_FUNC(grub_efi_open_protocol) (grub_efi_handle_t handle,
> >>                                             grub_guid_t *protocol,
> >>                                             grub_efi_uint32_t
> attributes);
> >> --
> >> 2.48.1
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000068a1490636850eb4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thank you for explaining.=C2=A0 I would suggest adding som=
e maximum number of iterations to prevent an infinite loop if perhaps the E=
FI is misbehaving inside the &quot;loop:&quot; section.=C2=A0 Not sure the =
right limit, but there must be some maximum allowed assuming worst case con=
ditions or maximum allow based on protocols.<div><br></div><div><br></div><=
div>Thanks,</div><div>Andrew</div></div><br><div class=3D"gmail_quote gmail=
_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, May 31, 202=
5 at 4:32=E2=80=AFAM Renaud M=C3=A9trich &lt;<a href=3D"mailto:rmetrich@red=
hat.com">rmetrich@redhat.com</a>&gt; wrote:<br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex">Hi Andrew,<br>
<br>
Sorry I missed your email.<br>
<br>
IMHO the &quot;goto&quot; is useful here to be able to loop again at same &=
quot;s&quot; <br>
level: we actually want to redo the operation without going one step <br>
further.<br>
<br>
Let me explain with an example.<br>
<br>
We want to connect PCIROOT, then PCI level, then SCSI I/O level.<br>
<br>
There is only one PCIROOT, then you can have multiple levels of PCI.<br>
<br>
Whenever you enable a PCI handle, you may have new PCI handles showing <br>
up, so you want to enable them through listing all the handles again and <b=
r>
processing them.<br>
<br>
Only once we didn&#39;t enable some new PCI handle in the current loop, we =
<br>
are ready to enable the next level, which is SCSI I/O devices.<br>
<br>
For these devices, however, all we do is let the UEFI function enable <br>
them recursively.<br>
<br>
If we were letting the UEFI function enable recursively the PCI devices, <b=
r>
then almost everything would be enabled and this could potentially take <br=
>
a long time.<br>
<br>
Renaud.<br>
<br>
Le 3/20/25 =C3=A0 1:28 AM, Andrew Hamilton a =C3=A9crit=C2=A0:<br>
&gt; Hello,<br>
&gt;<br>
&gt; I just had one question about the use of the &#39;goto&#39; and the &#=
39;loop&#39;<br>
&gt; label in the below code... see my question below the &#39;loop&#39; la=
bel.<br>
&gt; Let me know if I just misunderstand or am wrong.<br>
&gt;<br>
&gt; Thank you!<br>
&gt; Andrew<br>
&gt;<br>
&gt; On Wed, Mar 19, 2025 at 7:53=E2=80=AFAM Renaud M=C3=A9trich via Grub-d=
evel<br>
&gt; &lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel=
@gnu.org</a>&gt; wrote:<br>
&gt;&gt; When network booting is used, trying to chainload to the local dis=
k<br>
&gt;&gt; (which is used in deployment tools such as Red Hat Satellite) may =
fail<br>
&gt;&gt; when searching for the boot loader, e.g. /EFI/redhat/shimx64.efi:<=
br>
&gt;&gt; the boot loader file is listed, but not readable, because UEFI DIS=
K I/O<br>
&gt;&gt; and/or SCSI DISK I/O devices are not connected.<br>
&gt;&gt; Sometimes devices are connected but not the partition of the disk<=
br>
&gt;&gt; matching $prefix, causing partition to not be found by&quot;chainl=
oader&quot;.<br>
&gt;&gt;<br>
&gt;&gt; This issue was seen already on:<br>
&gt;&gt; - VMWare systems with efi.quickboot enabled (which is the default)=
<br>
&gt;&gt; - QEMU/KVM when network booting and not enabling any disk<br>
&gt;&gt; - Physical hardware such as Cisco and HPE systems<br>
&gt;&gt;<br>
&gt;&gt; Typical chainload configuration used:<br>
&gt;&gt; -------- 8&lt; ---------------- 8&lt; ---------------- 8&lt; -----=
---<br>
&gt;&gt; unset prefix<br>
&gt;&gt; search --file --set=3Dprefix /EFI/redhat/shimx64.efi<br>
&gt;&gt; if [ -n &quot;$prefix&quot; ]; then<br>
&gt;&gt;=C2=A0 =C2=A0 chainloader ($prefix)/EFI/redhat/shimx64.efi<br>
&gt;&gt; ...<br>
&gt;&gt; -------- 8&lt; ---------------- 8&lt; ---------------- 8&lt; -----=
---<br>
&gt;&gt;<br>
&gt;&gt; This patch introduces a new &quot;connectefi pciroot|disk|all&quot=
; command which<br>
&gt;&gt; recursively connects all EFI devices starting from a given control=
ler<br>
&gt;&gt; type:<br>
&gt;&gt; - if &#39;pciroot&#39; is specified, recursion is performed for al=
l PCI root<br>
&gt;&gt;=C2=A0 =C2=A0 handles<br>
&gt;&gt; - if &#39;disk&#39; is specified, recursion is performed for all S=
CSI and DISK<br>
&gt;&gt;=C2=A0 =C2=A0 I/O handles (recommended usage to avoid connecting un=
wanted handles<br>
&gt;&gt;=C2=A0 =C2=A0 which may impact Grub performances)<br>
&gt;&gt; - if &#39;all&#39; is specified, recursion is performed on all han=
dles (not<br>
&gt;&gt;=C2=A0 =C2=A0 recommended since it may heavily impact Grub performa=
nces)<br>
&gt;&gt;<br>
&gt;&gt; Typical grub.cfg snippet would then be:<br>
&gt;&gt; -------- 8&lt; ---------------- 8&lt; ---------------- 8&lt; -----=
---<br>
&gt;&gt; connectefi disk<br>
&gt;&gt; unset prefix<br>
&gt;&gt; search --file --set=3Dprefix /EFI/redhat/shimx64.efi<br>
&gt;&gt; if [ -n &quot;$prefix&quot; ]; then<br>
&gt;&gt;=C2=A0 =C2=A0 chainloader ($prefix)/EFI/redhat/shimx64.efi<br>
&gt;&gt; ...<br>
&gt;&gt; -------- 8&lt; ---------------- 8&lt; ---------------- 8&lt; -----=
---<br>
&gt;&gt;<br>
&gt;&gt; The code is easily extensible to handle other arguments in the fut=
ure if<br>
&gt;&gt; needed.<br>
&gt;&gt;<br>
&gt;&gt; Signed-off-by: Renaud M=C3=A9trich &lt;<a href=3D"mailto:rmetrich@=
redhat.com" target=3D"_blank">rmetrich@redhat.com</a>&gt;<br>
&gt;&gt; ---<br>
&gt;&gt;=C2=A0 =C2=A0NEWS=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=
=A05 +-<br>
&gt;&gt;=C2=A0 =C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0|=C2=A0 =C2=A06 +<br>
&gt;&gt;=C2=A0 =C2=A0grub-core/commands/efi/connectefi.c | 212 ++++++++++++=
++++++++++++++++<br>
&gt;&gt;=C2=A0 =C2=A0grub-core/commands/efi/lsefi.c=C2=A0 =C2=A0 =C2=A0 |=
=C2=A0 =C2=A03 +-<br>
&gt;&gt;=C2=A0 =C2=A0grub-core/disk/efi/efidisk.c=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 |=C2=A0 13 ++<br>
&gt;&gt;=C2=A0 =C2=A0grub-core/kern/efi/efi.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 13 ++<br>
&gt;&gt;=C2=A0 =C2=A0include/grub/efi/api.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +-<br>
&gt;&gt;=C2=A0 =C2=A0include/grub/efi/disk.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A02 +<br>
&gt;&gt;=C2=A0 =C2=A0include/grub/efi/efi.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A05 +<br>
&gt;&gt;=C2=A0 =C2=A09 files changed, 258 insertions(+), 3 deletions(-)<br>
&gt;&gt;=C2=A0 =C2=A0create mode 100644 grub-core/commands/efi/connectefi.c=
<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/NEWS b/NEWS<br>
&gt;&gt; index 310130962..48d9dd4dd 100644<br>
&gt;&gt; --- a/NEWS<br>
&gt;&gt; +++ b/NEWS<br>
&gt;&gt; @@ -32,6 +32,9 @@ New in 2.06:<br>
&gt;&gt;=C2=A0 =C2=A0* BootHole and BootHole2 fixes.<br>
&gt;&gt;=C2=A0 =C2=A0* ...and tons of other fixes and cleanups...<br>
&gt;&gt;<br>
&gt;&gt; +* New/improved platform support:<br>
&gt;&gt; +=C2=A0 * New `connectefi&#39; command on EFI platforms.<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 =C2=A0New in 2.04:<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0* GCC 8 and 9 support.<br>
&gt;&gt; @@ -118,7 +121,7 @@ New in 2.02:<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0* Prefer pmtimer for TSC calibration.<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 =C2=A0* New/improved platform support:<br>
&gt;&gt; -=C2=A0 * New `efifwsetup&#39; and `lsefi&#39; commands on EFI pla=
tforms.<br>
&gt;&gt; +=C2=A0 * New `efifwsetup&#39;, `lsefi&#39; commands on EFI platfo=
rms.<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0* New `cmosdump&#39; and `cmosset&#39; commands=
 on platforms with CMOS support.<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0* New command `pcidump&#39; for PCI platforms.<=
br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0* Improve opcode parsing in ACPI halt implement=
ation.<br>
&gt;&gt; diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core=
.def<br>
&gt;&gt; index f70e02e69..55e43ea88 100644<br>
&gt;&gt; --- a/grub-core/Makefile.core.def<br>
&gt;&gt; +++ b/grub-core/Makefile.core.def<br>
&gt;&gt; @@ -840,6 +840,12 @@ module =3D {<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0enable =3D efi;<br>
&gt;&gt;=C2=A0 =C2=A0};<br>
&gt;&gt;<br>
&gt;&gt; +module =3D {<br>
&gt;&gt; +=C2=A0 name =3D connectefi;<br>
&gt;&gt; +=C2=A0 efi =3D commands/efi/connectefi.c;<br>
&gt;&gt; +=C2=A0 enable =3D efi;<br>
&gt;&gt; +};<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 =C2=A0module =3D {<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0name =3D blocklist;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0common =3D commands/blocklist.c;<br>
&gt;&gt; diff --git a/grub-core/commands/efi/connectefi.c b/grub-core/comma=
nds/efi/connectefi.c<br>
&gt;&gt; new file mode 100644<br>
&gt;&gt; index 000000000..5049c2abe<br>
&gt;&gt; --- /dev/null<br>
&gt;&gt; +++ b/grub-core/commands/efi/connectefi.c<br>
&gt;&gt; @@ -0,0 +1,212 @@<br>
&gt;&gt; +/*<br>
&gt;&gt; + *=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
&gt;&gt; + *=C2=A0 Copyright (C) 2022=C2=A0 Free Software Foundation, Inc.<=
br>
&gt;&gt; + *<br>
&gt;&gt; + *=C2=A0 GRUB is free software: you can redistribute it and/or mo=
dify<br>
&gt;&gt; + *=C2=A0 it under the terms of the GNU General Public License as =
published by<br>
&gt;&gt; + *=C2=A0 the Free Software Foundation, either version 3 of the Li=
cense, or<br>
&gt;&gt; + *=C2=A0 (at your option) any later version.<br>
&gt;&gt; + *<br>
&gt;&gt; + *=C2=A0 GRUB is distributed in the hope that it will be useful,<=
br>
&gt;&gt; + *=C2=A0 but WITHOUT ANY WARRANTY; without even the implied warra=
nty of<br>
&gt;&gt; + *=C2=A0 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.=C2=
=A0 See the<br>
&gt;&gt; + *=C2=A0 GNU General Public License for more details.<br>
&gt;&gt; + *<br>
&gt;&gt; + *=C2=A0 You should have received a copy of the GNU General Publi=
c License<br>
&gt;&gt; + *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http:/=
/www.gnu.org/licenses/" rel=3D"noreferrer" target=3D"_blank">http://www.gnu=
.org/licenses/</a>&gt;.<br>
&gt;&gt; + */<br>
&gt;&gt; +#include &lt;grub/types.h&gt;<br>
&gt;&gt; +#include &lt;grub/mm.h&gt;<br>
&gt;&gt; +#include &lt;grub/misc.h&gt;<br>
&gt;&gt; +#include &lt;grub/efi/api.h&gt;<br>
&gt;&gt; +#include &lt;grub/efi/pci.h&gt;<br>
&gt;&gt; +#include &lt;grub/efi/efi.h&gt;<br>
&gt;&gt; +#include &lt;grub/command.h&gt;<br>
&gt;&gt; +#include &lt;grub/err.h&gt;<br>
&gt;&gt; +#include &lt;grub/i18n.h&gt;<br>
&gt;&gt; +<br>
&gt;&gt; +GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;&gt; +<br>
&gt;&gt; +struct grub_efi_already_handled<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 struct grub_efi_already_handled *next;<br>
&gt;&gt; +=C2=A0 struct grub_efi_already_handled **prev;<br>
&gt;&gt; +=C2=A0 grub_efi_handle_t handle;<br>
&gt;&gt; +};<br>
&gt;&gt; +<br>
&gt;&gt; +static struct grub_efi_already_handled *already_handled;<br>
&gt;&gt; +<br>
&gt;&gt; +static struct grub_efi_already_handled *<br>
&gt;&gt; +is_in_list (grub_efi_handle_t handle)<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 struct grub_efi_already_handled *e;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 FOR_LIST_ELEMENTS (e, already_handled)<br>
&gt;&gt; +=C2=A0 =C2=A0 if (e-&gt;handle =3D=3D handle)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 return e;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 return NULL;<br>
&gt;&gt; +}<br>
&gt;&gt; +<br>
&gt;&gt; +static void<br>
&gt;&gt; +free_handle_list (void)<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 struct grub_efi_already_handled *e;<br>
&gt;&gt; +=C2=A0 while ((e =3D already_handled) !=3D NULL)<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 already_handled =3D already_handled-&gt;next=
;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_free (e);<br>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt; +}<br>
&gt;&gt; +<br>
&gt;&gt; +typedef enum searched_item_flag<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 SEARCHED_ITEM_FLAG_LOOP =3D 1,<br>
&gt;&gt; +=C2=A0 SEARCHED_ITEM_FLAG_RECURSIVE =3D 2<br>
&gt;&gt; +} searched_item_flags;<br>
&gt;&gt; +<br>
&gt;&gt; +typedef struct searched_item<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 grub_efi_guid_t guid;<br>
&gt;&gt; +=C2=A0 const char *name;<br>
&gt;&gt; +=C2=A0 searched_item_flags flags;<br>
&gt;&gt; +} searched_items;<br>
&gt;&gt; +<br>
&gt;&gt; +static grub_err_t<br>
&gt;&gt; +grub_cmd_connectefi (grub_command_t cmd __attribute__ ((unused)),=
<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 int argc, char **args)<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 unsigned s;<br>
&gt;&gt; +=C2=A0 searched_items pciroot_items[] =3D<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 { GRUB_EFI_PCI_ROOT_IO_GUID, &quot;PCI root&=
quot;, SEARCHED_ITEM_FLAG_RECURSIVE }<br>
&gt;&gt; +=C2=A0 =C2=A0 };<br>
&gt;&gt; +=C2=A0 searched_items disk_items[] =3D<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 { GRUB_EFI_PCI_ROOT_IO_GUID, &quot;PCI root&=
quot;, 0 },<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 { GRUB_EFI_PCI_IO_GUID, &quot;PCI&quot;, SEA=
RCHED_ITEM_FLAG_LOOP },<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 { GRUB_EFI_SCSI_IO_PROTOCOL_GUID, &quot;SCSI=
 I/O&quot;, SEARCHED_ITEM_FLAG_RECURSIVE },<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 { GRUB_EFI_DISK_IO_PROTOCOL_GUID, &quot;DISK=
 I/O&quot;, SEARCHED_ITEM_FLAG_RECURSIVE }<br>
&gt;&gt; +=C2=A0 =C2=A0 };<br>
&gt;&gt; +=C2=A0 searched_items *items =3D NULL;<br>
&gt;&gt; +=C2=A0 unsigned nitems =3D 0;<br>
&gt;&gt; +=C2=A0 grub_err_t grub_err =3D GRUB_ERR_NONE;<br>
&gt;&gt; +=C2=A0 unsigned total_connected =3D 0;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 if (argc !=3D 1)<br>
&gt;&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;=
one argument expected&quot;));<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 if (grub_strcmp(args[0], &quot;pciroot&quot;) =3D=3D 0)<br=
>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 items =3D pciroot_items;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 nitems =3D ARRAY_SIZE (pciroot_items);<br>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt; +=C2=A0 else if (grub_strcmp(args[0], &quot;disk&quot;) =3D=3D 0)<=
br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 items =3D disk_items;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 nitems =3D ARRAY_SIZE (disk_items);<br>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt; +=C2=A0 else if (grub_strcmp(args[0], N_(&quot;all&quot;)) =3D=3D =
0)<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 items =3D NULL;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 nitems =3D 1;<br>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt; +=C2=A0 else<br>
&gt;&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 N_(&quot;unexpected argument `%s&#39;&quot;), args[0]);<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 for (s =3D 0; s &lt; nitems; s++)<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_efi_handle_t *handles;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_efi_uintn_t num_handles;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 unsigned i, connected =3D 0, loop =3D 0;<br>
&gt;&gt; +<br>
&gt;&gt; +loop:<br>
&gt; In the section later that uses &#39;goto&#39; to get back here, is the=
re a<br>
&gt; potential this code will enter an infinite loop since I assume the<br>
&gt; increment of &#39;s&#39; is being skipped by the &#39;goto&#39;?=C2=A0=
 Any reason the<br>
&gt; &#39;goto&#39; later in the code can&#39;t use a &#39;continue&#39;?<b=
r>
&gt;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 loop++;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (items !=3D NULL)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;efi&quot;, =
&quot;step &#39;%s&#39; loop %d:\n&quot;, items[s].name, loop);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0handles =3D grub_efi_locate_han=
dle (GRUB_EFI_BY_PROTOCOL,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&amp;items[s].guid, 0, &amp;num_handles);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0handles =3D grub_efi_locate_handle (GR=
UB_EFI_ALL_HANDLES,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0NULL, NULL, &amp;num_handles);<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (!handles)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; i &lt; num_handles; i++)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_handle_t handle =3D ha=
ndles[i];<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_efi_status_t status;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned j;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Skip already handled handles=
=C2=A0 */<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (is_in_list (handle) !=3D NU=
LL)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&qu=
ot;efi&quot;, &quot;=C2=A0 handle %p: already processed\n&quot;,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 handle);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0status =3D grub_efi_connect_con=
troller(handle, NULL, NULL,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0!items || items[s].flags &amp; SEARCHED_ITEM_FLAG_RECUR=
SIVE ? 1 : 0);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (status =3D=3D GRUB_EFI_SUCC=
ESS)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0connected++;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0total_connected++=
;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&qu=
ot;efi&quot;, &quot;=C2=A0 handle %p: connected\n&quot;, handle);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_dprintf (&quot;efi&=
quot;, &quot;=C2=A0 handle %p: failed to connect (%d)\n&quot;,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 handle, (grub_efi_int8_t) =
status);<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_efi_already_handled=
 *item =3D grub_malloc(sizeof (*item));<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!item)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break; /* fatal=C2=A0 */=
<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_list_push (GRUB_AS_LIST_P =
(&amp;already_handled), GRUB_AS_LIST (item));<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0item-&gt;handle =3D handle;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_free (handles);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_err !=3D GRUB_ERR_NONE)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0break; /* fatal=C2=A0 */<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (items &amp;&amp; items[s].flags &amp; SE=
ARCHED_ITEM_FLAG_LOOP &amp;&amp; connected)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0connected =3D 0;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto loop;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 free_handle_list ();<br>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 free_handle_list ();<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 if (total_connected)<br>
&gt;&gt; +=C2=A0 =C2=A0 grub_efidisk_reenumerate_disks ();<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 return grub_err;<br>
&gt;&gt; +}<br>
&gt;&gt; +<br>
&gt;&gt; +static grub_command_t cmd;<br>
&gt;&gt; +<br>
&gt;&gt; +GRUB_MOD_INIT(connectefi)<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 cmd =3D grub_register_command (&quot;connectefi&quot;, gru=
b_cmd_connectefi,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* TRANSLATORS: only translate &#=
39;all&#39; keyword */<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;pciroot|disk|all&quot;),=
<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;Connect EFI handles.&quo=
t;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; If &#39;pciro=
ot&#39; is specified, connect PCI&quot;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; root EFI hand=
les recursively.&quot;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; If &#39;disk&=
#39; is specified, connect SCSI&quot;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; and DISK I/O =
EFI handles recursively.&quot;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; If &#39;all&#=
39; is specified, connect all&quot;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&quot; EFI handles r=
ecursively.&quot;));<br>
&gt;&gt; +}<br>
&gt;&gt; +<br>
&gt;&gt; +GRUB_MOD_FINI(connectefi)<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 grub_unregister_command (cmd);<br>
&gt;&gt; +}<br>
&gt;&gt; diff --git a/grub-core/commands/efi/lsefi.c b/grub-core/commands/e=
fi/lsefi.c<br>
&gt;&gt; index bda25a3a9..8a82ababf 100644<br>
&gt;&gt; --- a/grub-core/commands/efi/lsefi.c<br>
&gt;&gt; +++ b/grub-core/commands/efi/lsefi.c<br>
&gt;&gt; @@ -19,6 +19,7 @@<br>
&gt;&gt;=C2=A0 =C2=A0#include &lt;grub/mm.h&gt;<br>
&gt;&gt;=C2=A0 =C2=A0#include &lt;grub/misc.h&gt;<br>
&gt;&gt;=C2=A0 =C2=A0#include &lt;grub/efi/api.h&gt;<br>
&gt;&gt; +#include &lt;grub/efi/disk.h&gt;<br>
&gt;&gt;=C2=A0 =C2=A0#include &lt;grub/efi/edid.h&gt;<br>
&gt;&gt;=C2=A0 =C2=A0#include &lt;grub/efi/pci.h&gt;<br>
&gt;&gt;=C2=A0 =C2=A0#include &lt;grub/efi/efi.h&gt;<br>
&gt;&gt; @@ -35,7 +36,7 @@ static struct known_protocol<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0const char *name;<br>
&gt;&gt;=C2=A0 =C2=A0} known_protocols[] =3D<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0{<br>
&gt;&gt; -=C2=A0 =C2=A0 { GRUB_EFI_DISK_IO_GUID, &quot;disk&quot; },<br>
&gt;&gt; +=C2=A0 =C2=A0 { GRUB_EFI_DISK_IO_PROTOCOL_GUID, &quot;disk&quot; =
},<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_BLOCK_IO_GUID, &quot;block&qu=
ot; },<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_SERIAL_IO_GUID, &quot;serial&=
quot; },<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{ GRUB_EFI_SIMPLE_NETWORK_GUID, &quot;ne=
twork&quot; },<br>
&gt;&gt; diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efi=
disk.c<br>
&gt;&gt; index 3b5ed5691..525d59838 100644<br>
&gt;&gt; --- a/grub-core/disk/efi/efidisk.c<br>
&gt;&gt; +++ b/grub-core/disk/efi/efidisk.c<br>
&gt;&gt; @@ -396,6 +396,19 @@ enumerate_disks (void)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0free_devices (devices);<br>
&gt;&gt;=C2=A0 =C2=A0}<br>
&gt;&gt;<br>
&gt;&gt; +void<br>
&gt;&gt; +grub_efidisk_reenumerate_disks (void)<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 free_devices (fd_devices);<br>
&gt;&gt; +=C2=A0 free_devices (hd_devices);<br>
&gt;&gt; +=C2=A0 free_devices (cd_devices);<br>
&gt;&gt; +=C2=A0 fd_devices =3D 0;<br>
&gt;&gt; +=C2=A0 hd_devices =3D 0;<br>
&gt;&gt; +=C2=A0 cd_devices =3D 0;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 enumerate_disks ();<br>
&gt;&gt; +}<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 =C2=A0static int<br>
&gt;&gt;=C2=A0 =C2=A0grub_efidisk_iterate (grub_disk_dev_iterate_hook_t hoo=
k, void *hook_data,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 grub_disk_pull_t pull)<br>
&gt;&gt; diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c<b=
r>
&gt;&gt; index b93ae3aba..b7c861b1e 100644<br>
&gt;&gt; --- a/grub-core/kern/efi/efi.c<br>
&gt;&gt; +++ b/grub-core/kern/efi/efi.c<br>
&gt;&gt; @@ -96,6 +96,19 @@ grub_efi_locate_handle (grub_efi_locate_search_=
type_t search_type,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0return buffer;<br>
&gt;&gt;=C2=A0 =C2=A0}<br>
&gt;&gt;<br>
&gt;&gt; +grub_efi_status_t<br>
&gt;&gt; +grub_efi_connect_controller (grub_efi_handle_t controller_handle,=
<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_handle_t *driver_image_handle,<=
br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_device_path_protocol_t *remaini=
ng_device_path,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_efi_boolean_t recursive)<br>
&gt;&gt; +{<br>
&gt;&gt; +=C2=A0 grub_efi_boot_services_t *b;<br>
&gt;&gt; +<br>
&gt;&gt; +=C2=A0 b =3D grub_efi_system_table-&gt;boot_services;<br>
&gt;&gt; +=C2=A0 return efi_call_4 (b-&gt;connect_controller, controller_ha=
ndle,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 driver_image_handle, remaining_device_path, recursive);<br>
&gt;&gt; +}<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 =C2=A0void *<br>
&gt;&gt;=C2=A0 =C2=A0grub_efi_open_protocol (grub_efi_handle_t handle,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 grub_guid_t *protocol,<br>
&gt;&gt; diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h<br>
&gt;&gt; index b686e8afe..d73a10c28 100644<br>
&gt;&gt; --- a/include/grub/efi/api.h<br>
&gt;&gt; +++ b/include/grub/efi/api.h<br>
&gt;&gt; @@ -79,7 +79,7 @@<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{ 0x8e, 0x3f, 0x00, 0xa0, 0xc9, 0x69, 0x=
72, 0x3b } \<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt;<br>
&gt;&gt; -#define GRUB_EFI_DISK_IO_GUID=C2=A0 \<br>
&gt;&gt; +#define GRUB_EFI_DISK_IO_PROTOCOL_GUID \<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0{ 0xce345171, 0xba0b, 0x11d2, \<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0{ 0x8e, 0x4f, 0x00, 0xa0, 0xc9, 0x69, 0x=
72, 0x3b } \<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0}<br>
&gt;&gt; diff --git a/include/grub/efi/disk.h b/include/grub/efi/disk.h<br>
&gt;&gt; index 254475c84..6845c2f1f 100644<br>
&gt;&gt; --- a/include/grub/efi/disk.h<br>
&gt;&gt; +++ b/include/grub/efi/disk.h<br>
&gt;&gt; @@ -27,6 +27,8 @@ grub_efi_handle_t<br>
&gt;&gt;=C2=A0 =C2=A0EXPORT_FUNC(grub_efidisk_get_device_handle) (grub_disk=
_t disk);<br>
&gt;&gt;=C2=A0 =C2=A0char *EXPORT_FUNC(grub_efidisk_get_device_name) (grub_=
efi_handle_t *handle);<br>
&gt;&gt;<br>
&gt;&gt; +void EXPORT_FUNC(grub_efidisk_reenumerate_disks) (void);<br>
&gt;&gt; +<br>
&gt;&gt;=C2=A0 =C2=A0void grub_efidisk_init (void);<br>
&gt;&gt;=C2=A0 =C2=A0void grub_efidisk_fini (void);<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h<br>
&gt;&gt; index a5cd99e5a..60d0b2bf8 100644<br>
&gt;&gt; --- a/include/grub/efi/efi.h<br>
&gt;&gt; +++ b/include/grub/efi/efi.h<br>
&gt;&gt; @@ -44,6 +44,11 @@ EXPORT_FUNC(grub_efi_locate_handle) (grub_efi_l=
ocate_search_type_t search_type,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gr=
ub_guid_t *protocol,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0vo=
id *search_key,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gr=
ub_efi_uintn_t *num_handles);<br>
&gt;&gt; +grub_efi_status_t<br>
&gt;&gt; +EXPORT_FUNC(grub_efi_connect_controller) (grub_efi_handle_t contr=
oller_handle,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_efi_handle_t *driver_image_handle,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_efi_device_path_protocol_t *remaining_device_path,<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_efi_boolean_t recursive);<br>
&gt;&gt;=C2=A0 =C2=A0void *EXPORT_FUNC(grub_efi_open_protocol) (grub_efi_ha=
ndle_t handle,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0grub_guid_t *protocol,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0grub_efi_uint32_t attributes);<br>
&gt;&gt; --<br>
&gt;&gt; 2.48.1<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel=
@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/gr=
ub-devel</a><br>
</blockquote></div>

--00000000000068a1490636850eb4--


--===============2756881162984339613==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2756881162984339613==--

