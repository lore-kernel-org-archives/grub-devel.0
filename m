Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA9DFCED267
	for <grub-devel@archiver.kernel.org>; Tue,  8 Oct 2024 05:03:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sy2NL-0004D4-Mq; Tue, 08 Oct 2024 01:03:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2NK-0004Bu-67
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:03:10 -0400
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sy2NB-0004I1-FW
 for grub-devel@gnu.org; Tue, 08 Oct 2024 01:03:09 -0400
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2facf00b0c7so54934621fa.1
 for <grub-devel@gnu.org>; Mon, 07 Oct 2024 22:03:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1728363779; x=1728968579; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=GXCPzq9aNDQkba3mI36+q3B+bl+NN2c691dWm6JgDrE=;
 b=OY5n9Bj6RyqrUlUTsxFU9zvXAWmpi8qmfvkWrHLy8Fi7npashvs+VOQ7cCtpKE+gyG
 zi2Wuf6kFsS1jUJuj0ketEyVAiolp63asayfoBKz+xCBh45jw+gUt/7md+IkJZE74LOm
 yLQeXRnCcTVlPAnbmAY+6um88GWX16EFKQ1xMO1UpXAHvGi/8fowr3Fs+diQtIY0lwCB
 Huir67LZJbXoNMfY84U6AHznlb8Dva+ecCWrBJFvi0k5IrMLFyqP1yNlTOB0LQcHeVTH
 pMiLg3EGL+L1CAcn7dD19I5fzdgwzRjWzoQRdhoGMKWc9OdB+tfEr9HPFkh5/OtE+NPB
 +Gvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728363779; x=1728968579;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=GXCPzq9aNDQkba3mI36+q3B+bl+NN2c691dWm6JgDrE=;
 b=lIZdgNFoxtUoD2PKLUozmaLwATl4KCJKT+A9BSPr+kCEZ9mu35Kfr+twYwNywVQq84
 IWEWgetB6t1Wy7gQlcG9BiV6ZfU10hCjQpv/I+EDmFeNqRasYOloLTOMRubeLYXcQofY
 MAwHt4sDMUJKfnR7x6adNFnhj43UIH4OpUHuEmJJJmFmlJsvwyIZJPoCVaxM00OzcWed
 RCEMB6CaJ1BNtfixbEHVj2tZF8tas4aenTC7msJ2lElohR0Cl06tKAZ9rI/24+IadFMZ
 6ZE4f+J14ruUh7qva7MDAlt7qsBBU89EQjCVS3pfI653JJVnR/Fu+BdhtBeZ6mKEpzBq
 rioQ==
X-Gm-Message-State: AOJu0YxXCwskFv4gnHEgQec34e7Hs0Xz04KrkI+ZkUGVFy7wtdZ2lWBV
 bcNvhORs86p/keBFgrRT+YzEqdfar6muBKGkolM2tIovX6HESyzQWvu4eoQK8Pc1mcOGAqq0Qrn
 v5T0cAVmcumU6YA8wZyJ6xLhQloLbkBvB
X-Google-Smtp-Source: AGHT+IFkHh0C6sWHD4VcbiwLhZx8EZo42XZZ8PjviDZy3zhFuLQfLcBXIsNFkDIiHSxzU+wCtPVvVLueV1FGUJnPxs0=
X-Received: by 2002:a2e:a989:0:b0:2fa:cefc:7386 with SMTP id
 38308e7fff4ca-2fb0de689f7mr5448551fa.4.1728363778564; Mon, 07 Oct 2024
 22:02:58 -0700 (PDT)
MIME-Version: 1.0
References: <20241007182110.1408064-1-lsandova@redhat.com>
 <20241007182110.1408064-9-lsandova@redhat.com>
In-Reply-To: <20241007182110.1408064-9-lsandova@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 8 Oct 2024 08:02:49 +0300
Message-ID: <CAEaD8JPMj5cqFv5OUdPtsazmqHZU69MP97ZTgPK9FF3NO90STQ@mail.gmail.com>
Subject: Re: [PATCH v1 25/37] grub.texi: Make our info pages say "grub2" where
 appropriate.
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22b.google.com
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
Content-Type: multipart/mixed; boundary="===============5740688759123760685=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5740688759123760685==
Content-Type: multipart/alternative; boundary="000000000000106ab50623f00da3"

--000000000000106ab50623f00da3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Upstream uses "grub" for these commands. Rename to "grub2" is
distro-specific

Le lun. 7 oct. 2024, 21:23, Leo Sandoval <lsandova@redhat.com> a =C3=A9crit=
 :

> From: Peter Jones <pjones@redhat.com>
>
> This needs to be hooked up to --program-transform=3D, but I haven't had
> time.
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> ---
>  docs/grub-dev.texi    |   4 +-
>  docs/grub.texi        | 359 ++++++++++++++++++++++--------------------
>  grub-core/kern/misc.c |   2 +-
>  3 files changed, 191 insertions(+), 174 deletions(-)
>
> diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
> index 1276c5930..04c6678cb 100644
> --- a/docs/grub-dev.texi
> +++ b/docs/grub-dev.texi
> @@ -1,7 +1,7 @@
>  \input texinfo
>  @c -*-texinfo-*-
>  @c %**start of header
> -@setfilename grub-dev.info
> +@setfilename grub2-dev.info
>  @include version-dev.texi
>  @settitle GNU GRUB Developers Manual @value{VERSION}
>  @c Unify all our little indices for now.
> @@ -32,7 +32,7 @@ Invariant Sections.
>
>  @dircategory Kernel
>  @direntry
> -* grub-dev: (grub-dev).                 The GRand Unified Bootloader Dev
> +* grub2-dev: (grub2-dev).                 The GRand Unified Bootloader D=
ev
>  @end direntry
>
>  @setchapternewpage odd
> diff --git a/docs/grub.texi b/docs/grub.texi
> index a225f9a88..cecf14d55 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -1,7 +1,7 @@
>  \input texinfo
>  @c -*-texinfo-*-
>  @c %**start of header
> -@setfilename grub.info
> +@setfilename grub2.info
>  @include version.texi
>  @settitle GNU GRUB Manual @value{VERSION}
>  @c Unify all our little indices for now.
> @@ -32,15 +32,15 @@ Invariant Sections.
>
>  @dircategory Kernel
>  @direntry
> -* GRUB: (grub).                 The GRand Unified Bootloader
> -* grub-install: (grub)Invoking grub-install.    Install GRUB on your dri=
ve
> -* grub-mkconfig: (grub)Invoking grub-mkconfig.  Generate GRUB
> configuration
> -* grub-mkpasswd-pbkdf2: (grub)Invoking grub-mkpasswd-pbkdf2.
> -* grub-mkrelpath: (grub)Invoking grub-mkrelpath.
> -* grub-mkrescue: (grub)Invoking grub-mkrescue.  Make a GRUB rescue image
> -* grub-mount: (grub)Invoking grub-mount.        Mount a file system usin=
g
> GRUB
> -* grub-probe: (grub)Invoking grub-probe.        Probe device information
> -* grub-script-check: (grub)Invoking grub-script-check.
> +* GRUB2: (grub2).                 The GRand Unified Bootloader
> +* grub2-install: (grub2)Invoking grub2-install.    Install GRUB on your
> drive
> +* grub2-mkconfig: (grub2)Invoking grub2-mkconfig.  Generate GRUB
> configuration
> +* grub2-mkpasswd-pbkdf2: (grub2)Invoking grub2-mkpasswd-pbkdf2.
> +* grub2-mkrelpath: (grub2)Invoking grub2-mkrelpath.
> +* grub2-mkrescue: (grub2)Invoking grub2-mkrescue.  Make a GRUB rescue
> image
> +* grub2-mount: (grub2)Invoking grub2-mount.        Mount a file system
> using GRUB
> +* grub2-probe: (grub2)Invoking grub2-probe.        Probe device
> information
> +* grub2-script-check: (grub2)Invoking grub2-script-check.
>  @end direntry
>
>  @setchapternewpage odd
> @@ -223,7 +223,7 @@ surprising.
>
>  @item
>  @file{grub.cfg} is typically automatically generated by
> -@command{grub-mkconfig} (@pxref{Simple configuration}).  This makes it
> +@command{grub2-mkconfig} (@pxref{Simple configuration}).  This makes it
>  easier to handle versioned kernel upgrades.
>
>  @item
> @@ -237,7 +237,7 @@ scripting language: variables, conditionals, and loop=
s
> are available.
>  @item
>  A small amount of persistent storage is available across reboots, using
> the
>  @command{save_env} and @command{load_env} commands in GRUB and the
> -@command{grub-editenv} utility.  This is not available in all
> configurations
> +@command{grub2-editenv} utility.  This is not available in all
> configurations
>  (@pxref{Environment block}).
>
>  @item
> @@ -542,7 +542,7 @@ On OS which have device nodes similar to Unix-like OS
> GRUB tools use the
>  OS name. E.g. for GNU/Linux:
>
>  @example
> -# @kbd{grub-install /dev/sda}
> +# @kbd{grub2-install /dev/sda}
>  @end example
>
>  On AROS we use another syntax. For volumes:
> @@ -565,7 +565,7 @@ For disks we use syntax:
>  E.g.
>
>  @example
> -# @kbd{grub-install //:ata.device/0/0}
> +# @kbd{grub2-install //:ata.device/0/0}
>  @end example
>
>  On Windows we use UNC path. For volumes it's typically
> @@ -592,7 +592,7 @@ For disks it's
>  E.g.
>
>  @example
> -# @kbd{grub-install \\?\PhysicalDrive0}
> +# @kbd{grub2-install \\?\PhysicalDrive0}
>  @end example
>
>  Beware that you may need to further escape the backslashes depending on
> your
> @@ -602,7 +602,7 @@ When compiled with cygwin support then cygwin drive
> names are automatically
>  when needed. E.g.
>
>  @example
> -# @kbd{grub-install /dev/sda}
> +# @kbd{grub2-install /dev/sda}
>  @end example
>
>  @node Installation
> @@ -615,7 +615,7 @@ from the source tarball, or as a package for your OS.
>
>  After you have done that, you need to install the boot loader on a
>  drive (floppy or hard disk) by using the utility
> -@command{grub-install} (@pxref{Invoking grub-install}) on a UNIX-like OS=
.
> +@command{grub2-install} (@pxref{Invoking grub2-install}) on a UNIX-like
> OS.
>
>  GRUB comes with boot images, which are normally put in the directory
>  @file{/usr/lib/grub/<cpu>-<platform>} (for BIOS-based machines
> @@ -626,22 +626,22 @@ loader needs to find them (usually @file{/boot})
> will be called
>  the @dfn{boot directory}.
>
>  @menu
> -* Installing GRUB using grub-install::
> +* Installing GRUB using grub2-install::
>  * Making a GRUB bootable CD-ROM::
>  * Device map::
>  * BIOS installation::
>  @end menu
>
>
> -@node Installing GRUB using grub-install
> -@section Installing GRUB using grub-install
> +@node Installing GRUB using grub2-install
> +@section Installing GRUB using grub2-install
>
>  For information on where GRUB should be installed on PC BIOS platforms,
>  @pxref{BIOS installation}.
>
>  In order to install GRUB under a UNIX-like OS (such
> -as @sc{gnu}), invoke the program @command{grub-install} (@pxref{Invoking
> -grub-install}) as the superuser (@dfn{root}).
> +as @sc{gnu}), invoke the program @command{grub2-install} (@pxref{Invokin=
g
> +grub2-install}) as the superuser (@dfn{root}).
>
>  The usage is basically very simple. You only need to specify one
>  argument to the program, namely, where to install the boot loader. The
> @@ -650,13 +650,13 @@ For example, under Linux the following will install
> GRUB into the MBR
>  of the first IDE disk:
>
>  @example
> -# @kbd{grub-install /dev/sda}
> +# @kbd{grub2-install /dev/sda}
>  @end example
>
>  Likewise, under GNU/Hurd, this has the same effect:
>
>  @example
> -# @kbd{grub-install /dev/hd0}
> +# @kbd{grub2-install /dev/hd0}
>  @end example
>
>  But all the above examples assume that GRUB should put images under
> @@ -670,7 +670,7 @@ boot floppy with a filesystem. Here is an example:
>  # @kbd{mke2fs /dev/fd0}
>  # @kbd{mount -t ext2 /dev/fd0 /mnt}
>  # @kbd{mkdir /mnt/boot}
> -# @kbd{grub-install --boot-directory=3D/mnt/boot /dev/fd0}
> +# @kbd{grub2-install --boot-directory=3D/mnt/boot /dev/fd0}
>  # @kbd{umount /mnt}
>  @end group
>  @end example
> @@ -682,30 +682,37 @@ floppy instead of exposing the USB drive as a hard
> disk (they call it
>  @example
>  # @kbd{losetup /dev/loop0 /dev/sdb1}
>  # @kbd{mount /dev/loop0 /mnt/usb}
> -# @kbd{grub-install --boot-directory=3D/mnt/usb/bugbios --force
> --allow-floppy /dev/loop0}
> +# @kbd{grub2-install --boot-directory=3D/mnt/usb/bugbios --force
> --allow-floppy /dev/loop0}
>  @end example
>
>  This install doesn't conflict with standard install as long as they are =
in
>  separate directories.
>
> +Note that @command{grub2-install} is actually just a shell script and th=
e
> +real task is done by other tools such as @command{grub2-mkimage}.
> Therefore,
> +you may run those commands directly to install GRUB, without using
> +@command{grub2-install}. Don't do that, however, unless you are very
> familiar
> +with the internals of GRUB. Installing a boot loader on a running OS may
> be
> +extremely dangerous.
> +
>  On EFI systems for fixed disk install you have to mount EFI System
> Partition.
>  If you mount it at @file{/boot/efi} then you don't need any special
> arguments:
>
>  @example
> -# @kbd{grub-install}
> +# @kbd{grub2-install}
>  @end example
>
>  Otherwise you need to specify where your EFI System partition is mounted=
:
>
>  @example
> -# @kbd{grub-install --efi-directory=3D/mnt/efi}
> +# @kbd{grub2-install --efi-directory=3D/mnt/efi}
>  @end example
>
>  For removable installs you have to use @option{--removable} and specify
> both
>  @option{--boot-directory} and @option{--efi-directory}:
>
>  @example
> -# @kbd{grub-install --efi-directory=3D/mnt/usb
> --boot-directory=3D/mnt/usb/boot --removable}
> +# @kbd{grub2-install --efi-directory=3D/mnt/usb
> --boot-directory=3D/mnt/usb/boot --removable}
>  @end example
>
>  @node Making a GRUB bootable CD-ROM
> @@ -725,10 +732,10 @@ usually also need to include a configuration file
> @file{grub.cfg} and some
>  other GRUB modules.
>
>  To make a simple generic GRUB rescue CD, you can use the
> -@command{grub-mkrescue} program (@pxref{Invoking grub-mkrescue}):
> +@command{grub2-mkrescue} program (@pxref{Invoking grub2-mkrescue}):
>
>  @example
> -$ @kbd{grub-mkrescue -o grub.iso}
> +$ @kbd{grub2-mkrescue -o grub.iso}
>  @end example
>
>  You will often need to include other files in your image. To do this,
> first
> @@ -751,7 +758,7 @@ directory @file{iso/}.
>  Finally, make the image:
>
>  @example
> -$ @kbd{grub-mkrescue -o grub.iso iso}
> +$ @kbd{grub2-mkrescue -o grub.iso iso}
>  @end example
>
>  This produces a file named @file{grub.iso}, which then can be burned
> @@ -767,7 +774,7 @@ storage devices.
>  @node Device map
>  @section The map between BIOS drives and OS devices
>
> -If the device map file exists, the GRUB utilities (@command{grub-probe},
> +If the device map file exists, the GRUB utilities (@command{grub2-probe}=
,
>  etc.) read it to map BIOS drives to OS devices.  This file consists of
> lines
>  like this:
>
> @@ -1269,23 +1276,23 @@ need to write the whole thing by hand.
>  @node Simple configuration
>  @section Simple configuration handling
>
> -The program @command{grub-mkconfig} (@pxref{Invoking grub-mkconfig})
> +The program @command{grub2-mkconfig} (@pxref{Invoking grub2-mkconfig})
>  generates @file{grub.cfg} files suitable for most cases.  It is suitable
> for
>  use when upgrading a distribution, and will discover available kernels a=
nd
>  attempt to generate menu entries for them.
>
> -@command{grub-mkconfig} does have some limitations.  While adding extra
> +@command{grub2-mkconfig} does have some limitations.  While adding extra
>  custom menu entries to the end of the list can be done by editing
> -@file{/etc/grub.d/40_custom} or creating @file{/boot/grub/custom.cfg},
> +@file{/etc/grub.d/40_custom} or creating @file{/boot/grub2/custom.cfg},
>  changing the order of menu entries or changing their titles may require
>  making complex changes to shell scripts stored in @file{/etc/grub.d/}.
> This
>  may be improved in the future.  In the meantime, those who feel that it
>  would be easier to write @file{grub.cfg} directly are encouraged to do s=
o
>  (@pxref{Booting}, and @ref{Shell-like scripting}), and to disable any
> system
> -provided by their distribution to automatically run
> @command{grub-mkconfig}.
> +provided by their distribution to automatically run
> @command{grub2-mkconfig}.
>
>  The file @file{/etc/default/grub} controls the operation of
> -@command{grub-mkconfig}.  It is sourced by a shell script, and so must b=
e
> +@command{grub2-mkconfig}.  It is sourced by a shell script, and so must =
be
>  valid POSIX shell input; normally, it will just be a sequence of
>  @samp{KEY=3Dvalue} lines, but if the value contains spaces or other spec=
ial
>  characters then it must be quoted.  For example:
> @@ -1323,7 +1330,7 @@ works it's not recommended since titles often
> contain unstable device names
>  and may be translated
>
>  If you set this to @samp{saved}, then the default menu entry will be tha=
t
> -saved by @samp{GRUB_SAVEDEFAULT} or @command{grub-set-default}.  This
> relies on
> +saved by @samp{GRUB_SAVEDEFAULT} or @command{grub2-set-default}.  This
> relies on
>  the environment block, which may not be available in all situations
>  (@pxref{Environment block}).
>
> @@ -1334,7 +1341,7 @@ If this option is set to @samp{true}, then, when an
> entry is selected, save
>  it as a new default entry for use by future runs of GRUB.  This is only
>  useful if @samp{GRUB_DEFAULT=3Dsaved}; it is a separate option because
>  @samp{GRUB_DEFAULT=3Dsaved} is useful without this option, in conjunctio=
n
> with
> -@command{grub-set-default}.  Unset by default.
> +@command{grub2-set-default}.  Unset by default.
>  This option relies on the environment block, which may not be available =
in
>  all situations (@pxref{Environment block}).
>
> @@ -1481,15 +1488,15 @@ intel-uc.img intel-ucode.img amd-uc.img
> amd-ucode.img early_ucode.cpio microcode
>  @end example
>
>  @item GRUB_DISABLE_LINUX_UUID
> -Normally, @command{grub-mkconfig} will generate menu entries that use
> +Normally, @command{grub2-mkconfig} will generate menu entries that use
>  universally-unique identifiers (UUIDs) to identify the root filesystem t=
o
>  the Linux kernel, using a @samp{root=3DUUID=3D...} kernel parameter.  Th=
is is
>  usually more reliable, but in some cases it may not be appropriate.  To
>  disable the use of UUIDs, set this option to @samp{true}.
>
>  @item GRUB_DISABLE_LINUX_PARTUUID
> -If @command{grub-mkconfig} cannot identify the root filesystem via its
> -universally-unique indentifier (UUID), @command{grub-mkconfig} can use
> the UUID
> +If @command{grub2-mkconfig} cannot identify the root filesystem via its
> +universally-unique indentifier (UUID), @command{grub2-mkconfig} can use
> the UUID
>  of the partition containing the filesystem to identify the root
> filesystem to
>  the Linux kernel via a @samp{root=3DPARTUUID=3D...} kernel parameter.  T=
his
> is not
>  as reliable as using the filesystem UUID, but is more reliable than usin=
g
> the
> @@ -1503,7 +1510,7 @@ If this option is set to @samp{true}, disable the
> generation of recovery
>  mode menu entries.
>
>  @item GRUB_DISABLE_UUID
> -Normally, @command{grub-mkconfig} will generate menu entries that use
> +Normally, @command{grub2-mkconfig} will generate menu entries that use
>  universally-unique identifiers (UUIDs) to identify various filesystems t=
o
>  search for files.  This is usually more reliable, but in some cases it m=
ay
>  not be appropriate.  To disable this use of UUIDs, set this option to
> @@ -1514,12 +1521,12 @@ not be appropriate.  To disable this use of UUIDs=
,
> set this option to
>  @item GRUB_VIDEO_BACKEND
>  If graphical video support is required, either because the @samp{gfxterm=
}
>  graphical terminal is in use or because @samp{GRUB_GFXPAYLOAD_LINUX} is
> set,
> -then @command{grub-mkconfig} will normally load all available GRUB video
> +then @command{grub2-mkconfig} will normally load all available GRUB vide=
o
>  drivers and use the one most appropriate for your hardware.  If you need
> to
>  override this for some reason, then you can set this option.
>
> -After @command{grub-install} has been run, the available video drivers a=
re
> -listed in @file{/boot/grub/video.lst}.
> +After @command{grub2-install} has been run, the available video drivers
> are
> +listed in @file{/boot/grub2/video.lst}.
>
>  @item GRUB_GFXMODE
>  Set the resolution used on the @samp{gfxterm} graphical terminal.  Note
> that
> @@ -1552,20 +1559,20 @@ boot sequence.  If you have problems, set this
> option to @samp{text} and
>  GRUB will tell Linux to boot in normal text mode.
>
>  @item GRUB_DISABLE_OS_PROBER
> -The @command{grub-mkconfig} has a feature to use the external
> +The @command{grub2-mkconfig} has a feature to use the external
>  @command{os-prober} program to discover other operating systems installe=
d
> on
>  the same machine and generate appropriate menu entries for them. It is
> disabled
>  by default since automatic and silent execution of @command{os-prober},
> and
>  creating boot entries based on that data, is a potential attack vector.
> Set
>  this option to @samp{false} to enable this feature in the
> -@command{grub-mkconfig} command.
> +@command{grub2-mkconfig} command.
>
>  @item GRUB_OS_PROBER_SKIP_LIST
>  List of space-separated FS UUIDs of filesystems to be ignored from
> os-prober
>  output. For efi chainloaders it's <UUID>@@<EFI FILE>
>
>  @item GRUB_DISABLE_SUBMENU
> -Normally, @command{grub-mkconfig} will generate top level menu entry for
> +Normally, @command{grub2-mkconfig} will generate top level menu entry fo=
r
>  the kernel with highest version number and put all other found kernels
>  or alternative menu entries for recovery mode in submenu. For entries
> returned
>  by @command{os-prober} first entry will be put on top level and all othe=
rs
> @@ -1573,11 +1580,11 @@ in submenu. If this option is set to @samp{true},
> flat menu with all entries
>  on top level will be generated instead. Changing this option will requir=
e
>  changing existing values of @samp{GRUB_DEFAULT}, @samp{fallback}
> (@pxref{fallback})
>  and @samp{default} (@pxref{default}) environment variables as well as
> saved
> -default entry using @command{grub-set-default} and value used with
> -@command{grub-reboot}.
> +default entry using @command{grub2-set-default} and value used with
> +@command{grub2-reboot}.
>
>  @item GRUB_ENABLE_CRYPTODISK
> -If set to @samp{y}, @command{grub-mkconfig} and @command{grub-install}
> will
> +If set to @samp{y}, @command{grub2-mkconfig} and @command{grub2-install}
> will
>  check for encrypted disks and generate additional commands needed to
> access
>  them during boot.  Note that in this case unattended boot is not possibl=
e
>  because GRUB will wait for passphrase to unlock encrypted container.
> @@ -1636,7 +1643,7 @@ confusing @samp{GRUB_TIMEOUT_STYLE=3Dcountdown} or
>
>  @end table
>
> -For more detailed customisation of @command{grub-mkconfig}'s output, you
> may
> +For more detailed customisation of @command{grub2-mkconfig}'s output, yo=
u
> may
>  edit the scripts in @file{/etc/grub.d} directly.
>  @file{/etc/grub.d/40_custom} is particularly useful for adding entire
> custom
>  menu entries; simply type the menu entries you want to add at the end of
> @@ -1644,14 +1651,14 @@ that file, making sure to leave at least the firs=
t
> two lines intact.
>
>  @node Root Identifcation Heuristics
>  @section Root Identifcation Heuristics
> -If the target operating system uses the Linux kernel,
> @command{grub-mkconfig}
> +If the target operating system uses the Linux kernel,
> @command{grub2-mkconfig}
>  attempts to identify the root file system via a heuristic algoirthm.  Th=
is
>  algorithm selects the identification method of the root file system by
>  considering three factors.  The first is if an initrd for the target
> operating
>  system is also present.  The second is @samp{GRUB_DISABLE_LINUX_UUID} an=
d
> if set
> -to @samp{true}, prevents @command{grub-mkconfig} from identifying the
> root file
> +to @samp{true}, prevents @command{grub2-mkconfig} from identifying the
> root file
>  system by its UUID.  The third is @samp{GRUB_DISABLE_LINUX_PARTUUID} and
> if set
> -to @samp{true}, prevents @command{grub-mkconfig} from identifying the
> root file
> +to @samp{true}, prevents @command{grub2-mkconfig} from identifying the
> root file
>  system via the UUID of its enclosing partition.  If the variables are
> assigned
>  any other value, that value is considered equivalent to @samp{false}.  T=
he
>  variables are also considered to be set to @samp{false} if they are not
> set.
> @@ -1661,18 +1668,18 @@ filesystem to the initrd.  Most initrd images
> determine the root file system by
>  checking the Linux kernel's command-line for the @samp{root} key and use
> its
>  value as the identification method of the root file system.  To improve
> the
>  reliability of booting, most initrd images also allow the root file
> system to be
> -identified by its UUID.  Because of this behavior, the
> @command{grub-mkconfig}
> +identified by its UUID.  Because of this behavior, the
> @command{grub2-mkconfig}
>  command will set @samp{root} to @samp{root=3DUUID=3D...} to provide the
> initrd with
>  the filesystem UUID of the root file system.
>
>  If no initrd is detected or @samp{GRUB_DISABLE_LINUX_UUID} is set to
> @samp{true}
> -then @command{grub-command} will identify the root filesystem by setting
> the
> +then @command{grub2-command} will identify the root filesystem by settin=
g
> the
>  kernel command-line variable @samp{root} to @samp{root=3DPARTUUID=3D...}
> unless
>  @samp{GRUB_DISABLE_LINUX_PARTUUID} is also set to @samp{true}.  If
>  @samp{GRUB_DISABLE_LINUX_PARTUUID} is also set to @samp{true},
> -@command{grub-command} will identify by its Linux device name.
> +@command{grub2-command} will identify by its Linux device name.
>
> -The following table summarizes the behavior of the @command{grub-mkconfi=
g}
> +The following table summarizes the behavior of the
> @command{grub2-mkconfig}
>  command.
>
>  @multitable {detected} {GRUB_DISABLE_LINUX_PARTUUID}
> {GRUB_DISABLE_LINUX_UUID} {Linux Root}
> @@ -1900,7 +1907,7 @@ images as well.
>  Mount this partition on/mnt/boot and disable GRUB in all OSes and manual=
ly
>  install self-compiled latest GRUB with:
>
> -@code{grub-install --boot-directory=3D/mnt/boot /dev/sda}
> +@code{grub2-install --boot-directory=3D/mnt/boot /dev/sda}
>
>  In all the OSes install GRUB tools but disable installing GRUB in
> bootsector,
>  so you'll have menu.lst and grub.cfg available for use. Also disable
> os-prober
> @@ -1910,20 +1917,20 @@ use by setting:
>
>  in /etc/default/grub
>
> -Then write a grub.cfg (/mnt/boot/grub/grub.cfg):
> +Then write a grub.cfg (/mnt/boot/grub2/grub.cfg):
>
>  @example
>
>  menuentry "OS using grub2" @{
>     insmod xfs
>     search --set=3Droot --label OS1 --hint hd0,msdos8
> -   configfile /boot/grub/grub.cfg
> +   configfile /boot/grub2/grub.cfg
>  @}
>
>  menuentry "OS using grub2-legacy" @{
>     insmod ext2
>     search --set=3Droot --label OS2 --hint hd0,msdos6
> -   legacy_configfile /boot/grub/menu.lst
> +   legacy_configfile /boot/grub2/menu.lst
>  @}
>
>  menuentry "Windows XP" @{
> @@ -1986,15 +1993,15 @@ GRUB supports embedding a configuration file
> directly into the core image,
>  so that it is loaded before entering normal mode.  This is useful, for
>  example, when it is not straightforward to find the real configuration
> file,
>  or when you need to debug problems with loading that file.
> -@command{grub-install} uses this feature when it is not using BIOS disk
> +@command{grub2-install} uses this feature when it is not using BIOS disk
>  functions or when installing to a different disk from the one containing
>  @file{/boot/grub}, in which case it needs to use the @command{search}
>  command (@pxref{search}) to find @file{/boot/grub}.
>
>  To embed a configuration file, use the @option{-c} option to
> -@command{grub-mkimage}.  The file is copied into the core image, so it m=
ay
> +@command{grub2-mkimage}.  The file is copied into the core image, so it
> may
>  reside anywhere on the file system, and may be removed after running
> -@command{grub-mkimage}.
> +@command{grub2-mkimage}.
>
>  After the embedded configuration file (if any) is executed, GRUB will lo=
ad
>  the @samp{normal} module (@pxref{normal}), which will then read the real
> @@ -2029,13 +2036,13 @@ included in the core image:
>  @example
>  @group
>  search.fs_label grub root
> -if [ -e /boot/grub/example/test1.cfg ]; then
> +if [ -e /boot/grub2/example/test1.cfg ]; then
>      set prefix=3D($root)/boot/grub
> -    configfile /boot/grub/example/test1.cfg
> +    configfile /boot/grub2/example/test1.cfg
>  else
> -    if [ -e /boot/grub/example/test2.cfg ]; then
> +    if [ -e /boot/grub2/example/test2.cfg ]; then
>          set prefix=3D($root)/boot/grub
> -        configfile /boot/grub/example/test2.cfg
> +        configfile /boot/grub2/example/test2.cfg
>      else
>          echo "Could not find an example configuration file!"
>      fi
> @@ -2559,7 +2566,7 @@ grub-mknetdir --net-directory=3D/srv/tftp
> --subdir=3D/boot/grub -d /usr/lib/grub/i38
>  @end group
>  @end example
>
> -Then follow instructions printed out by grub-mknetdir on configuring you=
r
> DHCP
> +Then follow instructions printed out by grub2-mknetdir on configuring
> your DHCP
>  server.
>
>  The grub.cfg file is placed in the same directory as the path output by
> @@ -2762,7 +2769,7 @@ team are:
>  @end table
>
>  To take full advantage of this function, install GRUB into the MBR
> -(@pxref{Installing GRUB using grub-install}).
> +(@pxref{Installing GRUB using grub2-install}).
>
>  If you have a laptop which has a similar feature and not in the above li=
st
>  could you figure your address and contribute?
> @@ -2823,7 +2830,7 @@ bytes.
>  The sole function of @file{boot.img} is to read the first sector of the
> core
>  image from a local disk and jump to it.  Because of the size restriction=
,
>  @file{boot.img} cannot understand any file system structure, so
> -@command{grub-install} hardcodes the location of the first sector of the
> +@command{grub2-install} hardcodes the location of the first sector of th=
e
>  core image into @file{boot.img} when installing GRUB.
>
>  @item diskboot.img
> @@ -2853,7 +2860,7 @@ images.
>
>  @item core.img
>  This is the core image of GRUB.  It is built dynamically from the kernel
> -image and an arbitrary list of modules by the @command{grub-mkimage}
> +image and an arbitrary list of modules by the @command{grub2-mkimage}
>  program.  Usually, it contains enough modules to access @file{/boot/grub=
},
>  and loads everything else (including menu handling, the ability to load
>  target operating systems, and so on) from the file system at run-time.
> The
> @@ -2905,7 +2912,7 @@ GRUB 2 has no single Stage 2 image.  Instead, it
> loads modules from
>  In GRUB 2, images for booting from CD-ROM drives are now constructed usi=
ng
>  @file{cdboot.img} and @file{core.img}, making sure that the core image
>  contains the @samp{iso9660} module.  It is usually best to use the
> -@command{grub-mkrescue} program for this.
> +@command{grub2-mkrescue} program for this.
>
>  @item nbgrub
>  There is as yet no equivalent for @file{nbgrub} in GRUB 2; it was used b=
y
> @@ -3073,8 +3080,8 @@ There are two ways to specify files, by
> @dfn{absolute file name} and by
>
>  An absolute file name resembles a Unix absolute file name, using
>  @samp{/} for the directory separator (not @samp{\} as in DOS). One
> -example is @samp{(hd0,1)/boot/grub/grub.cfg}. This means the file
> -@file{/boot/grub/grub.cfg} in the first partition of the first hard
> +example is @samp{(hd0,1)/boot/grub2/grub.cfg}. This means the file
> +@file{/boot/grub2/grub.cfg} in the first partition of the first hard
>  disk. If you omit the device name in an absolute file name, GRUB uses
>  GRUB's @dfn{root device} implicitly. So if you set the root device to,
>  say, @samp{(hd1,1)} by the command @samp{set root=3D(hd1,1)} (@pxref{set=
}),
> @@ -3082,8 +3089,8 @@ then @code{/boot/kernel} is the same as
> @code{(hd1,1)/boot/kernel}.
>
>  On ZFS filesystem the first path component must be
>  @var{volume}@samp{@@}[@var{snapshot}].
> -So @samp{/rootvol@@snap-129/boot/grub/grub.cfg} refers to file
> -@samp{/boot/grub/grub.cfg} in snapshot of volume @samp{rootvol} with nam=
e
> +So @samp{/rootvol@@snap-129/boot/grub2/grub.cfg} refers to file
> +@samp{/boot/grub2/grub.cfg} in snapshot of volume @samp{rootvol} with na=
me
>  @samp{snap-129}.  Trailing @samp{@@} after volume name is mandatory even
> if
>  snapshot name is omitted.
>
> @@ -3502,7 +3509,7 @@ The more recent release of Minix would then be
> identified as
>  @samp{other>minix>minix-3.4.0}.
>
>  This variable is often set by @samp{GRUB_DEFAULT} (@pxref{Simple
> -configuration}), @command{grub-set-default}, or @command{grub-reboot}.
> +configuration}), @command{grub2-set-default}, or @command{grub2-reboot}.
>
>
>  @node fallback
> @@ -3592,7 +3599,7 @@ If this variable is set, it names the language code
> that the
>  example, French would be named as @samp{fr}, and Simplified Chinese as
>  @samp{zh_CN}.
>
> -@command{grub-mkconfig} (@pxref{Simple configuration}) will try to set a
> +@command{grub2-mkconfig} (@pxref{Simple configuration}) will try to set =
a
>  reasonable default for this variable based on the system locale.
>
>
> @@ -3600,10 +3607,10 @@ reasonable default for this variable based on the
> system locale.
>  @subsection locale_dir
>
>  If this variable is set, it names the directory where translation files
> may
> -be found (@pxref{gettext}), usually @file{/boot/grub/locale}.  Otherwise=
,
> +be found (@pxref{gettext}), usually @file{/boot/grub2/locale}.  Otherwis=
e,
>  internationalization is disabled.
>
> -@command{grub-mkconfig} (@pxref{Simple configuration}) will set a
> reasonable
> +@command{grub2-mkconfig} (@pxref{Simple configuration}) will set a
> reasonable
>  default for this variable if internationalization is needed and any
>  translation files are available.
>
> @@ -3740,7 +3747,7 @@ input.  The default is not to pause output.
>
>  The location of the @samp{/boot/grub} directory as an absolute file name
>  (@pxref{File name syntax}).  This is normally set by GRUB at startup bas=
ed
> -on information provided by @command{grub-install}.  GRUB modules are
> +on information provided by @command{grub2-install}.  GRUB modules are
>  dynamically loaded from this directory, so it must be set correctly in
> order
>  for many parts of GRUB to work.
>
> @@ -3852,17 +3859,17 @@ GRUB provides an ``environment block'' which can
> be used to save a small
>  amount of state.
>
>  The environment block is a preallocated 1024-byte file, which normally
> lives
> -in @file{/boot/grub/grubenv} (although you should not assume this).  At
> boot
> +in @file{/boot/grub2/grubenv} (although you should not assume this).  At
> boot
>  time, the @command{load_env} command (@pxref{load_env}) loads environmen=
t
>  variables from it, and the @command{save_env} (@pxref{save_env}) command
>  saves environment variables to it.  From a running system, the
> -@command{grub-editenv} utility can be used to edit the environment block=
.
> +@command{grub2-editenv} utility can be used to edit the environment bloc=
k.
>
>  For safety reasons, this storage is only available when installed on a
> plain
>  disk (no LVM or RAID), using a non-checksumming filesystem (no ZFS), and
>  using BIOS or EFI functions (no ATA, USB or IEEE1275).
>
> -@command{grub-mkconfig} uses this facility to implement
> +@command{grub2-mkconfig} uses this facility to implement
>  @samp{GRUB_SAVEDEFAULT} (@pxref{Simple configuration}).
>
>  @node Modules
> @@ -4924,7 +4931,7 @@ Translate @var{string} into the current language.
>
>  The current language code is stored in the @samp{lang} variable in GRUB'=
s
>  environment (@pxref{lang}).  Translation files in MO format are read fro=
m
> -@samp{locale_dir} (@pxref{locale_dir}), usually @file{/boot/grub/locale}=
.
> +@samp{locale_dir} (@pxref{locale_dir}), usually @file{/boot/grub2/locale=
}.
>  @end deffn
>
>
> @@ -5276,7 +5283,7 @@ Define a user named @var{user} with password
> @var{clear-password}.
>
>  @deffn Command password_pbkdf2 user hashed-password
>  Define a user named @var{user} with password hash @var{hashed-password}.
> -Use @command{grub-mkpasswd-pbkdf2} (@pxref{Invoking grub-mkpasswd-pbkdf2=
})
> +Use @command{grub2-mkpasswd-pbkdf2} (@pxref{Invoking
> grub2-mkpasswd-pbkdf2})
>  to generate password hashes.  @xref{Security}.
>  @end deffn
>
> @@ -6402,8 +6409,8 @@ The @samp{password} (@pxref{password}) and
> @samp{password_pbkdf2}
>  which has an associated password.  @samp{password} sets the password in
>  plain text, requiring @file{grub.cfg} to be secure; @samp{password_pbkdf=
2}
>  sets the password hashed using the Password-Based Key Derivation Functio=
n
> -(RFC 2898), requiring the use of @command{grub-mkpasswd-pbkdf2}
> -(@pxref{Invoking grub-mkpasswd-pbkdf2}) to generate password hashes.
> +(RFC 2898), requiring the use of @command{grub2-mkpasswd-pbkdf2}
> +(@pxref{Invoking grub2-mkpasswd-pbkdf2}) to generate password hashes.
>
>  In order to enable authentication support, the @samp{superusers}
> environment
>  variable must be set to a list of usernames, separated by any of spaces,
> @@ -6448,7 +6455,7 @@ menuentry "May be run by user1 or a superuser"
> --users user1 @{
>  @end group
>  @end example
>
> -The @command{grub-mkconfig} program does not yet have built-in support f=
or
> +The @command{grub2-mkconfig} program does not yet have built-in support
> for
>  generating configuration files with authentication.  You can use
>  @file{/etc/grub.d/40_custom} to add simple superuser authentication, by
>  adding @kbd{set superusers=3D} and @kbd{password} or @kbd{password_pbkdf=
2}
> @@ -6474,8 +6481,18 @@ validation fails, then file @file{foo} cannot be
> opened.  This failure
>  may halt or otherwise impact the boot process.
>
>  An initial trusted public key can be embedded within the GRUB
> @file{core.img}
> -using the @code{--pubkey} option to @command{grub-install}
> -(@pxref{Invoking grub-install}).
> +using the @code{--pubkey} option to @command{grub2-install}
> +(@pxref{Invoking grub2-install}).
> +
> +@comment Unfortunately --pubkey is not yet supported by grub2-install,
> +@comment but we should not bring up internal detail grub2-mkimage here
> +@comment in the user guide (as opposed to developer's manual).
> +
> +@comment An initial trusted public key can be embedded within the GRUB
> +@comment @file{core.img} using the @code{--pubkey} option to
> +@comment @command{grub2-mkimage} (@pxref{Invoking grub2-install}).
> Presently it
> +@comment is necessary to write a custom wrapper around
> @command{grub2-mkimage}
> +@comment using the @code{--grub-mkimage} flag to @command{grub2-install}=
.
>
>  GRUB uses GPG-style detached signatures (meaning that a file
>  @file{foo.sig} will be produced when file @file{foo} is signed), and
> @@ -6495,8 +6512,8 @@ gpg --detach-sign /path/to/file
>  For successful validation of all of GRUB's subcomponents and the
>  loaded OS kernel, they must all be signed.  One way to accomplish this
>  is the following (after having already produced the desired
> -@file{grub.cfg} file, e.g., by running @command{grub-mkconfig}
> -(@pxref{Invoking grub-mkconfig}):
> +@file{grub.cfg} file, e.g., by running @command{grub2-mkconfig}
> +(@pxref{Invoking grub2-mkconfig}):
>
>  @example
>  @group
> @@ -6518,7 +6535,7 @@ See also: @ref{check_signatures},
> @ref{verify_detached}, @ref{trust},
>  Note that internally signature enforcement is controlled by setting
>  the environment variable @code{check_signatures} equal to
>  @code{enforce}.  Passing one or more @code{--pubkey} options to
> -@command{grub-mkimage} implicitly defines @code{check_signatures}
> +@command{grub2-mkimage} implicitly defines @code{check_signatures}
>  equal to @code{enforce} in @file{core.img} prior to processing any
>  configuration files.
>
> @@ -6566,7 +6583,7 @@ UTF-8 strings as comma-separated values (CSV). See
>  @uref{https://github.com/rhboot/shim/blob/main/SBAT.md} for more details=
.
>
>  To add a data section containing the SBAT information into the binary, t=
he
> -@option{--sbat} option of @command{grub-mkimage} command should be used.
> The content
> +@option{--sbat} option of @command{grub2-mkimage} command should be used=
.
> The content
>  of a CSV file, encoded with UTF-8, is copied as is to the .sbat data
> section into
>  the generated EFI binary. The CSV file can be stored anywhere on the fil=
e
> system.
>
> @@ -6977,10 +6994,10 @@ Required files are:
>
>  GRUB's normal start-up procedure involves setting the @samp{prefix}
>  environment variable to a value set in the core image by
> -@command{grub-install}, setting the @samp{root} variable to match, loadi=
ng
> +@command{grub2-install}, setting the @samp{root} variable to match,
> loading
>  the @samp{normal} module from the prefix, and running the @samp{normal}
>  command (@pxref{normal}).  This command is responsible for reading
> -@file{/boot/grub/grub.cfg}, running the menu, and doing all the useful
> +@file{/boot/grub2/grub.cfg}, running the menu, and doing all the useful
>  things GRUB is supposed to do.
>
>  If, instead, you only get a rescue shell, this usually means that GRUB
> @@ -7006,8 +7023,8 @@ normal
>
>  However, any problem that leaves you in the rescue shell probably means
> that
>  GRUB was not correctly installed.  It may be more useful to try to
> reinstall
> -it properly using @kbd{grub-install @var{device}} (@pxref{Invoking
> -grub-install}).  When doing this, there are a few things to remember:
> +it properly using @kbd{grub2-install @var{device}} (@pxref{Invoking
> +grub2-install}).  When doing this, there are a few things to remember:
>
>  @itemize @bullet{}
>  @item
> @@ -7019,7 +7036,7 @@ is usually better to use UUIDs or file system label=
s
> and avoid depending on
>  drive ordering entirely.
>
>  @item
> -At least on BIOS systems, if you tell @command{grub-install} to install
> GRUB
> +At least on BIOS systems, if you tell @command{grub2-install} to install
> GRUB
>  to a partition but GRUB has already been installed in the master boot
>  record, then the GRUB installation in the partition will be ignored.
>
> @@ -7054,33 +7071,33 @@ bootability on other machines.
>  @chapter User-space utilities
>
>  @menu
> -* Invoking grub-install::       How to use the GRUB installer
> -* Invoking grub-mkconfig::      Generate a GRUB configuration file
> -* Invoking grub-mkpasswd-pbkdf2::
> +* Invoking grub2-install::       How to use the GRUB installer
> +* Invoking grub2-mkconfig::      Generate a GRUB configuration file
> +* Invoking grub2-mkpasswd-pbkdf2::
>                                  Generate GRUB password hashes
> -* Invoking grub-mkrelpath::     Make system path relative to its root
> -* Invoking grub-mkrescue::      Make a GRUB rescue image
> -* Invoking grub-mount::         Mount a file system using GRUB
> -* Invoking grub-probe::         Probe device information for GRUB
> -* Invoking grub-script-check::  Check GRUB script file for syntax errors
> +* Invoking grub2-mkrelpath::     Make system path relative to its root
> +* Invoking grub2-mkrescue::      Make a GRUB rescue image
> +* Invoking grub2-mount::         Mount a file system using GRUB
> +* Invoking grub2-probe::         Probe device information for GRUB
> +* Invoking grub2-script-check::  Check GRUB script file for syntax error=
s
>  @end menu
>
>
> -@node Invoking grub-install
> -@section Invoking grub-install
> +@node Invoking grub2-install
> +@section Invoking grub2-install
>
> -The program @command{grub-install} generates a GRUB core image using
> -@command{grub-mkimage} and installs it on your system.  You must specify
> the
> +The program @command{grub2-install} generates a GRUB core image using
> +@command{grub2-mkimage} and installs it on your system.  You must specif=
y
> the
>  device name on which you want to install GRUB, like this:
>
>  @example
> -grub-install @var{install_device}
> +grub2-install @var{install_device}
>  @end example
>
>  The device name @var{install_device} is an OS device name or a GRUB
>  device name.
>
> -@command{grub-install} accepts the following options:
> +@command{grub2-install} accepts the following options:
>
>  @table @option
>  @item --help
> @@ -7096,13 +7113,13 @@ separate partition or a removable disk.
>  If this option is not specified then it defaults to @file{/boot}, so
>
>  @example
> -@kbd{grub-install /dev/sda}
> +@kbd{grub2-install /dev/sda}
>  @end example
>
>  is equivalent to
>
>  @example
> -@kbd{grub-install --boot-directory=3D/boot/ /dev/sda}
> +@kbd{grub2-install --boot-directory=3D/boot/ /dev/sda}
>  @end example
>
>  Here is an example in which you have a separate @dfn{boot} partition
> which is
> @@ -7110,16 +7127,16 @@ mounted on
>  @file{/mnt/boot}:
>
>  @example
> -@kbd{grub-install --boot-directory=3D/mnt/boot /dev/sdb}
> +@kbd{grub2-install --boot-directory=3D/mnt/boot /dev/sdb}
>  @end example
>
>  @item --recheck
> -Recheck the device map, even if @file{/boot/grub/device.map} already
> +Recheck the device map, even if @file{/boot/grub2/device.map} already
>  exists. You should use this option whenever you add/remove a disk
>  into/from your computer.
>
>  @item --no-rs-codes
> -By default on x86 BIOS systems, @command{grub-install} will use some
> +By default on x86 BIOS systems, @command{grub2-install} will use some
>  extra space in the bootloader embedding area for Reed-Solomon
>  error-correcting codes. This enables GRUB to still boot successfully
>  if some blocks are corrupted.  The exact amount of protection offered
> @@ -7132,17 +7149,17 @@ installation}) where GRUB does not reside in any
> unpartitioned space
>  outside of the MBR.  Disable the Reed-Solomon codes with this option.
>  @end table
>
> -@node Invoking grub-mkconfig
> -@section Invoking grub-mkconfig
> +@node Invoking grub2-mkconfig
> +@section Invoking grub2-mkconfig
>
> -The program @command{grub-mkconfig} generates a configuration file for
> GRUB
> +The program @command{grub2-mkconfig} generates a configuration file for
> GRUB
>  (@pxref{Simple configuration}).
>
>  @example
> -grub-mkconfig -o /boot/grub/grub.cfg
> +grub2-mkconfig -o /boot/grub2/grub.cfg
>  @end example
>
> -@command{grub-mkconfig} accepts the following options:
> +@command{grub2-mkconfig} accepts the following options:
>
>  @table @option
>  @item --help
> @@ -7158,17 +7175,17 @@ it to standard output.
>  @end table
>
>
> -@node Invoking grub-mkpasswd-pbkdf2
> -@section Invoking grub-mkpasswd-pbkdf2
> +@node Invoking grub2-mkpasswd-pbkdf2
> +@section Invoking grub2-mkpasswd-pbkdf2
>
> -The program @command{grub-mkpasswd-pbkdf2} generates password hashes for
> +The program @command{grub2-mkpasswd-pbkdf2} generates password hashes fo=
r
>  GRUB (@pxref{Security}).
>
>  @example
> -grub-mkpasswd-pbkdf2
> +grub2-mkpasswd-pbkdf2
>  @end example
>
> -@command{grub-mkpasswd-pbkdf2} accepts the following options:
> +@command{grub2-mkpasswd-pbkdf2} accepts the following options:
>
>  @table @option
>  @item -c @var{number}
> @@ -7186,23 +7203,23 @@ Length of the salt.  Defaults to 64.
>  @end table
>
>
> -@node Invoking grub-mkrelpath
> -@section Invoking grub-mkrelpath
> +@node Invoking grub2-mkrelpath
> +@section Invoking grub2-mkrelpath
>
> -The program @command{grub-mkrelpath} makes a file system path relative t=
o
> +The program @command{grub2-mkrelpath} makes a file system path relative =
to
>  the root of its containing file system.  For instance, if @file{/usr} is=
 a
>  mount point, then:
>
>  @example
> -$ @kbd{grub-mkrelpath /usr/share/grub/unicode.pf2}
> +$ @kbd{grub2-mkrelpath /usr/share/grub/unicode.pf2}
>  @samp{/share/grub/unicode.pf2}
>  @end example
>
>  This is mainly used internally by other GRUB utilities such as
> -@command{grub-mkconfig} (@pxref{Invoking grub-mkconfig}), but may
> +@command{grub2-mkconfig} (@pxref{Invoking grub2-mkconfig}), but may
>  occasionally also be useful for debugging.
>
> -@command{grub-mkrelpath} accepts the following options:
> +@command{grub2-mkrelpath} accepts the following options:
>
>  @table @option
>  @item --help
> @@ -7213,17 +7230,17 @@ Print the version number of GRUB and exit.
>  @end table
>
>
> -@node Invoking grub-mkrescue
> -@section Invoking grub-mkrescue
> +@node Invoking grub2-mkrescue
> +@section Invoking grub2-mkrescue
>
> -The program @command{grub-mkrescue} generates a bootable GRUB rescue ima=
ge
> +The program @command{grub2-mkrescue} generates a bootable GRUB rescue
> image
>  (@pxref{Making a GRUB bootable CD-ROM}).
>
>  @example
> -grub-mkrescue -o grub.iso
> +grub2-mkrescue -o grub.iso
>  @end example
>
> -All arguments not explicitly listed as @command{grub-mkrescue} options a=
re
> +All arguments not explicitly listed as @command{grub2-mkrescue} options
> are
>  passed on directly to @command{xorriso} in @command{mkisofs} emulation
> mode.
>  Options passed to @command{xorriso} will normally be interpreted as
>  @command{mkisofs} options; if the option @samp{--} is used, then anythin=
g
> @@ -7235,10 +7252,10 @@ commonly used to add extra files to the image:
>  @example
>  mkdir -p disk/boot/grub
>  @r{(add extra files to @file{disk/boot/grub})}
> -grub-mkrescue -o grub.iso disk
> +grub2-mkrescue -o grub.iso disk
>  @end example
>
> -@command{grub-mkrescue} accepts the following options:
> +@command{grub2-mkrescue} accepts the following options:
>
>  @table @option
>  @item --help
> @@ -7266,15 +7283,15 @@ Use @var{file} as the @command{xorriso} program,
> rather than the built-in
>  default.
>
>  @item --grub-mkimage=3D@var{file}
> -Use @var{file} as the @command{grub-mkimage} program, rather than the
> +Use @var{file} as the @command{grub2-mkimage} program, rather than the
>  built-in default.
>  @end table
>
>
> -@node Invoking grub-mount
> -@section Invoking grub-mount
> +@node Invoking grub2-mount
> +@section Invoking grub2-mount
>
> -The program @command{grub-mount} performs a read-only mount of any file
> +The program @command{grub2-mount} performs a read-only mount of any file
>  system or file system image that GRUB understands, using GRUB's file
> system
>  drivers via FUSE.  (It is only available if FUSE development files were
>  present when GRUB was built.)  This has a number of uses:
> @@ -7306,13 +7323,13 @@ even if nobody has yet written a FUSE module
> specifically for that file
>  system type.
>  @end itemize
>
> -Using @command{grub-mount} is normally as simple as:
> +Using @command{grub2-mount} is normally as simple as:
>
>  @example
> -grub-mount /dev/sda1 /mnt
> +grub2-mount /dev/sda1 /mnt
>  @end example
>
> -@command{grub-mount} must be given one or more images and a mount point =
as
> +@command{grub2-mount} must be given one or more images and a mount point
> as
>  non-option arguments (if it is given more than one image, it will treat
> them
>  as a RAID set), and also accepts the following options:
>
> @@ -7334,13 +7351,13 @@ Show debugging output for conditions matching
> @var{string}.
>  @item -K prompt|@var{file}
>  @itemx --zfs-key=3Dprompt|@var{file}
>  Load a ZFS encryption key.  If you use @samp{prompt} as the argument,
> -@command{grub-mount} will read a passphrase from the terminal; otherwise=
,
> it
> +@command{grub2-mount} will read a passphrase from the terminal;
> otherwise, it
>  will read key material from the specified file.
>
>  @item -r @var{device}
>  @itemx --root=3D@var{device}
>  Set the GRUB root device to @var{device}.  You do not normally need to s=
et
> -this; @command{grub-mount} will automatically set the root device to the
> +this; @command{grub2-mount} will automatically set the root device to th=
e
>  root of the supplied file system.
>
>  If @var{device} is just a number, then it will be treated as a partition
> @@ -7349,7 +7366,7 @@ an entire disk in @file{disk.img}, then you can use
> this command to mount
>  its second partition:
>
>  @example
> -grub-mount -r 2 disk.img mount-point
> +grub2-mount -r 2 disk.img mount-point
>  @end example
>
>  @item -v
> @@ -7358,18 +7375,18 @@ Print verbose messages.
>  @end table
>
>
> -@node Invoking grub-probe
> -@section Invoking grub-probe
> +@node Invoking grub2-probe
> +@section Invoking grub2-probe
>
> -The program @command{grub-probe} probes device information for a given
> path
> +The program @command{grub2-probe} probes device information for a given
> path
>  or device.
>
>  @example
> -grub-probe --target=3Dfs /boot/grub
> -grub-probe --target=3Ddrive --device /dev/sda1
> +grub2-probe --target=3Dfs /boot/grub
> +grub2-probe --target=3Ddrive --device /dev/sda1
>  @end example
>
> -@command{grub-probe} must be given a path or device as a non-option
> +@command{grub2-probe} must be given a path or device as a non-option
>  argument, and also accepts the following options:
>
>  @table @option
> @@ -7382,16 +7399,16 @@ Print the version number of GRUB and exit.
>  @item -d
>  @itemx --device
>  If this option is given, then the non-option argument is a system device
> -name (such as @samp{/dev/sda1}), and @command{grub-probe} will print
> +name (such as @samp{/dev/sda1}), and @command{grub2-probe} will print
>  information about that device.  If it is not given, then the non-option
>  argument is a filesystem path (such as @samp{/boot/grub}), and
> -@command{grub-probe} will print information about the device containing
> that
> +@command{grub2-probe} will print information about the device containing
> that
>  part of the filesystem.
>
>  @item -m @var{file}
>  @itemx --device-map=3D@var{file}
>  Use @var{file} as the device map (@pxref{Device map}) rather than the
> -default, usually @samp{/boot/grub/device.map}.
> +default, usually @samp{/boot/grub2/device.map}.
>
>  @item -t @var{target}
>  @itemx --target=3D@var{target}
> @@ -7444,19 +7461,19 @@ Print verbose messages.
>  @end table
>
>
> -@node Invoking grub-script-check
> -@section Invoking grub-script-check
> +@node Invoking grub2-script-check
> +@section Invoking grub2-script-check
>
> -The program @command{grub-script-check} takes a GRUB script file
> +The program @command{grub2-script-check} takes a GRUB script file
>  (@pxref{Shell-like scripting}) and checks it for syntax errors, similar =
to
>  commands such as @command{sh -n}.  It may take a @var{path} as a
> non-option
>  argument; if none is supplied, it will read from standard input.
>
>  @example
> -grub-script-check /boot/grub/grub.cfg
> +grub2-script-check /boot/grub2/grub.cfg
>  @end example
>
> -@command{grub-script-check} accepts the following options:
> +@command{grub2-script-check} accepts the following options:
>
>  @table @option
>  @item --help
> diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
> index 465a8e74e..b1d399d37 100644
> --- a/grub-core/kern/misc.c
> +++ b/grub-core/kern/misc.c
> @@ -1303,7 +1303,7 @@ void __attribute__ ((noreturn))
>  grub_abort (void)
>  {
>  #ifndef GRUB_UTIL
> -#if defined(__i386__) || defined(__x86_64__)
> +#if (defined(__i386__) || defined(__x86_64__)) &&
> !defined(GRUB_MACHINE_EMU)
>    grub_backtrace();
>  #endif
>  #endif
> --
> 2.46.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000106ab50623f00da3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Upstream uses &quot;grub&quot; for these commands. Rename=
 to &quot;grub2&quot; is distro-specific</div><br><div class=3D"gmail_quote=
"><div dir=3D"ltr" class=3D"gmail_attr">Le lun. 7 oct. 2024, 21:23, Leo San=
doval &lt;<a href=3D"mailto:lsandova@redhat.com">lsandova@redhat.com</a>&gt=
; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Peter J=
ones &lt;<a href=3D"mailto:pjones@redhat.com" target=3D"_blank" rel=3D"nore=
ferrer">pjones@redhat.com</a>&gt;<br>
<br>
This needs to be hooked up to --program-transform=3D, but I haven&#39;t had=
<br>
time.<br>
<br>
Signed-off-by: Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com" target=
=3D"_blank" rel=3D"noreferrer">pjones@redhat.com</a>&gt;<br>
---<br>
=C2=A0docs/grub-dev.texi=C2=A0 =C2=A0 |=C2=A0 =C2=A04 +-<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 359 +++++++++++++++++++++=
+--------------------<br>
=C2=A0grub-core/kern/misc.c |=C2=A0 =C2=A02 +-<br>
=C2=A03 files changed, 191 insertions(+), 174 deletions(-)<br>
<br>
diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi<br>
index 1276c5930..04c6678cb 100644<br>
--- a/docs/grub-dev.texi<br>
+++ b/docs/grub-dev.texi<br>
@@ -1,7 +1,7 @@<br>
=C2=A0\input texinfo<br>
=C2=A0@c -*-texinfo-*-<br>
=C2=A0@c %**start of header<br>
-@setfilename <a href=3D"http://grub-dev.info" rel=3D"noreferrer noreferrer=
" target=3D"_blank">grub-dev.info</a><br>
+@setfilename <a href=3D"http://grub2-dev.info" rel=3D"noreferrer noreferre=
r" target=3D"_blank">grub2-dev.info</a><br>
=C2=A0@include version-dev.texi<br>
=C2=A0@settitle GNU GRUB Developers Manual @value{VERSION}<br>
=C2=A0@c Unify all our little indices for now.<br>
@@ -32,7 +32,7 @@ Invariant Sections.<br>
<br>
=C2=A0@dircategory Kernel<br>
=C2=A0@direntry<br>
-* grub-dev: (grub-dev).=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0The GRand Unified Bootloader Dev<br>
+* grub2-dev: (grub2-dev).=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0The GRand Unified Bootloader Dev<br>
=C2=A0@end direntry<br>
<br>
=C2=A0@setchapternewpage odd<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index a225f9a88..cecf14d55 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -1,7 +1,7 @@<br>
=C2=A0\input texinfo<br>
=C2=A0@c -*-texinfo-*-<br>
=C2=A0@c %**start of header<br>
-@setfilename <a href=3D"http://grub.info" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">grub.info</a><br>
+@setfilename <a href=3D"http://grub2.info" rel=3D"noreferrer noreferrer" t=
arget=3D"_blank">grub2.info</a><br>
=C2=A0@include version.texi<br>
=C2=A0@settitle GNU GRUB Manual @value{VERSION}<br>
=C2=A0@c Unify all our little indices for now.<br>
@@ -32,15 +32,15 @@ Invariant Sections.<br>
<br>
=C2=A0@dircategory Kernel<br>
=C2=A0@direntry<br>
-* GRUB: (grub).=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0The GRand Unified Bootloader<br>
-* grub-install: (grub)Invoking grub-install.=C2=A0 =C2=A0 Install GRUB on =
your drive<br>
-* grub-mkconfig: (grub)Invoking grub-mkconfig.=C2=A0 Generate GRUB configu=
ration<br>
-* grub-mkpasswd-pbkdf2: (grub)Invoking grub-mkpasswd-pbkdf2.<br>
-* grub-mkrelpath: (grub)Invoking grub-mkrelpath.<br>
-* grub-mkrescue: (grub)Invoking grub-mkrescue.=C2=A0 Make a GRUB rescue im=
age<br>
-* grub-mount: (grub)Invoking grub-mount.=C2=A0 =C2=A0 =C2=A0 =C2=A0 Mount =
a file system using GRUB<br>
-* grub-probe: (grub)Invoking grub-probe.=C2=A0 =C2=A0 =C2=A0 =C2=A0 Probe =
device information<br>
-* grub-script-check: (grub)Invoking grub-script-check.<br>
+* GRUB2: (grub2).=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0The GRand Unified Bootloader<br>
+* grub2-install: (grub2)Invoking grub2-install.=C2=A0 =C2=A0 Install GRUB =
on your drive<br>
+* grub2-mkconfig: (grub2)Invoking grub2-mkconfig.=C2=A0 Generate GRUB conf=
iguration<br>
+* grub2-mkpasswd-pbkdf2: (grub2)Invoking grub2-mkpasswd-pbkdf2.<br>
+* grub2-mkrelpath: (grub2)Invoking grub2-mkrelpath.<br>
+* grub2-mkrescue: (grub2)Invoking grub2-mkrescue.=C2=A0 Make a GRUB rescue=
 image<br>
+* grub2-mount: (grub2)Invoking grub2-mount.=C2=A0 =C2=A0 =C2=A0 =C2=A0 Mou=
nt a file system using GRUB<br>
+* grub2-probe: (grub2)Invoking grub2-probe.=C2=A0 =C2=A0 =C2=A0 =C2=A0 Pro=
be device information<br>
+* grub2-script-check: (grub2)Invoking grub2-script-check.<br>
=C2=A0@end direntry<br>
<br>
=C2=A0@setchapternewpage odd<br>
@@ -223,7 +223,7 @@ surprising.<br>
<br>
=C2=A0@item<br>
=C2=A0@file{grub.cfg} is typically automatically generated by<br>
-@command{grub-mkconfig} (@pxref{Simple configuration}).=C2=A0 This makes i=
t<br>
+@command{grub2-mkconfig} (@pxref{Simple configuration}).=C2=A0 This makes =
it<br>
=C2=A0easier to handle versioned kernel upgrades.<br>
<br>
=C2=A0@item<br>
@@ -237,7 +237,7 @@ scripting language: variables, conditionals, and loops =
are available.<br>
=C2=A0@item<br>
=C2=A0A small amount of persistent storage is available across reboots, usi=
ng the<br>
=C2=A0@command{save_env} and @command{load_env} commands in GRUB and the<br=
>
-@command{grub-editenv} utility.=C2=A0 This is not available in all configu=
rations<br>
+@command{grub2-editenv} utility.=C2=A0 This is not available in all config=
urations<br>
=C2=A0(@pxref{Environment block}).<br>
<br>
=C2=A0@item<br>
@@ -542,7 +542,7 @@ On OS which have device nodes similar to Unix-like OS G=
RUB tools use the<br>
=C2=A0OS name. E.g. for GNU/Linux:<br>
<br>
=C2=A0@example<br>
-# @kbd{grub-install /dev/sda}<br>
+# @kbd{grub2-install /dev/sda}<br>
=C2=A0@end example<br>
<br>
=C2=A0On AROS we use another syntax. For volumes:<br>
@@ -565,7 +565,7 @@ For disks we use syntax:<br>
=C2=A0E.g.<br>
<br>
=C2=A0@example<br>
-# @kbd{grub-install //:ata.device/0/0}<br>
+# @kbd{grub2-install //:ata.device/0/0}<br>
=C2=A0@end example<br>
<br>
=C2=A0On Windows we use UNC path. For volumes it&#39;s typically<br>
@@ -592,7 +592,7 @@ For disks it&#39;s<br>
=C2=A0E.g.<br>
<br>
=C2=A0@example<br>
-# @kbd{grub-install \\?\PhysicalDrive0}<br>
+# @kbd{grub2-install \\?\PhysicalDrive0}<br>
=C2=A0@end example<br>
<br>
=C2=A0Beware that you may need to further escape the backslashes depending =
on your<br>
@@ -602,7 +602,7 @@ When compiled with cygwin support then cygwin drive nam=
es are automatically<br>
=C2=A0when needed. E.g.<br>
<br>
=C2=A0@example<br>
-# @kbd{grub-install /dev/sda}<br>
+# @kbd{grub2-install /dev/sda}<br>
=C2=A0@end example<br>
<br>
=C2=A0@node Installation<br>
@@ -615,7 +615,7 @@ from the source tarball, or as a package for your OS.<b=
r>
<br>
=C2=A0After you have done that, you need to install the boot loader on a<br=
>
=C2=A0drive (floppy or hard disk) by using the utility<br>
-@command{grub-install} (@pxref{Invoking grub-install}) on a UNIX-like OS.<=
br>
+@command{grub2-install} (@pxref{Invoking grub2-install}) on a UNIX-like OS=
.<br>
<br>
=C2=A0GRUB comes with boot images, which are normally put in the directory<=
br>
=C2=A0@file{/usr/lib/grub/&lt;cpu&gt;-&lt;platform&gt;} (for BIOS-based mac=
hines<br>
@@ -626,22 +626,22 @@ loader needs to find them (usually @file{/boot}) will=
 be called<br>
=C2=A0the @dfn{boot directory}.<br>
<br>
=C2=A0@menu<br>
-* Installing GRUB using grub-install::<br>
+* Installing GRUB using grub2-install::<br>
=C2=A0* Making a GRUB bootable CD-ROM::<br>
=C2=A0* Device map::<br>
=C2=A0* BIOS installation::<br>
=C2=A0@end menu<br>
<br>
<br>
-@node Installing GRUB using grub-install<br>
-@section Installing GRUB using grub-install<br>
+@node Installing GRUB using grub2-install<br>
+@section Installing GRUB using grub2-install<br>
<br>
=C2=A0For information on where GRUB should be installed on PC BIOS platform=
s,<br>
=C2=A0@pxref{BIOS installation}.<br>
<br>
=C2=A0In order to install GRUB under a UNIX-like OS (such<br>
-as @sc{gnu}), invoke the program @command{grub-install} (@pxref{Invoking<b=
r>
-grub-install}) as the superuser (@dfn{root}).<br>
+as @sc{gnu}), invoke the program @command{grub2-install} (@pxref{Invoking<=
br>
+grub2-install}) as the superuser (@dfn{root}).<br>
<br>
=C2=A0The usage is basically very simple. You only need to specify one<br>
=C2=A0argument to the program, namely, where to install the boot loader. Th=
e<br>
@@ -650,13 +650,13 @@ For example, under Linux the following will install G=
RUB into the MBR<br>
=C2=A0of the first IDE disk:<br>
<br>
=C2=A0@example<br>
-# @kbd{grub-install /dev/sda}<br>
+# @kbd{grub2-install /dev/sda}<br>
=C2=A0@end example<br>
<br>
=C2=A0Likewise, under GNU/Hurd, this has the same effect:<br>
<br>
=C2=A0@example<br>
-# @kbd{grub-install /dev/hd0}<br>
+# @kbd{grub2-install /dev/hd0}<br>
=C2=A0@end example<br>
<br>
=C2=A0But all the above examples assume that GRUB should put images under<b=
r>
@@ -670,7 +670,7 @@ boot floppy with a filesystem. Here is an example:<br>
=C2=A0# @kbd{mke2fs /dev/fd0}<br>
=C2=A0# @kbd{mount -t ext2 /dev/fd0 /mnt}<br>
=C2=A0# @kbd{mkdir /mnt/boot}<br>
-# @kbd{grub-install --boot-directory=3D/mnt/boot /dev/fd0}<br>
+# @kbd{grub2-install --boot-directory=3D/mnt/boot /dev/fd0}<br>
=C2=A0# @kbd{umount /mnt}<br>
=C2=A0@end group<br>
=C2=A0@end example<br>
@@ -682,30 +682,37 @@ floppy instead of exposing the USB drive as a hard di=
sk (they call it<br>
=C2=A0@example<br>
=C2=A0# @kbd{losetup /dev/loop0 /dev/sdb1}<br>
=C2=A0# @kbd{mount /dev/loop0 /mnt/usb}<br>
-# @kbd{grub-install --boot-directory=3D/mnt/usb/bugbios --force --allow-fl=
oppy /dev/loop0}<br>
+# @kbd{grub2-install --boot-directory=3D/mnt/usb/bugbios --force --allow-f=
loppy /dev/loop0}<br>
=C2=A0@end example<br>
<br>
=C2=A0This install doesn&#39;t conflict with standard install as long as th=
ey are in<br>
=C2=A0separate directories.<br>
<br>
+Note that @command{grub2-install} is actually just a shell script and the<=
br>
+real task is done by other tools such as @command{grub2-mkimage}. Therefor=
e,<br>
+you may run those commands directly to install GRUB, without using<br>
+@command{grub2-install}. Don&#39;t do that, however, unless you are very f=
amiliar<br>
+with the internals of GRUB. Installing a boot loader on a running OS may b=
e<br>
+extremely dangerous.<br>
+<br>
=C2=A0On EFI systems for fixed disk install you have to mount EFI System Pa=
rtition.<br>
=C2=A0If you mount it at @file{/boot/efi} then you don&#39;t need any speci=
al arguments:<br>
<br>
=C2=A0@example<br>
-# @kbd{grub-install}<br>
+# @kbd{grub2-install}<br>
=C2=A0@end example<br>
<br>
=C2=A0Otherwise you need to specify where your EFI System partition is moun=
ted:<br>
<br>
=C2=A0@example<br>
-# @kbd{grub-install --efi-directory=3D/mnt/efi}<br>
+# @kbd{grub2-install --efi-directory=3D/mnt/efi}<br>
=C2=A0@end example<br>
<br>
=C2=A0For removable installs you have to use @option{--removable} and speci=
fy both<br>
=C2=A0@option{--boot-directory} and @option{--efi-directory}:<br>
<br>
=C2=A0@example<br>
-# @kbd{grub-install --efi-directory=3D/mnt/usb --boot-directory=3D/mnt/usb=
/boot --removable}<br>
+# @kbd{grub2-install --efi-directory=3D/mnt/usb --boot-directory=3D/mnt/us=
b/boot --removable}<br>
=C2=A0@end example<br>
<br>
=C2=A0@node Making a GRUB bootable CD-ROM<br>
@@ -725,10 +732,10 @@ usually also need to include a configuration file @fi=
le{grub.cfg} and some<br>
=C2=A0other GRUB modules.<br>
<br>
=C2=A0To make a simple generic GRUB rescue CD, you can use the<br>
-@command{grub-mkrescue} program (@pxref{Invoking grub-mkrescue}):<br>
+@command{grub2-mkrescue} program (@pxref{Invoking grub2-mkrescue}):<br>
<br>
=C2=A0@example<br>
-$ @kbd{grub-mkrescue -o grub.iso}<br>
+$ @kbd{grub2-mkrescue -o grub.iso}<br>
=C2=A0@end example<br>
<br>
=C2=A0You will often need to include other files in your image. To do this,=
 first<br>
@@ -751,7 +758,7 @@ directory @file{iso/}.<br>
=C2=A0Finally, make the image:<br>
<br>
=C2=A0@example<br>
-$ @kbd{grub-mkrescue -o grub.iso iso}<br>
+$ @kbd{grub2-mkrescue -o grub.iso iso}<br>
=C2=A0@end example<br>
<br>
=C2=A0This produces a file named @file{grub.iso}, which then can be burned<=
br>
@@ -767,7 +774,7 @@ storage devices.<br>
=C2=A0@node Device map<br>
=C2=A0@section The map between BIOS drives and OS devices<br>
<br>
-If the device map file exists, the GRUB utilities (@command{grub-probe},<b=
r>
+If the device map file exists, the GRUB utilities (@command{grub2-probe},<=
br>
=C2=A0etc.) read it to map BIOS drives to OS devices.=C2=A0 This file consi=
sts of lines<br>
=C2=A0like this:<br>
<br>
@@ -1269,23 +1276,23 @@ need to write the whole thing by hand.<br>
=C2=A0@node Simple configuration<br>
=C2=A0@section Simple configuration handling<br>
<br>
-The program @command{grub-mkconfig} (@pxref{Invoking grub-mkconfig})<br>
+The program @command{grub2-mkconfig} (@pxref{Invoking grub2-mkconfig})<br>
=C2=A0generates @file{grub.cfg} files suitable for most cases.=C2=A0 It is =
suitable for<br>
=C2=A0use when upgrading a distribution, and will discover available kernel=
s and<br>
=C2=A0attempt to generate menu entries for them.<br>
<br>
-@command{grub-mkconfig} does have some limitations.=C2=A0 While adding ext=
ra<br>
+@command{grub2-mkconfig} does have some limitations.=C2=A0 While adding ex=
tra<br>
=C2=A0custom menu entries to the end of the list can be done by editing<br>
-@file{/etc/grub.d/40_custom} or creating @file{/boot/grub/custom.cfg},<br>
+@file{/etc/grub.d/40_custom} or creating @file{/boot/grub2/custom.cfg},<br=
>
=C2=A0changing the order of menu entries or changing their titles may requi=
re<br>
=C2=A0making complex changes to shell scripts stored in @file{/etc/grub.d/}=
.=C2=A0 This<br>
=C2=A0may be improved in the future.=C2=A0 In the meantime, those who feel =
that it<br>
=C2=A0would be easier to write @file{grub.cfg} directly are encouraged to d=
o so<br>
=C2=A0(@pxref{Booting}, and @ref{Shell-like scripting}), and to disable any=
 system<br>
-provided by their distribution to automatically run @command{grub-mkconfig=
}.<br>
+provided by their distribution to automatically run @command{grub2-mkconfi=
g}.<br>
<br>
=C2=A0The file @file{/etc/default/grub} controls the operation of<br>
-@command{grub-mkconfig}.=C2=A0 It is sourced by a shell script, and so mus=
t be<br>
+@command{grub2-mkconfig}.=C2=A0 It is sourced by a shell script, and so mu=
st be<br>
=C2=A0valid POSIX shell input; normally, it will just be a sequence of<br>
=C2=A0@samp{KEY=3Dvalue} lines, but if the value contains spaces or other s=
pecial<br>
=C2=A0characters then it must be quoted.=C2=A0 For example:<br>
@@ -1323,7 +1330,7 @@ works it&#39;s not recommended since titles often con=
tain unstable device names<br>
=C2=A0and may be translated<br>
<br>
=C2=A0If you set this to @samp{saved}, then the default menu entry will be =
that<br>
-saved by @samp{GRUB_SAVEDEFAULT} or @command{grub-set-default}.=C2=A0 This=
 relies on<br>
+saved by @samp{GRUB_SAVEDEFAULT} or @command{grub2-set-default}.=C2=A0 Thi=
s relies on<br>
=C2=A0the environment block, which may not be available in all situations<b=
r>
=C2=A0(@pxref{Environment block}).<br>
<br>
@@ -1334,7 +1341,7 @@ If this option is set to @samp{true}, then, when an e=
ntry is selected, save<br>
=C2=A0it as a new default entry for use by future runs of GRUB.=C2=A0 This =
is only<br>
=C2=A0useful if @samp{GRUB_DEFAULT=3Dsaved}; it is a separate option becaus=
e<br>
=C2=A0@samp{GRUB_DEFAULT=3Dsaved} is useful without this option, in conjunc=
tion with<br>
-@command{grub-set-default}.=C2=A0 Unset by default.<br>
+@command{grub2-set-default}.=C2=A0 Unset by default.<br>
=C2=A0This option relies on the environment block, which may not be availab=
le in<br>
=C2=A0all situations (@pxref{Environment block}).<br>
<br>
@@ -1481,15 +1488,15 @@ intel-uc.img intel-ucode.img amd-uc.img amd-ucode.i=
mg early_ucode.cpio microcode<br>
=C2=A0@end example<br>
<br>
=C2=A0@item GRUB_DISABLE_LINUX_UUID<br>
-Normally, @command{grub-mkconfig} will generate menu entries that use<br>
+Normally, @command{grub2-mkconfig} will generate menu entries that use<br>
=C2=A0universally-unique identifiers (UUIDs) to identify the root filesyste=
m to<br>
=C2=A0the Linux kernel, using a @samp{root=3DUUID=3D...} kernel parameter.=
=C2=A0 This is<br>
=C2=A0usually more reliable, but in some cases it may not be appropriate.=
=C2=A0 To<br>
=C2=A0disable the use of UUIDs, set this option to @samp{true}.<br>
<br>
=C2=A0@item GRUB_DISABLE_LINUX_PARTUUID<br>
-If @command{grub-mkconfig} cannot identify the root filesystem via its<br>
-universally-unique indentifier (UUID), @command{grub-mkconfig} can use the=
 UUID<br>
+If @command{grub2-mkconfig} cannot identify the root filesystem via its<br=
>
+universally-unique indentifier (UUID), @command{grub2-mkconfig} can use th=
e UUID<br>
=C2=A0of the partition containing the filesystem to identify the root files=
ystem to<br>
=C2=A0the Linux kernel via a @samp{root=3DPARTUUID=3D...} kernel parameter.=
=C2=A0 This is not<br>
=C2=A0as reliable as using the filesystem UUID, but is more reliable than u=
sing the<br>
@@ -1503,7 +1510,7 @@ If this option is set to @samp{true}, disable the gen=
eration of recovery<br>
=C2=A0mode menu entries.<br>
<br>
=C2=A0@item GRUB_DISABLE_UUID<br>
-Normally, @command{grub-mkconfig} will generate menu entries that use<br>
+Normally, @command{grub2-mkconfig} will generate menu entries that use<br>
=C2=A0universally-unique identifiers (UUIDs) to identify various filesystem=
s to<br>
=C2=A0search for files.=C2=A0 This is usually more reliable, but in some ca=
ses it may<br>
=C2=A0not be appropriate.=C2=A0 To disable this use of UUIDs, set this opti=
on to<br>
@@ -1514,12 +1521,12 @@ not be appropriate.=C2=A0 To disable this use of UU=
IDs, set this option to<br>
=C2=A0@item GRUB_VIDEO_BACKEND<br>
=C2=A0If graphical video support is required, either because the @samp{gfxt=
erm}<br>
=C2=A0graphical terminal is in use or because @samp{GRUB_GFXPAYLOAD_LINUX} =
is set,<br>
-then @command{grub-mkconfig} will normally load all available GRUB video<b=
r>
+then @command{grub2-mkconfig} will normally load all available GRUB video<=
br>
=C2=A0drivers and use the one most appropriate for your hardware.=C2=A0 If =
you need to<br>
=C2=A0override this for some reason, then you can set this option.<br>
<br>
-After @command{grub-install} has been run, the available video drivers are=
<br>
-listed in @file{/boot/grub/video.lst}.<br>
+After @command{grub2-install} has been run, the available video drivers ar=
e<br>
+listed in @file{/boot/grub2/video.lst}.<br>
<br>
=C2=A0@item GRUB_GFXMODE<br>
=C2=A0Set the resolution used on the @samp{gfxterm} graphical terminal.=C2=
=A0 Note that<br>
@@ -1552,20 +1559,20 @@ boot sequence.=C2=A0 If you have problems, set this=
 option to @samp{text} and<br>
=C2=A0GRUB will tell Linux to boot in normal text mode.<br>
<br>
=C2=A0@item GRUB_DISABLE_OS_PROBER<br>
-The @command{grub-mkconfig} has a feature to use the external<br>
+The @command{grub2-mkconfig} has a feature to use the external<br>
=C2=A0@command{os-prober} program to discover other operating systems insta=
lled on<br>
=C2=A0the same machine and generate appropriate menu entries for them. It i=
s disabled<br>
=C2=A0by default since automatic and silent execution of @command{os-prober=
}, and<br>
=C2=A0creating boot entries based on that data, is a potential attack vecto=
r. Set<br>
=C2=A0this option to @samp{false} to enable this feature in the<br>
-@command{grub-mkconfig} command.<br>
+@command{grub2-mkconfig} command.<br>
<br>
=C2=A0@item GRUB_OS_PROBER_SKIP_LIST<br>
=C2=A0List of space-separated FS UUIDs of filesystems to be ignored from os=
-prober<br>
=C2=A0output. For efi chainloaders it&#39;s &lt;UUID&gt;@@&lt;EFI FILE&gt;<=
br>
<br>
=C2=A0@item GRUB_DISABLE_SUBMENU<br>
-Normally, @command{grub-mkconfig} will generate top level menu entry for<b=
r>
+Normally, @command{grub2-mkconfig} will generate top level menu entry for<=
br>
=C2=A0the kernel with highest version number and put all other found kernel=
s<br>
=C2=A0or alternative menu entries for recovery mode in submenu. For entries=
 returned<br>
=C2=A0by @command{os-prober} first entry will be put on top level and all o=
thers<br>
@@ -1573,11 +1580,11 @@ in submenu. If this option is set to @samp{true}, f=
lat menu with all entries<br>
=C2=A0on top level will be generated instead. Changing this option will req=
uire<br>
=C2=A0changing existing values of @samp{GRUB_DEFAULT}, @samp{fallback} (@px=
ref{fallback})<br>
=C2=A0and @samp{default} (@pxref{default}) environment variables as well as=
 saved<br>
-default entry using @command{grub-set-default} and value used with<br>
-@command{grub-reboot}.<br>
+default entry using @command{grub2-set-default} and value used with<br>
+@command{grub2-reboot}.<br>
<br>
=C2=A0@item GRUB_ENABLE_CRYPTODISK<br>
-If set to @samp{y}, @command{grub-mkconfig} and @command{grub-install} wil=
l<br>
+If set to @samp{y}, @command{grub2-mkconfig} and @command{grub2-install} w=
ill<br>
=C2=A0check for encrypted disks and generate additional commands needed to =
access<br>
=C2=A0them during boot.=C2=A0 Note that in this case unattended boot is not=
 possible<br>
=C2=A0because GRUB will wait for passphrase to unlock encrypted container.<=
br>
@@ -1636,7 +1643,7 @@ confusing @samp{GRUB_TIMEOUT_STYLE=3Dcountdown} or<br=
>
<br>
=C2=A0@end table<br>
<br>
-For more detailed customisation of @command{grub-mkconfig}&#39;s output, y=
ou may<br>
+For more detailed customisation of @command{grub2-mkconfig}&#39;s output, =
you may<br>
=C2=A0edit the scripts in @file{/etc/grub.d} directly.<br>
=C2=A0@file{/etc/grub.d/40_custom} is particularly useful for adding entire=
 custom<br>
=C2=A0menu entries; simply type the menu entries you want to add at the end=
 of<br>
@@ -1644,14 +1651,14 @@ that file, making sure to leave at least the first =
two lines intact.<br>
<br>
=C2=A0@node Root Identifcation Heuristics<br>
=C2=A0@section Root Identifcation Heuristics<br>
-If the target operating system uses the Linux kernel, @command{grub-mkconf=
ig}<br>
+If the target operating system uses the Linux kernel, @command{grub2-mkcon=
fig}<br>
=C2=A0attempts to identify the root file system via a heuristic algoirthm.=
=C2=A0 This<br>
=C2=A0algorithm selects the identification method of the root file system b=
y<br>
=C2=A0considering three factors.=C2=A0 The first is if an initrd for the ta=
rget operating<br>
=C2=A0system is also present.=C2=A0 The second is @samp{GRUB_DISABLE_LINUX_=
UUID} and if set<br>
-to @samp{true}, prevents @command{grub-mkconfig} from identifying the root=
 file<br>
+to @samp{true}, prevents @command{grub2-mkconfig} from identifying the roo=
t file<br>
=C2=A0system by its UUID.=C2=A0 The third is @samp{GRUB_DISABLE_LINUX_PARTU=
UID} and if set<br>
-to @samp{true}, prevents @command{grub-mkconfig} from identifying the root=
 file<br>
+to @samp{true}, prevents @command{grub2-mkconfig} from identifying the roo=
t file<br>
=C2=A0system via the UUID of its enclosing partition.=C2=A0 If the variable=
s are assigned<br>
=C2=A0any other value, that value is considered equivalent to @samp{false}.=
=C2=A0 The<br>
=C2=A0variables are also considered to be set to @samp{false} if they are n=
ot set.<br>
@@ -1661,18 +1668,18 @@ filesystem to the initrd.=C2=A0 Most initrd images =
determine the root file system by<br>
=C2=A0checking the Linux kernel&#39;s command-line for the @samp{root} key =
and use its<br>
=C2=A0value as the identification method of the root file system.=C2=A0 To =
improve the<br>
=C2=A0reliability of booting, most initrd images also allow the root file s=
ystem to be<br>
-identified by its UUID.=C2=A0 Because of this behavior, the @command{grub-=
mkconfig}<br>
+identified by its UUID.=C2=A0 Because of this behavior, the @command{grub2=
-mkconfig}<br>
=C2=A0command will set @samp{root} to @samp{root=3DUUID=3D...} to provide t=
he initrd with<br>
=C2=A0the filesystem UUID of the root file system.<br>
<br>
=C2=A0If no initrd is detected or @samp{GRUB_DISABLE_LINUX_UUID} is set to =
@samp{true}<br>
-then @command{grub-command} will identify the root filesystem by setting t=
he<br>
+then @command{grub2-command} will identify the root filesystem by setting =
the<br>
=C2=A0kernel command-line variable @samp{root} to @samp{root=3DPARTUUID=3D.=
..} unless<br>
=C2=A0@samp{GRUB_DISABLE_LINUX_PARTUUID} is also set to @samp{true}.=C2=A0 =
If<br>
=C2=A0@samp{GRUB_DISABLE_LINUX_PARTUUID} is also set to @samp{true},<br>
-@command{grub-command} will identify by its Linux device name.<br>
+@command{grub2-command} will identify by its Linux device name.<br>
<br>
-The following table summarizes the behavior of the @command{grub-mkconfig}=
<br>
+The following table summarizes the behavior of the @command{grub2-mkconfig=
}<br>
=C2=A0command.<br>
<br>
=C2=A0@multitable {detected} {GRUB_DISABLE_LINUX_PARTUUID} {GRUB_DISABLE_LI=
NUX_UUID} {Linux Root}<br>
@@ -1900,7 +1907,7 @@ images as well.<br>
=C2=A0Mount this partition on/mnt/boot and disable GRUB in all OSes and man=
ually<br>
=C2=A0install self-compiled latest GRUB with:<br>
<br>
-@code{grub-install --boot-directory=3D/mnt/boot /dev/sda}<br>
+@code{grub2-install --boot-directory=3D/mnt/boot /dev/sda}<br>
<br>
=C2=A0In all the OSes install GRUB tools but disable installing GRUB in boo=
tsector,<br>
=C2=A0so you&#39;ll have menu.lst and grub.cfg available for use. Also disa=
ble os-prober<br>
@@ -1910,20 +1917,20 @@ use by setting:<br>
<br>
=C2=A0in /etc/default/grub<br>
<br>
-Then write a grub.cfg (/mnt/boot/grub/grub.cfg):<br>
+Then write a grub.cfg (/mnt/boot/grub2/grub.cfg):<br>
<br>
=C2=A0@example<br>
<br>
=C2=A0menuentry &quot;OS using grub2&quot; @{<br>
=C2=A0 =C2=A0 insmod xfs<br>
=C2=A0 =C2=A0 search --set=3Droot --label OS1 --hint hd0,msdos8<br>
-=C2=A0 =C2=A0configfile /boot/grub/grub.cfg<br>
+=C2=A0 =C2=A0configfile /boot/grub2/grub.cfg<br>
=C2=A0@}<br>
<br>
=C2=A0menuentry &quot;OS using grub2-legacy&quot; @{<br>
=C2=A0 =C2=A0 insmod ext2<br>
=C2=A0 =C2=A0 search --set=3Droot --label OS2 --hint hd0,msdos6<br>
-=C2=A0 =C2=A0legacy_configfile /boot/grub/menu.lst<br>
+=C2=A0 =C2=A0legacy_configfile /boot/grub2/menu.lst<br>
=C2=A0@}<br>
<br>
=C2=A0menuentry &quot;Windows XP&quot; @{<br>
@@ -1986,15 +1993,15 @@ GRUB supports embedding a configuration file direct=
ly into the core image,<br>
=C2=A0so that it is loaded before entering normal mode.=C2=A0 This is usefu=
l, for<br>
=C2=A0example, when it is not straightforward to find the real configuratio=
n file,<br>
=C2=A0or when you need to debug problems with loading that file.<br>
-@command{grub-install} uses this feature when it is not using BIOS disk<br=
>
+@command{grub2-install} uses this feature when it is not using BIOS disk<b=
r>
=C2=A0functions or when installing to a different disk from the one contain=
ing<br>
=C2=A0@file{/boot/grub}, in which case it needs to use the @command{search}=
<br>
=C2=A0command (@pxref{search}) to find @file{/boot/grub}.<br>
<br>
=C2=A0To embed a configuration file, use the @option{-c} option to<br>
-@command{grub-mkimage}.=C2=A0 The file is copied into the core image, so i=
t may<br>
+@command{grub2-mkimage}.=C2=A0 The file is copied into the core image, so =
it may<br>
=C2=A0reside anywhere on the file system, and may be removed after running<=
br>
-@command{grub-mkimage}.<br>
+@command{grub2-mkimage}.<br>
<br>
=C2=A0After the embedded configuration file (if any) is executed, GRUB will=
 load<br>
=C2=A0the @samp{normal} module (@pxref{normal}), which will then read the r=
eal<br>
@@ -2029,13 +2036,13 @@ included in the core image:<br>
=C2=A0@example<br>
=C2=A0@group<br>
=C2=A0search.fs_label grub root<br>
-if [ -e /boot/grub/example/test1.cfg ]; then<br>
+if [ -e /boot/grub2/example/test1.cfg ]; then<br>
=C2=A0 =C2=A0 =C2=A0set prefix=3D($root)/boot/grub<br>
-=C2=A0 =C2=A0 configfile /boot/grub/example/test1.cfg<br>
+=C2=A0 =C2=A0 configfile /boot/grub2/example/test1.cfg<br>
=C2=A0else<br>
-=C2=A0 =C2=A0 if [ -e /boot/grub/example/test2.cfg ]; then<br>
+=C2=A0 =C2=A0 if [ -e /boot/grub2/example/test2.cfg ]; then<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0set prefix=3D($root)/boot/grub<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 configfile /boot/grub/example/test2.cfg<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 configfile /boot/grub2/example/test2.cfg<br>
=C2=A0 =C2=A0 =C2=A0else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0echo &quot;Could not find an example conf=
iguration file!&quot;<br>
=C2=A0 =C2=A0 =C2=A0fi<br>
@@ -2559,7 +2566,7 @@ grub-mknetdir --net-directory=3D/srv/tftp --subdir=3D=
/boot/grub -d /usr/lib/grub/i38<br>
=C2=A0@end group<br>
=C2=A0@end example<br>
<br>
-Then follow instructions printed out by grub-mknetdir on configuring your =
DHCP<br>
+Then follow instructions printed out by grub2-mknetdir on configuring your=
 DHCP<br>
=C2=A0server.<br>
<br>
=C2=A0The grub.cfg file is placed in the same directory as the path output =
by<br>
@@ -2762,7 +2769,7 @@ team are:<br>
=C2=A0@end table<br>
<br>
=C2=A0To take full advantage of this function, install GRUB into the MBR<br=
>
-(@pxref{Installing GRUB using grub-install}).<br>
+(@pxref{Installing GRUB using grub2-install}).<br>
<br>
=C2=A0If you have a laptop which has a similar feature and not in the above=
 list<br>
=C2=A0could you figure your address and contribute?<br>
@@ -2823,7 +2830,7 @@ bytes.<br>
=C2=A0The sole function of @file{boot.img} is to read the first sector of t=
he core<br>
=C2=A0image from a local disk and jump to it.=C2=A0 Because of the size res=
triction,<br>
=C2=A0@file{boot.img} cannot understand any file system structure, so<br>
-@command{grub-install} hardcodes the location of the first sector of the<b=
r>
+@command{grub2-install} hardcodes the location of the first sector of the<=
br>
=C2=A0core image into @file{boot.img} when installing GRUB.<br>
<br>
=C2=A0@item diskboot.img<br>
@@ -2853,7 +2860,7 @@ images.<br>
<br>
=C2=A0@item core.img<br>
=C2=A0This is the core image of GRUB.=C2=A0 It is built dynamically from th=
e kernel<br>
-image and an arbitrary list of modules by the @command{grub-mkimage}<br>
+image and an arbitrary list of modules by the @command{grub2-mkimage}<br>
=C2=A0program.=C2=A0 Usually, it contains enough modules to access @file{/b=
oot/grub},<br>
=C2=A0and loads everything else (including menu handling, the ability to lo=
ad<br>
=C2=A0target operating systems, and so on) from the file system at run-time=
.=C2=A0 The<br>
@@ -2905,7 +2912,7 @@ GRUB 2 has no single Stage 2 image.=C2=A0 Instead, it=
 loads modules from<br>
=C2=A0In GRUB 2, images for booting from CD-ROM drives are now constructed =
using<br>
=C2=A0@file{cdboot.img} and @file{core.img}, making sure that the core imag=
e<br>
=C2=A0contains the @samp{iso9660} module.=C2=A0 It is usually best to use t=
he<br>
-@command{grub-mkrescue} program for this.<br>
+@command{grub2-mkrescue} program for this.<br>
<br>
=C2=A0@item nbgrub<br>
=C2=A0There is as yet no equivalent for @file{nbgrub} in GRUB 2; it was use=
d by<br>
@@ -3073,8 +3080,8 @@ There are two ways to specify files, by @dfn{absolute=
 file name} and by<br>
<br>
=C2=A0An absolute file name resembles a Unix absolute file name, using<br>
=C2=A0@samp{/} for the directory separator (not @samp{\} as in DOS). One<br=
>
-example is @samp{(hd0,1)/boot/grub/grub.cfg}. This means the file<br>
-@file{/boot/grub/grub.cfg} in the first partition of the first hard<br>
+example is @samp{(hd0,1)/boot/grub2/grub.cfg}. This means the file<br>
+@file{/boot/grub2/grub.cfg} in the first partition of the first hard<br>
=C2=A0disk. If you omit the device name in an absolute file name, GRUB uses=
<br>
=C2=A0GRUB&#39;s @dfn{root device} implicitly. So if you set the root devic=
e to,<br>
=C2=A0say, @samp{(hd1,1)} by the command @samp{set root=3D(hd1,1)} (@pxref{=
set}),<br>
@@ -3082,8 +3089,8 @@ then @code{/boot/kernel} is the same as @code{(hd1,1)=
/boot/kernel}.<br>
<br>
=C2=A0On ZFS filesystem the first path component must be<br>
=C2=A0@var{volume}@samp{@@}[@var{snapshot}].<br>
-So @samp{/rootvol@@snap-129/boot/grub/grub.cfg} refers to file<br>
-@samp{/boot/grub/grub.cfg} in snapshot of volume @samp{rootvol} with name<=
br>
+So @samp{/rootvol@@snap-129/boot/grub2/grub.cfg} refers to file<br>
+@samp{/boot/grub2/grub.cfg} in snapshot of volume @samp{rootvol} with name=
<br>
=C2=A0@samp{snap-129}.=C2=A0 Trailing @samp{@@} after volume name is mandat=
ory even if<br>
=C2=A0snapshot name is omitted.<br>
<br>
@@ -3502,7 +3509,7 @@ The more recent release of Minix would then be identi=
fied as<br>
=C2=A0@samp{other&gt;minix&gt;minix-3.4.0}.<br>
<br>
=C2=A0This variable is often set by @samp{GRUB_DEFAULT} (@pxref{Simple<br>
-configuration}), @command{grub-set-default}, or @command{grub-reboot}.<br>
+configuration}), @command{grub2-set-default}, or @command{grub2-reboot}.<b=
r>
<br>
<br>
=C2=A0@node fallback<br>
@@ -3592,7 +3599,7 @@ If this variable is set, it names the language code t=
hat the<br>
=C2=A0example, French would be named as @samp{fr}, and Simplified Chinese a=
s<br>
=C2=A0@samp{zh_CN}.<br>
<br>
-@command{grub-mkconfig} (@pxref{Simple configuration}) will try to set a<b=
r>
+@command{grub2-mkconfig} (@pxref{Simple configuration}) will try to set a<=
br>
=C2=A0reasonable default for this variable based on the system locale.<br>
<br>
<br>
@@ -3600,10 +3607,10 @@ reasonable default for this variable based on the s=
ystem locale.<br>
=C2=A0@subsection locale_dir<br>
<br>
=C2=A0If this variable is set, it names the directory where translation fil=
es may<br>
-be found (@pxref{gettext}), usually @file{/boot/grub/locale}.=C2=A0 Otherw=
ise,<br>
+be found (@pxref{gettext}), usually @file{/boot/grub2/locale}.=C2=A0 Other=
wise,<br>
=C2=A0internationalization is disabled.<br>
<br>
-@command{grub-mkconfig} (@pxref{Simple configuration}) will set a reasonab=
le<br>
+@command{grub2-mkconfig} (@pxref{Simple configuration}) will set a reasona=
ble<br>
=C2=A0default for this variable if internationalization is needed and any<b=
r>
=C2=A0translation files are available.<br>
<br>
@@ -3740,7 +3747,7 @@ input.=C2=A0 The default is not to pause output.<br>
<br>
=C2=A0The location of the @samp{/boot/grub} directory as an absolute file n=
ame<br>
=C2=A0(@pxref{File name syntax}).=C2=A0 This is normally set by GRUB at sta=
rtup based<br>
-on information provided by @command{grub-install}.=C2=A0 GRUB modules are<=
br>
+on information provided by @command{grub2-install}.=C2=A0 GRUB modules are=
<br>
=C2=A0dynamically loaded from this directory, so it must be set correctly i=
n order<br>
=C2=A0for many parts of GRUB to work.<br>
<br>
@@ -3852,17 +3859,17 @@ GRUB provides an ``environment block&#39;&#39; whic=
h can be used to save a small<br>
=C2=A0amount of state.<br>
<br>
=C2=A0The environment block is a preallocated 1024-byte file, which normall=
y lives<br>
-in @file{/boot/grub/grubenv} (although you should not assume this).=C2=A0 =
At boot<br>
+in @file{/boot/grub2/grubenv} (although you should not assume this).=C2=A0=
 At boot<br>
=C2=A0time, the @command{load_env} command (@pxref{load_env}) loads environ=
ment<br>
=C2=A0variables from it, and the @command{save_env} (@pxref{save_env}) comm=
and<br>
=C2=A0saves environment variables to it.=C2=A0 From a running system, the<b=
r>
-@command{grub-editenv} utility can be used to edit the environment block.<=
br>
+@command{grub2-editenv} utility can be used to edit the environment block.=
<br>
<br>
=C2=A0For safety reasons, this storage is only available when installed on =
a plain<br>
=C2=A0disk (no LVM or RAID), using a non-checksumming filesystem (no ZFS), =
and<br>
=C2=A0using BIOS or EFI functions (no ATA, USB or IEEE1275).<br>
<br>
-@command{grub-mkconfig} uses this facility to implement<br>
+@command{grub2-mkconfig} uses this facility to implement<br>
=C2=A0@samp{GRUB_SAVEDEFAULT} (@pxref{Simple configuration}).<br>
<br>
=C2=A0@node Modules<br>
@@ -4924,7 +4931,7 @@ Translate @var{string} into the current language.<br>
<br>
=C2=A0The current language code is stored in the @samp{lang} variable in GR=
UB&#39;s<br>
=C2=A0environment (@pxref{lang}).=C2=A0 Translation files in MO format are =
read from<br>
-@samp{locale_dir} (@pxref{locale_dir}), usually @file{/boot/grub/locale}.<=
br>
+@samp{locale_dir} (@pxref{locale_dir}), usually @file{/boot/grub2/locale}.=
<br>
=C2=A0@end deffn<br>
<br>
<br>
@@ -5276,7 +5283,7 @@ Define a user named @var{user} with password @var{cle=
ar-password}.<br>
<br>
=C2=A0@deffn Command password_pbkdf2 user hashed-password<br>
=C2=A0Define a user named @var{user} with password hash @var{hashed-passwor=
d}.<br>
-Use @command{grub-mkpasswd-pbkdf2} (@pxref{Invoking grub-mkpasswd-pbkdf2})=
<br>
+Use @command{grub2-mkpasswd-pbkdf2} (@pxref{Invoking grub2-mkpasswd-pbkdf2=
})<br>
=C2=A0to generate password hashes.=C2=A0 @xref{Security}.<br>
=C2=A0@end deffn<br>
<br>
@@ -6402,8 +6409,8 @@ The @samp{password} (@pxref{password}) and @samp{pass=
word_pbkdf2}<br>
=C2=A0which has an associated password.=C2=A0 @samp{password} sets the pass=
word in<br>
=C2=A0plain text, requiring @file{grub.cfg} to be secure; @samp{password_pb=
kdf2}<br>
=C2=A0sets the password hashed using the Password-Based Key Derivation Func=
tion<br>
-(RFC 2898), requiring the use of @command{grub-mkpasswd-pbkdf2}<br>
-(@pxref{Invoking grub-mkpasswd-pbkdf2}) to generate password hashes.<br>
+(RFC 2898), requiring the use of @command{grub2-mkpasswd-pbkdf2}<br>
+(@pxref{Invoking grub2-mkpasswd-pbkdf2}) to generate password hashes.<br>
<br>
=C2=A0In order to enable authentication support, the @samp{superusers} envi=
ronment<br>
=C2=A0variable must be set to a list of usernames, separated by any of spac=
es,<br>
@@ -6448,7 +6455,7 @@ menuentry &quot;May be run by user1 or a superuser&qu=
ot; --users user1 @{<br>
=C2=A0@end group<br>
=C2=A0@end example<br>
<br>
-The @command{grub-mkconfig} program does not yet have built-in support for=
<br>
+The @command{grub2-mkconfig} program does not yet have built-in support fo=
r<br>
=C2=A0generating configuration files with authentication.=C2=A0 You can use=
<br>
=C2=A0@file{/etc/grub.d/40_custom} to add simple superuser authentication, =
by<br>
=C2=A0adding @kbd{set superusers=3D} and @kbd{password} or @kbd{password_pb=
kdf2}<br>
@@ -6474,8 +6481,18 @@ validation fails, then file @file{foo} cannot be ope=
ned.=C2=A0 This failure<br>
=C2=A0may halt or otherwise impact the boot process.<br>
<br>
=C2=A0An initial trusted public key can be embedded within the GRUB @file{c=
ore.img}<br>
-using the @code{--pubkey} option to @command{grub-install}<br>
-(@pxref{Invoking grub-install}).<br>
+using the @code{--pubkey} option to @command{grub2-install}<br>
+(@pxref{Invoking grub2-install}).<br>
+<br>
+@comment Unfortunately --pubkey is not yet supported by grub2-install,<br>
+@comment but we should not bring up internal detail grub2-mkimage here<br>
+@comment in the user guide (as opposed to developer&#39;s manual).<br>
+<br>
+@comment An initial trusted public key can be embedded within the GRUB<br>
+@comment @file{core.img} using the @code{--pubkey} option to<br>
+@comment @command{grub2-mkimage} (@pxref{Invoking grub2-install}).=C2=A0 P=
resently it<br>
+@comment is necessary to write a custom wrapper around @command{grub2-mkim=
age}<br>
+@comment using the @code{--grub-mkimage} flag to @command{grub2-install}.<=
br>
<br>
=C2=A0GRUB uses GPG-style detached signatures (meaning that a file<br>
=C2=A0@file{foo.sig} will be produced when file @file{foo} is signed), and<=
br>
@@ -6495,8 +6512,8 @@ gpg --detach-sign /path/to/file<br>
=C2=A0For successful validation of all of GRUB&#39;s subcomponents and the<=
br>
=C2=A0loaded OS kernel, they must all be signed.=C2=A0 One way to accomplis=
h this<br>
=C2=A0is the following (after having already produced the desired<br>
-@file{grub.cfg} file, e.g., by running @command{grub-mkconfig}<br>
-(@pxref{Invoking grub-mkconfig}):<br>
+@file{grub.cfg} file, e.g., by running @command{grub2-mkconfig}<br>
+(@pxref{Invoking grub2-mkconfig}):<br>
<br>
=C2=A0@example<br>
=C2=A0@group<br>
@@ -6518,7 +6535,7 @@ See also: @ref{check_signatures}, @ref{verify_detache=
d}, @ref{trust},<br>
=C2=A0Note that internally signature enforcement is controlled by setting<b=
r>
=C2=A0the environment variable @code{check_signatures} equal to<br>
=C2=A0@code{enforce}.=C2=A0 Passing one or more @code{--pubkey} options to<=
br>
-@command{grub-mkimage} implicitly defines @code{check_signatures}<br>
+@command{grub2-mkimage} implicitly defines @code{check_signatures}<br>
=C2=A0equal to @code{enforce} in @file{core.img} prior to processing any<br=
>
=C2=A0configuration files.<br>
<br>
@@ -6566,7 +6583,7 @@ UTF-8 strings as comma-separated values (CSV). See<br=
>
=C2=A0@uref{<a href=3D"https://github.com/rhboot/shim/blob/main/SBAT.md" re=
l=3D"noreferrer noreferrer" target=3D"_blank">https://github.com/rhboot/shi=
m/blob/main/SBAT.md</a>} for more details.<br>
<br>
=C2=A0To add a data section containing the SBAT information into the binary=
, the<br>
-@option{--sbat} option of @command{grub-mkimage} command should be used. T=
he content<br>
+@option{--sbat} option of @command{grub2-mkimage} command should be used. =
The content<br>
=C2=A0of a CSV file, encoded with UTF-8, is copied as is to the .sbat data =
section into<br>
=C2=A0the generated EFI binary. The CSV file can be stored anywhere on the =
file system.<br>
<br>
@@ -6977,10 +6994,10 @@ Required files are:<br>
<br>
=C2=A0GRUB&#39;s normal start-up procedure involves setting the @samp{prefi=
x}<br>
=C2=A0environment variable to a value set in the core image by<br>
-@command{grub-install}, setting the @samp{root} variable to match, loading=
<br>
+@command{grub2-install}, setting the @samp{root} variable to match, loadin=
g<br>
=C2=A0the @samp{normal} module from the prefix, and running the @samp{norma=
l}<br>
=C2=A0command (@pxref{normal}).=C2=A0 This command is responsible for readi=
ng<br>
-@file{/boot/grub/grub.cfg}, running the menu, and doing all the useful<br>
+@file{/boot/grub2/grub.cfg}, running the menu, and doing all the useful<br=
>
=C2=A0things GRUB is supposed to do.<br>
<br>
=C2=A0If, instead, you only get a rescue shell, this usually means that GRU=
B<br>
@@ -7006,8 +7023,8 @@ normal<br>
<br>
=C2=A0However, any problem that leaves you in the rescue shell probably mea=
ns that<br>
=C2=A0GRUB was not correctly installed.=C2=A0 It may be more useful to try =
to reinstall<br>
-it properly using @kbd{grub-install @var{device}} (@pxref{Invoking<br>
-grub-install}).=C2=A0 When doing this, there are a few things to remember:=
<br>
+it properly using @kbd{grub2-install @var{device}} (@pxref{Invoking<br>
+grub2-install}).=C2=A0 When doing this, there are a few things to remember=
:<br>
<br>
=C2=A0@itemize @bullet{}<br>
=C2=A0@item<br>
@@ -7019,7 +7036,7 @@ is usually better to use UUIDs or file system labels =
and avoid depending on<br>
=C2=A0drive ordering entirely.<br>
<br>
=C2=A0@item<br>
-At least on BIOS systems, if you tell @command{grub-install} to install GR=
UB<br>
+At least on BIOS systems, if you tell @command{grub2-install} to install G=
RUB<br>
=C2=A0to a partition but GRUB has already been installed in the master boot=
<br>
=C2=A0record, then the GRUB installation in the partition will be ignored.<=
br>
<br>
@@ -7054,33 +7071,33 @@ bootability on other machines.<br>
=C2=A0@chapter User-space utilities<br>
<br>
=C2=A0@menu<br>
-* Invoking grub-install::=C2=A0 =C2=A0 =C2=A0 =C2=A0How to use the GRUB in=
staller<br>
-* Invoking grub-mkconfig::=C2=A0 =C2=A0 =C2=A0 Generate a GRUB configurati=
on file<br>
-* Invoking grub-mkpasswd-pbkdf2::<br>
+* Invoking grub2-install::=C2=A0 =C2=A0 =C2=A0 =C2=A0How to use the GRUB i=
nstaller<br>
+* Invoking grub2-mkconfig::=C2=A0 =C2=A0 =C2=A0 Generate a GRUB configurat=
ion file<br>
+* Invoking grub2-mkpasswd-pbkdf2::<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Generate GRUB password hashes<=
br>
-* Invoking grub-mkrelpath::=C2=A0 =C2=A0 =C2=A0Make system path relative t=
o its root<br>
-* Invoking grub-mkrescue::=C2=A0 =C2=A0 =C2=A0 Make a GRUB rescue image<br=
>
-* Invoking grub-mount::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Mount a file syst=
em using GRUB<br>
-* Invoking grub-probe::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Probe device info=
rmation for GRUB<br>
-* Invoking grub-script-check::=C2=A0 Check GRUB script file for syntax err=
ors<br>
+* Invoking grub2-mkrelpath::=C2=A0 =C2=A0 =C2=A0Make system path relative =
to its root<br>
+* Invoking grub2-mkrescue::=C2=A0 =C2=A0 =C2=A0 Make a GRUB rescue image<b=
r>
+* Invoking grub2-mount::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Mount a file sys=
tem using GRUB<br>
+* Invoking grub2-probe::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Probe device inf=
ormation for GRUB<br>
+* Invoking grub2-script-check::=C2=A0 Check GRUB script file for syntax er=
rors<br>
=C2=A0@end menu<br>
<br>
<br>
-@node Invoking grub-install<br>
-@section Invoking grub-install<br>
+@node Invoking grub2-install<br>
+@section Invoking grub2-install<br>
<br>
-The program @command{grub-install} generates a GRUB core image using<br>
-@command{grub-mkimage} and installs it on your system.=C2=A0 You must spec=
ify the<br>
+The program @command{grub2-install} generates a GRUB core image using<br>
+@command{grub2-mkimage} and installs it on your system.=C2=A0 You must spe=
cify the<br>
=C2=A0device name on which you want to install GRUB, like this:<br>
<br>
=C2=A0@example<br>
-grub-install @var{install_device}<br>
+grub2-install @var{install_device}<br>
=C2=A0@end example<br>
<br>
=C2=A0The device name @var{install_device} is an OS device name or a GRUB<b=
r>
=C2=A0device name.<br>
<br>
-@command{grub-install} accepts the following options:<br>
+@command{grub2-install} accepts the following options:<br>
<br>
=C2=A0@table @option<br>
=C2=A0@item --help<br>
@@ -7096,13 +7113,13 @@ separate partition or a removable disk.<br>
=C2=A0If this option is not specified then it defaults to @file{/boot}, so<=
br>
<br>
=C2=A0@example<br>
-@kbd{grub-install /dev/sda}<br>
+@kbd{grub2-install /dev/sda}<br>
=C2=A0@end example<br>
<br>
=C2=A0is equivalent to<br>
<br>
=C2=A0@example<br>
-@kbd{grub-install --boot-directory=3D/boot/ /dev/sda}<br>
+@kbd{grub2-install --boot-directory=3D/boot/ /dev/sda}<br>
=C2=A0@end example<br>
<br>
=C2=A0Here is an example in which you have a separate @dfn{boot} partition =
which is <br>
@@ -7110,16 +7127,16 @@ mounted on<br>
=C2=A0@file{/mnt/boot}:<br>
<br>
=C2=A0@example<br>
-@kbd{grub-install --boot-directory=3D/mnt/boot /dev/sdb}<br>
+@kbd{grub2-install --boot-directory=3D/mnt/boot /dev/sdb}<br>
=C2=A0@end example<br>
<br>
=C2=A0@item --recheck<br>
-Recheck the device map, even if @file{/boot/grub/device.map} already<br>
+Recheck the device map, even if @file{/boot/grub2/device.map} already<br>
=C2=A0exists. You should use this option whenever you add/remove a disk<br>
=C2=A0into/from your computer.<br>
<br>
=C2=A0@item --no-rs-codes<br>
-By default on x86 BIOS systems, @command{grub-install} will use some<br>
+By default on x86 BIOS systems, @command{grub2-install} will use some<br>
=C2=A0extra space in the bootloader embedding area for Reed-Solomon<br>
=C2=A0error-correcting codes. This enables GRUB to still boot successfully<=
br>
=C2=A0if some blocks are corrupted.=C2=A0 The exact amount of protection of=
fered<br>
@@ -7132,17 +7149,17 @@ installation}) where GRUB does not reside in any un=
partitioned space<br>
=C2=A0outside of the MBR.=C2=A0 Disable the Reed-Solomon codes with this op=
tion.<br>
=C2=A0@end table<br>
<br>
-@node Invoking grub-mkconfig<br>
-@section Invoking grub-mkconfig<br>
+@node Invoking grub2-mkconfig<br>
+@section Invoking grub2-mkconfig<br>
<br>
-The program @command{grub-mkconfig} generates a configuration file for GRU=
B<br>
+The program @command{grub2-mkconfig} generates a configuration file for GR=
UB<br>
=C2=A0(@pxref{Simple configuration}).<br>
<br>
=C2=A0@example<br>
-grub-mkconfig -o /boot/grub/grub.cfg<br>
+grub2-mkconfig -o /boot/grub2/grub.cfg<br>
=C2=A0@end example<br>
<br>
-@command{grub-mkconfig} accepts the following options:<br>
+@command{grub2-mkconfig} accepts the following options:<br>
<br>
=C2=A0@table @option<br>
=C2=A0@item --help<br>
@@ -7158,17 +7175,17 @@ it to standard output.<br>
=C2=A0@end table<br>
<br>
<br>
-@node Invoking grub-mkpasswd-pbkdf2<br>
-@section Invoking grub-mkpasswd-pbkdf2<br>
+@node Invoking grub2-mkpasswd-pbkdf2<br>
+@section Invoking grub2-mkpasswd-pbkdf2<br>
<br>
-The program @command{grub-mkpasswd-pbkdf2} generates password hashes for<b=
r>
+The program @command{grub2-mkpasswd-pbkdf2} generates password hashes for<=
br>
=C2=A0GRUB (@pxref{Security}).<br>
<br>
=C2=A0@example<br>
-grub-mkpasswd-pbkdf2<br>
+grub2-mkpasswd-pbkdf2<br>
=C2=A0@end example<br>
<br>
-@command{grub-mkpasswd-pbkdf2} accepts the following options:<br>
+@command{grub2-mkpasswd-pbkdf2} accepts the following options:<br>
<br>
=C2=A0@table @option<br>
=C2=A0@item -c @var{number}<br>
@@ -7186,23 +7203,23 @@ Length of the salt.=C2=A0 Defaults to 64.<br>
=C2=A0@end table<br>
<br>
<br>
-@node Invoking grub-mkrelpath<br>
-@section Invoking grub-mkrelpath<br>
+@node Invoking grub2-mkrelpath<br>
+@section Invoking grub2-mkrelpath<br>
<br>
-The program @command{grub-mkrelpath} makes a file system path relative to<=
br>
+The program @command{grub2-mkrelpath} makes a file system path relative to=
<br>
=C2=A0the root of its containing file system.=C2=A0 For instance, if @file{=
/usr} is a<br>
=C2=A0mount point, then:<br>
<br>
=C2=A0@example<br>
-$ @kbd{grub-mkrelpath /usr/share/grub/unicode.pf2}<br>
+$ @kbd{grub2-mkrelpath /usr/share/grub/unicode.pf2}<br>
=C2=A0@samp{/share/grub/unicode.pf2}<br>
=C2=A0@end example<br>
<br>
=C2=A0This is mainly used internally by other GRUB utilities such as<br>
-@command{grub-mkconfig} (@pxref{Invoking grub-mkconfig}), but may<br>
+@command{grub2-mkconfig} (@pxref{Invoking grub2-mkconfig}), but may<br>
=C2=A0occasionally also be useful for debugging.<br>
<br>
-@command{grub-mkrelpath} accepts the following options:<br>
+@command{grub2-mkrelpath} accepts the following options:<br>
<br>
=C2=A0@table @option<br>
=C2=A0@item --help<br>
@@ -7213,17 +7230,17 @@ Print the version number of GRUB and exit.<br>
=C2=A0@end table<br>
<br>
<br>
-@node Invoking grub-mkrescue<br>
-@section Invoking grub-mkrescue<br>
+@node Invoking grub2-mkrescue<br>
+@section Invoking grub2-mkrescue<br>
<br>
-The program @command{grub-mkrescue} generates a bootable GRUB rescue image=
<br>
+The program @command{grub2-mkrescue} generates a bootable GRUB rescue imag=
e<br>
=C2=A0(@pxref{Making a GRUB bootable CD-ROM}).<br>
<br>
=C2=A0@example<br>
-grub-mkrescue -o grub.iso<br>
+grub2-mkrescue -o grub.iso<br>
=C2=A0@end example<br>
<br>
-All arguments not explicitly listed as @command{grub-mkrescue} options are=
<br>
+All arguments not explicitly listed as @command{grub2-mkrescue} options ar=
e<br>
=C2=A0passed on directly to @command{xorriso} in @command{mkisofs} emulatio=
n mode.<br>
=C2=A0Options passed to @command{xorriso} will normally be interpreted as<b=
r>
=C2=A0@command{mkisofs} options; if the option @samp{--} is used, then anyt=
hing<br>
@@ -7235,10 +7252,10 @@ commonly used to add extra files to the image:<br>
=C2=A0@example<br>
=C2=A0mkdir -p disk/boot/grub<br>
=C2=A0@r{(add extra files to @file{disk/boot/grub})}<br>
-grub-mkrescue -o grub.iso disk<br>
+grub2-mkrescue -o grub.iso disk<br>
=C2=A0@end example<br>
<br>
-@command{grub-mkrescue} accepts the following options:<br>
+@command{grub2-mkrescue} accepts the following options:<br>
<br>
=C2=A0@table @option<br>
=C2=A0@item --help<br>
@@ -7266,15 +7283,15 @@ Use @var{file} as the @command{xorriso} program, ra=
ther than the built-in<br>
=C2=A0default.<br>
<br>
=C2=A0@item --grub-mkimage=3D@var{file}<br>
-Use @var{file} as the @command{grub-mkimage} program, rather than the<br>
+Use @var{file} as the @command{grub2-mkimage} program, rather than the<br>
=C2=A0built-in default.<br>
=C2=A0@end table<br>
<br>
<br>
-@node Invoking grub-mount<br>
-@section Invoking grub-mount<br>
+@node Invoking grub2-mount<br>
+@section Invoking grub2-mount<br>
<br>
-The program @command{grub-mount} performs a read-only mount of any file<br=
>
+The program @command{grub2-mount} performs a read-only mount of any file<b=
r>
=C2=A0system or file system image that GRUB understands, using GRUB&#39;s f=
ile system<br>
=C2=A0drivers via FUSE.=C2=A0 (It is only available if FUSE development fil=
es were<br>
=C2=A0present when GRUB was built.)=C2=A0 This has a number of uses:<br>
@@ -7306,13 +7323,13 @@ even if nobody has yet written a FUSE module specif=
ically for that file<br>
=C2=A0system type.<br>
=C2=A0@end itemize<br>
<br>
-Using @command{grub-mount} is normally as simple as:<br>
+Using @command{grub2-mount} is normally as simple as:<br>
<br>
=C2=A0@example<br>
-grub-mount /dev/sda1 /mnt<br>
+grub2-mount /dev/sda1 /mnt<br>
=C2=A0@end example<br>
<br>
-@command{grub-mount} must be given one or more images and a mount point as=
<br>
+@command{grub2-mount} must be given one or more images and a mount point a=
s<br>
=C2=A0non-option arguments (if it is given more than one image, it will tre=
at them<br>
=C2=A0as a RAID set), and also accepts the following options:<br>
<br>
@@ -7334,13 +7351,13 @@ Show debugging output for conditions matching @var{=
string}.<br>
=C2=A0@item -K prompt|@var{file}<br>
=C2=A0@itemx --zfs-key=3Dprompt|@var{file}<br>
=C2=A0Load a ZFS encryption key.=C2=A0 If you use @samp{prompt} as the argu=
ment,<br>
-@command{grub-mount} will read a passphrase from the terminal; otherwise, =
it<br>
+@command{grub2-mount} will read a passphrase from the terminal; otherwise,=
 it<br>
=C2=A0will read key material from the specified file.<br>
<br>
=C2=A0@item -r @var{device}<br>
=C2=A0@itemx --root=3D@var{device}<br>
=C2=A0Set the GRUB root device to @var{device}.=C2=A0 You do not normally n=
eed to set<br>
-this; @command{grub-mount} will automatically set the root device to the<b=
r>
+this; @command{grub2-mount} will automatically set the root device to the<=
br>
=C2=A0root of the supplied file system.<br>
<br>
=C2=A0If @var{device} is just a number, then it will be treated as a partit=
ion<br>
@@ -7349,7 +7366,7 @@ an entire disk in @file{disk.img}, then you can use t=
his command to mount<br>
=C2=A0its second partition:<br>
<br>
=C2=A0@example<br>
-grub-mount -r 2 disk.img mount-point<br>
+grub2-mount -r 2 disk.img mount-point<br>
=C2=A0@end example<br>
<br>
=C2=A0@item -v<br>
@@ -7358,18 +7375,18 @@ Print verbose messages.<br>
=C2=A0@end table<br>
<br>
<br>
-@node Invoking grub-probe<br>
-@section Invoking grub-probe<br>
+@node Invoking grub2-probe<br>
+@section Invoking grub2-probe<br>
<br>
-The program @command{grub-probe} probes device information for a given pat=
h<br>
+The program @command{grub2-probe} probes device information for a given pa=
th<br>
=C2=A0or device.<br>
<br>
=C2=A0@example<br>
-grub-probe --target=3Dfs /boot/grub<br>
-grub-probe --target=3Ddrive --device /dev/sda1<br>
+grub2-probe --target=3Dfs /boot/grub<br>
+grub2-probe --target=3Ddrive --device /dev/sda1<br>
=C2=A0@end example<br>
<br>
-@command{grub-probe} must be given a path or device as a non-option<br>
+@command{grub2-probe} must be given a path or device as a non-option<br>
=C2=A0argument, and also accepts the following options:<br>
<br>
=C2=A0@table @option<br>
@@ -7382,16 +7399,16 @@ Print the version number of GRUB and exit.<br>
=C2=A0@item -d<br>
=C2=A0@itemx --device<br>
=C2=A0If this option is given, then the non-option argument is a system dev=
ice<br>
-name (such as @samp{/dev/sda1}), and @command{grub-probe} will print<br>
+name (such as @samp{/dev/sda1}), and @command{grub2-probe} will print<br>
=C2=A0information about that device.=C2=A0 If it is not given, then the non=
-option<br>
=C2=A0argument is a filesystem path (such as @samp{/boot/grub}), and<br>
-@command{grub-probe} will print information about the device containing th=
at<br>
+@command{grub2-probe} will print information about the device containing t=
hat<br>
=C2=A0part of the filesystem.<br>
<br>
=C2=A0@item -m @var{file}<br>
=C2=A0@itemx --device-map=3D@var{file}<br>
=C2=A0Use @var{file} as the device map (@pxref{Device map}) rather than the=
<br>
-default, usually @samp{/boot/grub/device.map}.<br>
+default, usually @samp{/boot/grub2/device.map}.<br>
<br>
=C2=A0@item -t @var{target}<br>
=C2=A0@itemx --target=3D@var{target}<br>
@@ -7444,19 +7461,19 @@ Print verbose messages.<br>
=C2=A0@end table<br>
<br>
<br>
-@node Invoking grub-script-check<br>
-@section Invoking grub-script-check<br>
+@node Invoking grub2-script-check<br>
+@section Invoking grub2-script-check<br>
<br>
-The program @command{grub-script-check} takes a GRUB script file<br>
+The program @command{grub2-script-check} takes a GRUB script file<br>
=C2=A0(@pxref{Shell-like scripting}) and checks it for syntax errors, simil=
ar to<br>
=C2=A0commands such as @command{sh -n}.=C2=A0 It may take a @var{path} as a=
 non-option<br>
=C2=A0argument; if none is supplied, it will read from standard input.<br>
<br>
=C2=A0@example<br>
-grub-script-check /boot/grub/grub.cfg<br>
+grub2-script-check /boot/grub2/grub.cfg<br>
=C2=A0@end example<br>
<br>
-@command{grub-script-check} accepts the following options:<br>
+@command{grub2-script-check} accepts the following options:<br>
<br>
=C2=A0@table @option<br>
=C2=A0@item --help<br>
diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c<br>
index 465a8e74e..b1d399d37 100644<br>
--- a/grub-core/kern/misc.c<br>
+++ b/grub-core/kern/misc.c<br>
@@ -1303,7 +1303,7 @@ void __attribute__ ((noreturn))<br>
=C2=A0grub_abort (void)<br>
=C2=A0{<br>
=C2=A0#ifndef GRUB_UTIL<br>
-#if defined(__i386__) || defined(__x86_64__)<br>
+#if (defined(__i386__) || defined(__x86_64__)) &amp;&amp; !defined(GRUB_MA=
CHINE_EMU)<br>
=C2=A0 =C2=A0grub_backtrace();<br>
=C2=A0#endif<br>
=C2=A0#endif<br>
-- <br>
2.46.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000106ab50623f00da3--


--===============5740688759123760685==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5740688759123760685==--

