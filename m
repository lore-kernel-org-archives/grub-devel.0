Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cuxrH-0003i5-5X
	for mharc-grub-devel@gnu.org; Mon, 03 Apr 2017 05:01:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56149)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cuxr9-0003gd-4f
	for grub-devel@gnu.org; Mon, 03 Apr 2017 05:01:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cuxr1-0006YF-Il
	for grub-devel@gnu.org; Mon, 03 Apr 2017 05:00:59 -0400
Received: from mail-yb0-x235.google.com ([2607:f8b0:4002:c09::235]:36388)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cuxr1-0006Xc-Ar
	for grub-devel@gnu.org; Mon, 03 Apr 2017 05:00:51 -0400
Received: by mail-yb0-x235.google.com with SMTP id i124so28504458ybc.3
	for <grub-devel@gnu.org>; Mon, 03 Apr 2017 02:00:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=OaTxMnY3kAwT6y6C44EywBPLS5izCueeK2Au8a6GgWc=;
	b=ct8YUpynbGSU1LTHo/h6U2VFhficnR8YXm0HfwkEC3egPQ+046zNkFBxIGnGnQl3ri
	vB7UohrJfhOL7qsuU1sqO7J7PltD6BX9K0ZKbIcICsg4acsbTFqSl3f3iJ8M1OOJAh6u
	qG7rrNLwCG2C6JwMSJAJgf2X8O8h09jPdwmPubKxr9mx/O96D1hdahXoocN3YmuyIZAp
	0NdmNEkD2DKBoSOVT6krqCkg3rG5IjtY+XsDU3WqscNK8dtkZMP++NhbYTOdI3znvsSp
	g64dYc7K+FzrSP9VeHH53AFMaMWvA4+UXy7M+syF+pLqPUi2/+ohw8/Zre25FWOHvw20
	4gew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=OaTxMnY3kAwT6y6C44EywBPLS5izCueeK2Au8a6GgWc=;
	b=PCxr0cTeqrzdi3o1gwdCNyDmStUlSxa+GMMNbF/70Y0MZUc9Gy2lEJCUeBODotKEq4
	vnT9urG1nPO0wp0rhQFOL64GXo7nHVSHV3eeORhwkfb4vqplHG8mQysxNwAkArORDz9/
	sEQuDU1NfgsjwekuHudPy4j0QfD7zJQcCu/Bou2YJgCMkJi0lT+A4qz4OvACj6iPgbiV
	4Y+DKN90ls5GoDDoSqVsnjE+CMrrLUCayYGuHx7M3IvgKkUeX4ZWgWEe0rV5MHjKMbwk
	Yi9qHm+0n6Z2XHlJxrC5YD5y03c5MxZ/B1L3FYo7nXbITcbD/M345HbwciZn/9eGK/Ao
	fxOQ==
X-Gm-Message-State: AFeK/H3DQEpywvY5D4HWp/vn7yuQ0cmk5VyPENV0GeUavitn151VRMT21To7yCZrMJZL7eZEyiM3zcxAoLoclA==
X-Received: by 10.129.163.139 with SMTP id a133mr12951405ywh.28.1491210050276; 
	Mon, 03 Apr 2017 02:00:50 -0700 (PDT)
MIME-Version: 1.0
References: <1490978427-11107-1-git-send-email-arvidjaar@gmail.com>
In-Reply-To: <1490978427-11107-1-git-send-email-arvidjaar@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 03 Apr 2017 09:00:39 +0000
Message-ID: <CAEaD8JOZasq_7fcpJ0j1YDbZ-QsHVXHmys+nmAX3FY83UtHc9Q@mail.gmail.com>
Subject: Re: [PATCH] i386, x86_64, ppc: fix switch fallthrough cases with GCC7
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c1295a25512f3054c3f657d
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::235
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
X-List-Received-Date: Mon, 03 Apr 2017 09:01:05 -0000

--94eb2c1295a25512f3054c3f657d
Content-Type: text/plain; charset=UTF-8

Go ahead

On Fri, Mar 31, 2017, 06:41 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> In util/getroot and efidisk slightly modify exitsing comment to mostly
> retain it but still make GCC7 compliant with respect to fall through
> annotation.
>
> In grub-core/lib/xzembed/xz_dec_lzma2.c it adds same comments as
> upstream.
>
> In grub-core/tests/setjmp_tets.c declare functions as "noreturn" to
> suppress GCC7 warning.
>
> In grub-core/gnulib/regexec.c use new __attribute__, because existing
> annotation is not recognized by GCC7 parser (which requires that comment
> immediately precedes case statement).
>
> Otherwise add FALLTHROUGH comment.
>
> Closes: 50598
>
> ---
>  grub-core/commands/hdparm.c           | 1 +
>  grub-core/commands/nativedisk.c       | 1 +
>  grub-core/disk/cryptodisk.c           | 1 +
>  grub-core/disk/efi/efidisk.c          | 2 +-
>  grub-core/efiemu/mm.c                 | 1 +
>  grub-core/gdb/cstub.c                 | 1 +
>  grub-core/gnulib/regexec.c            | 3 +++
>  grub-core/lib/xzembed/xz_dec_lzma2.c  | 4 ++++
>  grub-core/lib/xzembed/xz_dec_stream.c | 6 ++++++
>  grub-core/loader/i386/linux.c         | 3 +++
>  grub-core/tests/setjmp_test.c         | 5 ++++-
>  grub-core/video/ieee1275.c            | 1 +
>  grub-core/video/readers/jpeg.c        | 1 +
>  util/getroot.c                        | 2 +-
>  util/grub-install.c                   | 1 +
>  util/grub-mkimagexx.c                 | 1 +
>  util/grub-mount.c                     | 1 +
>  17 files changed, 32 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/commands/hdparm.c b/grub-core/commands/hdparm.c
> index f6b178e..d3fa966 100644
> --- a/grub-core/commands/hdparm.c
> +++ b/grub-core/commands/hdparm.c
> @@ -328,6 +328,7 @@ grub_cmd_hdparm (grub_extcmd_context_t ctxt, int argc,
> char **args)
>           ata = ((struct grub_scsi *) disk->data)->data;
>           break;
>         }
> +      /* FALLTHROUGH */
>      default:
>        grub_disk_close (disk);
>        return grub_error (GRUB_ERR_IO, "not an ATA device");
> diff --git a/grub-core/commands/nativedisk.c
> b/grub-core/commands/nativedisk.c
> index 345f97c..2f56a87 100644
> --- a/grub-core/commands/nativedisk.c
> +++ b/grub-core/commands/nativedisk.c
> @@ -79,6 +79,7 @@ get_uuid (const char *name, char **uuid, int getnative)
>      case GRUB_DISK_DEVICE_XEN:
>        if (getnative)
>         break;
> +      /* FALLTHROUGH */
>
>        /* Virtual disks.  */
>        /* GRUB dynamically generated files.  */
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index 1e03a09..bd60a66 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -282,6 +282,7 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *dev,
>           break;
>         case GRUB_CRYPTODISK_MODE_IV_PLAIN64:
>           iv[1] = grub_cpu_to_le32 (sector >> 32);
> +         /* FALLTHROUGH */
>         case GRUB_CRYPTODISK_MODE_IV_PLAIN:
>           iv[0] = grub_cpu_to_le32 (sector & 0xFFFFFFFF);
>           break;
> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
> index e66b35d..5d2400f 100644
> --- a/grub-core/disk/efi/efidisk.c
> +++ b/grub-core/disk/efi/efidisk.c
> @@ -224,7 +224,7 @@ name_devices (struct grub_efidisk_data *devices)
>             {
>             case GRUB_EFI_HARD_DRIVE_DEVICE_PATH_SUBTYPE:
>               is_hard_drive = 1;
> -             /* Fall through by intention.  */
> +             /* Intentionally fall through.  */
>             case GRUB_EFI_CDROM_DEVICE_PATH_SUBTYPE:
>               {
>                 struct grub_efidisk_data *parent, *parent2;
> diff --git a/grub-core/efiemu/mm.c b/grub-core/efiemu/mm.c
> index e606dbf..52a032f 100644
> --- a/grub-core/efiemu/mm.c
> +++ b/grub-core/efiemu/mm.c
> @@ -417,6 +417,7 @@ fill_hook (grub_uint64_t addr, grub_uint64_t size,
> grub_memory_type_t type,
>        default:
>         grub_dprintf ("efiemu",
>                       "Unknown memory type %d. Assuming unusable\n", type);
> +       /* FALLTHROUGH */
>        case GRUB_MEMORY_RESERVED:
>         return grub_efiemu_add_to_mmap (addr, size,
>                                         GRUB_EFI_UNUSABLE_MEMORY);
> diff --git a/grub-core/gdb/cstub.c b/grub-core/gdb/cstub.c
> index c94411b..b64acd7 100644
> --- a/grub-core/gdb/cstub.c
> +++ b/grub-core/gdb/cstub.c
> @@ -336,6 +336,7 @@ grub_gdb_trap (int trap_no)
>         /* sAA..AA: Step one instruction from AA..AA(optional).  */
>         case 's':
>           stepping = 1;
> +         /* FALLTHROUGH */
>
>         /* cAA..AA: Continue at address AA..AA(optional).  */
>         case 'c':
> diff --git a/grub-core/gnulib/regexec.c b/grub-core/gnulib/regexec.c
> index f632cd4..a7776f0 100644
> --- a/grub-core/gnulib/regexec.c
> +++ b/grub-core/gnulib/regexec.c
> @@ -4099,6 +4099,9 @@ check_node_accept (const re_match_context_t *mctx,
> const re_token_t *node,
>      case OP_UTF8_PERIOD:
>        if (ch >= ASCII_CHARS)
>          return false;
> +#if defined __GNUC__ && __GNUC__ >= 7
> +      __attribute__ ((fallthrough));
> +#endif
>        /* FALLTHROUGH */
>  #endif
>      case OP_PERIOD:
> diff --git a/grub-core/lib/xzembed/xz_dec_lzma2.c
> b/grub-core/lib/xzembed/xz_dec_lzma2.c
> index 8a2a118..af7b770 100644
> --- a/grub-core/lib/xzembed/xz_dec_lzma2.c
> +++ b/grub-core/lib/xzembed/xz_dec_lzma2.c
> @@ -1044,6 +1044,8 @@ enum xz_ret xz_dec_lzma2_run(
>
>                         s->lzma2.sequence = SEQ_LZMA_PREPARE;
>
> +               /* Fall through */
> +
>                 case SEQ_LZMA_PREPARE:
>                         if (s->lzma2.compressed < RC_INIT_BYTES)
>                                 return XZ_DATA_ERROR;
> @@ -1054,6 +1056,8 @@ enum xz_ret xz_dec_lzma2_run(
>                         s->lzma2.compressed -= RC_INIT_BYTES;
>                         s->lzma2.sequence = SEQ_LZMA_RUN;
>
> +               /* Fall through */
> +
>                 case SEQ_LZMA_RUN:
>                         /*
>                          * Set dictionary limit to indicate how much we
> want
> diff --git a/grub-core/lib/xzembed/xz_dec_stream.c
> b/grub-core/lib/xzembed/xz_dec_stream.c
> index c16b130..a29751e 100644
> --- a/grub-core/lib/xzembed/xz_dec_stream.c
> +++ b/grub-core/lib/xzembed/xz_dec_stream.c
> @@ -750,6 +750,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct
> xz_buf *b)
>
>                         s->sequence = SEQ_BLOCK_START;
>
> +                       /* FALLTHROUGH */
>                 case SEQ_BLOCK_START:
>                         /* We need one byte of input to continue. */
>                         if (b->in_pos == b->in_size)
> @@ -773,6 +774,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct
> xz_buf *b)
>                         s->temp.pos = 0;
>                         s->sequence = SEQ_BLOCK_HEADER;
>
> +                       /* FALLTHROUGH */
>                 case SEQ_BLOCK_HEADER:
>                         if (!fill_temp(s, b))
>                                 return XZ_OK;
> @@ -783,6 +785,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct
> xz_buf *b)
>
>                         s->sequence = SEQ_BLOCK_UNCOMPRESS;
>
> +                       /* FALLTHROUGH */
>                 case SEQ_BLOCK_UNCOMPRESS:
>                         ret = dec_block(s, b);
>                         if (ret != XZ_STREAM_END)
> @@ -810,6 +813,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct
> xz_buf *b)
>
>                         s->sequence = SEQ_BLOCK_CHECK;
>
> +                       /* FALLTHROUGH */
>                 case SEQ_BLOCK_CHECK:
>                         ret = hash_validate(s, b, 0);
>                         if (ret != XZ_STREAM_END)
> @@ -858,6 +862,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct
> xz_buf *b)
>
>                         s->sequence = SEQ_INDEX_CRC32;
>
> +                       /* FALLTHROUGH */
>                 case SEQ_INDEX_CRC32:
>                         ret = hash_validate(s, b, 1);
>                         if (ret != XZ_STREAM_END)
> @@ -866,6 +871,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct
> xz_buf *b)
>                         s->temp.size = STREAM_HEADER_SIZE;
>                         s->sequence = SEQ_STREAM_FOOTER;
>
> +                       /* FALLTHROUGH */
>                 case SEQ_STREAM_FOOTER:
>                         if (!fill_temp(s, b))
>                                 return XZ_OK;
> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
> index b15b8cc..083f941 100644
> --- a/grub-core/loader/i386/linux.c
> +++ b/grub-core/loader/i386/linux.c
> @@ -984,10 +984,13 @@ grub_cmd_linux (grub_command_t cmd __attribute__
> ((unused)),
>               {
>               case 'g':
>                 shift += 10;
> +               /* FALLTHROUGH */
>               case 'm':
>                 shift += 10;
> +               /* FALLTHROUGH */
>               case 'k':
>                 shift += 10;
> +               /* FALLTHROUGH */
>               default:
>                 break;
>               }
> diff --git a/grub-core/tests/setjmp_test.c b/grub-core/tests/setjmp_test.c
> index 390cb26..604a6ce 100644
> --- a/grub-core/tests/setjmp_test.c
> +++ b/grub-core/tests/setjmp_test.c
> @@ -25,7 +25,10 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  static grub_jmp_buf jmp_point;
>  static int expected, ctr;
>
> -#pragma GCC diagnostic ignored "-Wmissing-noreturn"
> +/* This fixes GCC7 "unintentional fallthrough" warning */
> +static void jmp0 (void) __attribute__ ((noreturn));
> +static void jmp1 (void) __attribute__ ((noreturn));
> +static void jmp2 (void) __attribute__ ((noreturn));
>
>  static void
>  jmp0 (void)
> diff --git a/grub-core/video/ieee1275.c b/grub-core/video/ieee1275.c
> index 0b150ec..17a3dbb 100644
> --- a/grub-core/video/ieee1275.c
> +++ b/grub-core/video/ieee1275.c
> @@ -181,6 +181,7 @@ grub_video_ieee1275_fill_mode_info
> (grub_ieee1275_phandle_t dev,
>      case 32:
>        out->reserved_mask_size = 8;
>        out->reserved_field_pos = 24;
> +      /* FALLTHROUGH */
>
>      case 24:
>        out->red_mask_size = 8;
> diff --git a/grub-core/video/readers/jpeg.c
> b/grub-core/video/readers/jpeg.c
> index c3e0df2..21b0d9d 100644
> --- a/grub-core/video/readers/jpeg.c
> +++ b/grub-core/video/readers/jpeg.c
> @@ -736,6 +736,7 @@ grub_jpeg_decode_jpeg (struct grub_jpeg_data *data)
>         case JPEG_MARKER_SOS:   /* Start Of Scan.  */
>           if (grub_jpeg_decode_sos (data))
>             break;
> +         /* FALLTHROUGH */
>         case JPEG_MARKER_RST0:  /* Restart.  */
>         case JPEG_MARKER_RST1:
>         case JPEG_MARKER_RST2:
> diff --git a/util/getroot.c b/util/getroot.c
> index 92c0d70..847406f 100644
> --- a/util/getroot.c
> +++ b/util/getroot.c
> @@ -99,7 +99,7 @@ grub_util_pull_device (const char *os_dev)
>      {
>      case GRUB_DEV_ABSTRACTION_LVM:
>        grub_util_pull_lvm_by_command (os_dev);
> -      /* Fallthrough in case that lvm-tools are unavailable.  */
> +      /* Fallthrough - in case that lvm-tools are unavailable.  */
>      case GRUB_DEV_ABSTRACTION_LUKS:
>        grub_util_pull_devmapper (os_dev);
>        return;
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 6c89c2b..9074d3e 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -1851,6 +1851,7 @@ main (int argc, char *argv[])
>           free (mach_kernel);
>           break;
>         }
> +      /* FALLTHROUGH */
>      case GRUB_INSTALL_PLATFORM_ARM_EFI:
>      case GRUB_INSTALL_PLATFORM_ARM64_EFI:
>      case GRUB_INSTALL_PLATFORM_IA64_EFI:
> diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
> index f8faae8..e63f148 100644
> --- a/util/grub-mkimagexx.c
> +++ b/util/grub-mkimagexx.c
> @@ -907,6 +907,7 @@ SUFFIX (relocate_addresses) (Elf_Ehdr *e, Elf_Shdr
> *sections,
>
>   + sym->st_value
>
>   - image_target->vaddr_offset));
>                   }
> +               /* FALLTHROUGH */
>                 case R_IA64_LTOFF_FPTR22:
>                   *gpptr = grub_host_to_target64 (addend + sym_addr);
>                   grub_ia64_add_value_to_slot_21 ((grub_addr_t) target,
> diff --git a/util/grub-mount.c b/util/grub-mount.c
> index aca5f82..a25db8a 100644
> --- a/util/grub-mount.c
> +++ b/util/grub-mount.c
> @@ -530,6 +530,7 @@ argp_parser (int key, char *arg, struct argp_state
> *state)
>        if (arg[0] != '-')
>         break;
>
> +    /* FALLTHROUGH */
>      default:
>        if (!arg)
>         return 0;
> --
> tg: (8014b7b..) bug/50598 (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c1295a25512f3054c3f657d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Fri, Mar 31,=
 2017, 06:41 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">ar=
vidjaar@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">In=
 util/getroot and efidisk slightly modify exitsing comment to mostly<br cla=
ss=3D"gmail_msg">
retain it but still make GCC7 compliant with respect to fall through<br cla=
ss=3D"gmail_msg">
annotation.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
In grub-core/lib/xzembed/xz_dec_lzma2.c it adds same comments as<br class=
=3D"gmail_msg">
upstream.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
In grub-core/tests/setjmp_tets.c declare functions as &quot;noreturn&quot; =
to<br class=3D"gmail_msg">
suppress GCC7 warning.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
In grub-core/gnulib/regexec.c use new __attribute__, because existing<br cl=
ass=3D"gmail_msg">
annotation is not recognized by GCC7 parser (which requires that comment<br=
 class=3D"gmail_msg">
immediately precedes case statement).<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Otherwise add FALLTHROUGH comment.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Closes: 50598<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
---<br class=3D"gmail_msg">
=C2=A0grub-core/commands/hdparm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
 1 +<br class=3D"gmail_msg">
=C2=A0grub-core/commands/nativedisk.c=C2=A0 =C2=A0 =C2=A0 =C2=A0| 1 +<br cl=
ass=3D"gmail_msg">
=C2=A0grub-core/disk/cryptodisk.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
 1 +<br class=3D"gmail_msg">
=C2=A0grub-core/disk/efi/efidisk.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2 +-=
<br class=3D"gmail_msg">
=C2=A0grub-core/efiemu/mm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0| 1 +<br class=3D"gmail_msg">
=C2=A0grub-core/gdb/cstub.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0| 1 +<br class=3D"gmail_msg">
=C2=A0grub-core/gnulib/regexec.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
 3 +++<br class=3D"gmail_msg">
=C2=A0grub-core/lib/xzembed/xz_dec_lzma2.c=C2=A0 | 4 ++++<br class=3D"gmail=
_msg">
=C2=A0grub-core/lib/xzembed/xz_dec_stream.c | 6 ++++++<br class=3D"gmail_ms=
g">
=C2=A0grub-core/loader/i386/linux.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 3 ++=
+<br class=3D"gmail_msg">
=C2=A0grub-core/tests/setjmp_test.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 5 ++=
++-<br class=3D"gmail_msg">
=C2=A0grub-core/video/ieee1275.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=
 1 +<br class=3D"gmail_msg">
=C2=A0grub-core/video/readers/jpeg.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 1 +<br cl=
ass=3D"gmail_msg">
=C2=A0util/getroot.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2 +-<br class=3D"gmail_msg">
=C2=A0util/grub-install.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0| 1 +<br class=3D"gmail_msg">
=C2=A0util/grub-mkimagexx.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0| 1 +<br class=3D"gmail_msg">
=C2=A0util/grub-mount.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0| 1 +<br class=3D"gmail_msg">
=C2=A017 files changed, 32 insertions(+), 3 deletions(-)<br class=3D"gmail_=
msg">
<br class=3D"gmail_msg">
diff --git a/grub-core/commands/hdparm.c b/grub-core/commands/hdparm.c<br c=
lass=3D"gmail_msg">
index f6b178e..d3fa966 100644<br class=3D"gmail_msg">
--- a/grub-core/commands/hdparm.c<br class=3D"gmail_msg">
+++ b/grub-core/commands/hdparm.c<br class=3D"gmail_msg">
@@ -328,6 +328,7 @@ grub_cmd_hdparm (grub_extcmd_context_t ctxt, int argc, =
char **args)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ata =3D ((struct grub_scsi *) disk-&gt;d=
ata)-&gt;data;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 /* FALLTHROUGH */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0default:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_close (disk);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_IO, &quot;not an ATA=
 device&quot;);<br class=3D"gmail_msg">
diff --git a/grub-core/commands/nativedisk.c b/grub-core/commands/nativedis=
k.c<br class=3D"gmail_msg">
index 345f97c..2f56a87 100644<br class=3D"gmail_msg">
--- a/grub-core/commands/nativedisk.c<br class=3D"gmail_msg">
+++ b/grub-core/commands/nativedisk.c<br class=3D"gmail_msg">
@@ -79,6 +79,7 @@ get_uuid (const char *name, char **uuid, int getnative)<b=
r class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case GRUB_DISK_DEVICE_XEN:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (getnative)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 /* FALLTHROUGH */<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Virtual disks.=C2=A0 */<br class=3D"gmail_msg=
">
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* GRUB dynamically generated files.=C2=A0 */<br=
 class=3D"gmail_msg">
diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c<br c=
lass=3D"gmail_msg">
index 1e03a09..bd60a66 100644<br class=3D"gmail_msg">
--- a/grub-core/disk/cryptodisk.c<br class=3D"gmail_msg">
+++ b/grub-core/disk/cryptodisk.c<br class=3D"gmail_msg">
@@ -282,6 +282,7 @@ grub_cryptodisk_endecrypt (struct grub_cryptodisk *dev,=
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case GRUB_CRYPTODISK_MODE_IV_PLAIN64:<br class=
=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 iv[1] =3D grub_cpu_to_le32 (sector &gt;&=
gt; 32);<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* FALLTHROUGH */<br class=3D"gmail_msg"=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case GRUB_CRYPTODISK_MODE_IV_PLAIN:<br class=3D=
"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 iv[0] =3D grub_cpu_to_le32 (sector &amp;=
 0xFFFFFFFF);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=3D"gmail_msg">
diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c<br=
 class=3D"gmail_msg">
index e66b35d..5d2400f 100644<br class=3D"gmail_msg">
--- a/grub-core/disk/efi/efidisk.c<br class=3D"gmail_msg">
+++ b/grub-core/disk/efi/efidisk.c<br class=3D"gmail_msg">
@@ -224,7 +224,7 @@ name_devices (struct grub_efidisk_data *devices)<br cla=
ss=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case GRUB_EFI_HARD_DRIVE_DEVICE_P=
ATH_SUBTYPE:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 is_hard_drive =3D 1;<br cl=
ass=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Fall through by intenti=
on.=C2=A0 */<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Intentionally fall thro=
ugh.=C2=A0 */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case GRUB_EFI_CDROM_DEVICE_PATH_S=
UBTYPE:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_efidisk=
_data *parent, *parent2;<br class=3D"gmail_msg">
diff --git a/grub-core/efiemu/mm.c b/grub-core/efiemu/mm.c<br class=3D"gmai=
l_msg">
index e606dbf..52a032f 100644<br class=3D"gmail_msg">
--- a/grub-core/efiemu/mm.c<br class=3D"gmail_msg">
+++ b/grub-core/efiemu/mm.c<br class=3D"gmail_msg">
@@ -417,6 +417,7 @@ fill_hook (grub_uint64_t addr, grub_uint64_t size, grub=
_memory_type_t type,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0default:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;efiemu&quot;,<br class=3D"g=
mail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;Unknown memory type %d. Assuming unusable\n&quot;, type);<br clas=
s=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* FALLTHROUGH */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_MEMORY_RESERVED:<br class=3D"gmail_msg=
">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_efiemu_add_to_mmap (addr, size,<br =
class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_EFI=
_UNUSABLE_MEMORY);<br class=3D"gmail_msg">
diff --git a/grub-core/gdb/cstub.c b/grub-core/gdb/cstub.c<br class=3D"gmai=
l_msg">
index c94411b..b64acd7 100644<br class=3D"gmail_msg">
--- a/grub-core/gdb/cstub.c<br class=3D"gmail_msg">
+++ b/grub-core/gdb/cstub.c<br class=3D"gmail_msg">
@@ -336,6 +336,7 @@ grub_gdb_trap (int trap_no)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* sAA..AA: Step one instruction from AA..AA(op=
tional).=C2=A0 */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case &#39;s&#39;:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 stepping =3D 1;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* FALLTHROUGH */<br class=3D"gmail_msg"=
>
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* cAA..AA: Continue at address AA..AA(optional=
).=C2=A0 */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case &#39;c&#39;:<br class=3D"gmail_msg">
diff --git a/grub-core/gnulib/regexec.c b/grub-core/gnulib/regexec.c<br cla=
ss=3D"gmail_msg">
index f632cd4..a7776f0 100644<br class=3D"gmail_msg">
--- a/grub-core/gnulib/regexec.c<br class=3D"gmail_msg">
+++ b/grub-core/gnulib/regexec.c<br class=3D"gmail_msg">
@@ -4099,6 +4099,9 @@ check_node_accept (const re_match_context_t *mctx, co=
nst re_token_t *node,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case OP_UTF8_PERIOD:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (ch &gt;=3D ASCII_CHARS)<br class=3D"gmail_ms=
g">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return false;<br class=3D"gmail_msg">
+#if defined __GNUC__ &amp;&amp; __GNUC__ &gt;=3D 7<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 __attribute__ ((fallthrough));<br class=3D"gmail_msg"=
>
+#endif<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* FALLTHROUGH */<br class=3D"gmail_msg">
=C2=A0#endif<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case OP_PERIOD:<br class=3D"gmail_msg">
diff --git a/grub-core/lib/xzembed/xz_dec_lzma2.c b/grub-core/lib/xzembed/x=
z_dec_lzma2.c<br class=3D"gmail_msg">
index 8a2a118..af7b770 100644<br class=3D"gmail_msg">
--- a/grub-core/lib/xzembed/xz_dec_lzma2.c<br class=3D"gmail_msg">
+++ b/grub-core/lib/xzembed/xz_dec_lzma2.c<br class=3D"gmail_msg">
@@ -1044,6 +1044,8 @@ enum xz_ret xz_dec_lzma2_run(<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 s-&gt;lzma2.sequence =3D SEQ_LZMA_PREPARE;<br class=3D"gmail_msg=
">
<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Fall through */<=
br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case SEQ_LZMA_PREPA=
RE:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (s-&gt;lzma2.compressed &lt; RC_INIT_BYTES)<br class=3D"gmail=
_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return XZ_DATA_ERROR;<br class=3D"gm=
ail_msg">
@@ -1054,6 +1056,8 @@ enum xz_ret xz_dec_lzma2_run(<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 s-&gt;lzma2.compressed -=3D RC_INIT_BYTES;<br class=3D"gmail_msg=
">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 s-&gt;lzma2.sequence =3D SEQ_LZMA_RUN;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Fall through */<=
br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case SEQ_LZMA_RUN:<=
br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /*<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0* Set dictionary limit to indicate how much we want<br cla=
ss=3D"gmail_msg">
diff --git a/grub-core/lib/xzembed/xz_dec_stream.c b/grub-core/lib/xzembed/=
xz_dec_stream.c<br class=3D"gmail_msg">
index c16b130..a29751e 100644<br class=3D"gmail_msg">
--- a/grub-core/lib/xzembed/xz_dec_stream.c<br class=3D"gmail_msg">
+++ b/grub-core/lib/xzembed/xz_dec_stream.c<br class=3D"gmail_msg">
@@ -750,6 +750,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct xz=
_buf *b)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 s-&gt;sequence =3D SEQ_BLOCK_START;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0/* FALLTHROUGH */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case SEQ_BLOCK_STAR=
T:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* We need one byte of input to continue. */<br class=3D"gmail_m=
sg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (b-&gt;in_pos =3D=3D b-&gt;in_size)<br class=3D"gmail_msg">
@@ -773,6 +774,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct xz=
_buf *b)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 s-&gt;temp.pos =3D 0;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 s-&gt;sequence =3D SEQ_BLOCK_HEADER;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0/* FALLTHROUGH */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case SEQ_BLOCK_HEAD=
ER:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (!fill_temp(s, b))<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return XZ_OK;<br class=3D"gmail_msg"=
>
@@ -783,6 +785,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct xz=
_buf *b)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 s-&gt;sequence =3D SEQ_BLOCK_UNCOMPRESS;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0/* FALLTHROUGH */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case SEQ_BLOCK_UNCO=
MPRESS:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 ret =3D dec_block(s, b);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (ret !=3D XZ_STREAM_END)<br class=3D"gmail_msg">
@@ -810,6 +813,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct xz=
_buf *b)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 s-&gt;sequence =3D SEQ_BLOCK_CHECK;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0/* FALLTHROUGH */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case SEQ_BLOCK_CHEC=
K:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 ret =3D hash_validate(s, b, 0);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (ret !=3D XZ_STREAM_END)<br class=3D"gmail_msg">
@@ -858,6 +862,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct xz=
_buf *b)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 s-&gt;sequence =3D SEQ_INDEX_CRC32;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0/* FALLTHROUGH */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case SEQ_INDEX_CRC3=
2:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 ret =3D hash_validate(s, b, 1);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (ret !=3D XZ_STREAM_END)<br class=3D"gmail_msg">
@@ -866,6 +871,7 @@ static enum xz_ret dec_main(struct xz_dec *s, struct xz=
_buf *b)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 s-&gt;temp.size =3D STREAM_HEADER_SIZE;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 s-&gt;sequence =3D SEQ_STREAM_FOOTER;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0/* FALLTHROUGH */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case SEQ_STREAM_FOO=
TER:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (!fill_temp(s, b))<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return XZ_OK;<br class=3D"gmail_msg"=
>
diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c<=
br class=3D"gmail_msg">
index b15b8cc..083f941 100644<br class=3D"gmail_msg">
--- a/grub-core/loader/i386/linux.c<br class=3D"gmail_msg">
+++ b/grub-core/loader/i386/linux.c<br class=3D"gmail_msg">
@@ -984,10 +984,13 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((un=
used)),<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case &#39;g&#39;:<br class=
=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 shift +=3D 10;<br c=
lass=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* FALLTHROUGH */<b=
r class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case &#39;m&#39;:<br class=
=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 shift +=3D 10;<br c=
lass=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* FALLTHROUGH */<b=
r class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case &#39;k&#39;:<br class=
=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 shift +=3D 10;<br c=
lass=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* FALLTHROUGH */<b=
r class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 default:<br class=3D"gmail=
_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=3D"=
gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
diff --git a/grub-core/tests/setjmp_test.c b/grub-core/tests/setjmp_test.c<=
br class=3D"gmail_msg">
index 390cb26..604a6ce 100644<br class=3D"gmail_msg">
--- a/grub-core/tests/setjmp_test.c<br class=3D"gmail_msg">
+++ b/grub-core/tests/setjmp_test.c<br class=3D"gmail_msg">
@@ -25,7 +25,10 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br class=3D"gmail=
_msg">
=C2=A0static grub_jmp_buf jmp_point;<br class=3D"gmail_msg">
=C2=A0static int expected, ctr;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
-#pragma GCC diagnostic ignored &quot;-Wmissing-noreturn&quot;<br class=3D"=
gmail_msg">
+/* This fixes GCC7 &quot;unintentional fallthrough&quot; warning */<br cla=
ss=3D"gmail_msg">
+static void jmp0 (void) __attribute__ ((noreturn));<br class=3D"gmail_msg"=
>
+static void jmp1 (void) __attribute__ ((noreturn));<br class=3D"gmail_msg"=
>
+static void jmp2 (void) __attribute__ ((noreturn));<br class=3D"gmail_msg"=
>
<br class=3D"gmail_msg">
=C2=A0static void<br class=3D"gmail_msg">
=C2=A0jmp0 (void)<br class=3D"gmail_msg">
diff --git a/grub-core/video/ieee1275.c b/grub-core/video/ieee1275.c<br cla=
ss=3D"gmail_msg">
index 0b150ec..17a3dbb 100644<br class=3D"gmail_msg">
--- a/grub-core/video/ieee1275.c<br class=3D"gmail_msg">
+++ b/grub-core/video/ieee1275.c<br class=3D"gmail_msg">
@@ -181,6 +181,7 @@ grub_video_ieee1275_fill_mode_info (grub_ieee1275_phand=
le_t dev,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case 32:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0out-&gt;reserved_mask_size =3D 8;<br class=3D"gm=
ail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0out-&gt;reserved_field_pos =3D 24;<br class=3D"g=
mail_msg">
+=C2=A0 =C2=A0 =C2=A0 /* FALLTHROUGH */<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case 24:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0out-&gt;red_mask_size =3D 8;<br class=3D"gmail_m=
sg">
diff --git a/grub-core/video/readers/jpeg.c b/grub-core/video/readers/jpeg.=
c<br class=3D"gmail_msg">
index c3e0df2..21b0d9d 100644<br class=3D"gmail_msg">
--- a/grub-core/video/readers/jpeg.c<br class=3D"gmail_msg">
+++ b/grub-core/video/readers/jpeg.c<br class=3D"gmail_msg">
@@ -736,6 +736,7 @@ grub_jpeg_decode_jpeg (struct grub_jpeg_data *data)<br =
class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case JPEG_MARKER_SOS:=C2=A0 =C2=A0/* Start Of S=
can.=C2=A0 */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_jpeg_decode_sos (data))<br clas=
s=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* FALLTHROUGH */<br class=3D"gmail_msg"=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case JPEG_MARKER_RST0:=C2=A0 /* Restart.=C2=A0 =
*/<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case JPEG_MARKER_RST1:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case JPEG_MARKER_RST2:<br class=3D"gmail_msg">
diff --git a/util/getroot.c b/util/getroot.c<br class=3D"gmail_msg">
index 92c0d70..847406f 100644<br class=3D"gmail_msg">
--- a/util/getroot.c<br class=3D"gmail_msg">
+++ b/util/getroot.c<br class=3D"gmail_msg">
@@ -99,7 +99,7 @@ grub_util_pull_device (const char *os_dev)<br class=3D"gm=
ail_msg">
=C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case GRUB_DEV_ABSTRACTION_LVM:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_pull_lvm_by_command (os_dev);<br class=
=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 /* Fallthrough in case that lvm-tools are unavailable=
.=C2=A0 */<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 /* Fallthrough - in case that lvm-tools are unavailab=
le.=C2=A0 */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case GRUB_DEV_ABSTRACTION_LUKS:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_pull_devmapper (os_dev);<br class=3D"g=
mail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br class=3D"gmail_msg">
diff --git a/util/grub-install.c b/util/grub-install.c<br class=3D"gmail_ms=
g">
index 6c89c2b..9074d3e 100644<br class=3D"gmail_msg">
--- a/util/grub-install.c<br class=3D"gmail_msg">
+++ b/util/grub-install.c<br class=3D"gmail_msg">
@@ -1851,6 +1851,7 @@ main (int argc, char *argv[])<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 free (mach_kernel);<br class=3D"gmail_ms=
g">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 /* FALLTHROUGH */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_ARM_EFI:<br class=3D"gmail_m=
sg">
=C2=A0 =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_ARM64_EFI:<br class=3D"gmail=
_msg">
=C2=A0 =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_IA64_EFI:<br class=3D"gmail_=
msg">
diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c<br class=3D"gmai=
l_msg">
index f8faae8..e63f148 100644<br class=3D"gmail_msg">
--- a/util/grub-mkimagexx.c<br class=3D"gmail_msg">
+++ b/util/grub-mkimagexx.c<br class=3D"gmail_msg">
@@ -907,6 +907,7 @@ SUFFIX (relocate_addresses) (Elf_Ehdr *e, Elf_Shdr *sec=
tions,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + sym-&gt;st_value<br class=
=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 - image_target-&gt;vaddr_offs=
et));<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=
=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* FALLTHROUGH */<b=
r class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case R_IA64_LTOFF_F=
PTR22:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 *gpptr =3D g=
rub_host_to_target64 (addend + sym_addr);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ia64_ad=
d_value_to_slot_21 ((grub_addr_t) target,<br class=3D"gmail_msg">
diff --git a/util/grub-mount.c b/util/grub-mount.c<br class=3D"gmail_msg">
index aca5f82..a25db8a 100644<br class=3D"gmail_msg">
--- a/util/grub-mount.c<br class=3D"gmail_msg">
+++ b/util/grub-mount.c<br class=3D"gmail_msg">
@@ -530,6 +530,7 @@ argp_parser (int key, char *arg, struct argp_state *sta=
te)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (arg[0] !=3D &#39;-&#39;)<br class=3D"gmail_m=
sg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 /* FALLTHROUGH */<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0default:<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!arg)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 return 0;<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
tg: (8014b7b..) bug/50598 (depends on: master)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c1295a25512f3054c3f657d--

