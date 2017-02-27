Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ci9Gv-0001OI-20
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2017 19:34:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50401)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ci9Gq-0001OA-U9
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:34:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ci9Go-0003Ql-8p
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:34:32 -0500
Received: from mail-ua0-x242.google.com ([2607:f8b0:400c:c08::242]:34309)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ci9Go-0003Qh-0E
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:34:30 -0500
Received: by mail-ua0-x242.google.com with SMTP id e4so5240741uae.1
	for <grub-devel@gnu.org>; Sun, 26 Feb 2017 16:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=UK99RrIg8gqIkRt2vPCpcCLjWV/mbgN+lGA44Nk4MMg=;
	b=gxoBJBgqQMAS8isXrZFucO+vL4hgcSDcakd8qLcHGM6Jy7ruTWfKYHrECVTfXWLNVd
	jm3m/dJS5YPFw9aV1JyvnnezwK2id+XIhfwa4qBfR4NVFZva31yAwwNo8BlMmX3PdWIz
	Xw3kEe95F+e7psCIXjktJRwilZP7w2fBzOq/DNYv+P1s9OosTalOyKjJw/2ZvK80Hzzt
	z8a/6I4drVYBZC54Iz3VR2c12Z+LUoesGP25i70NbyM2UBLxloeHCtYZxWZ+SLmhDsNR
	xbUy7VBqqIExm9h533w3qJfS6UErbSwIuXKxWL23xmmxPSlCInqY97Kwnnrcvhkk00uW
	fqHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=UK99RrIg8gqIkRt2vPCpcCLjWV/mbgN+lGA44Nk4MMg=;
	b=T+qtP5yHTQSaEtaM7rK9G/zLzuMVPSI5W13Vq9SJJNg51uJInxkIBkZhbQz3CrHdwP
	s32OsZcpCH1sesnTl+WEdXXMPCu7d9Jsx6POrR3U/0NXy9XrHqPP+rXWb9wE0ckXPkM0
	xHbWquy73z+qp+k7Yc4VUwaGELKq78n/81mtB/76l7kJ+NzbJZHZPCs7SXphvvEDnfto
	rEj0SC0cu+8EeIEH39sKOXjjRif6opL3jp7ulTsvXhxCsqGBUOqTvGx2egtJbgXghCMG
	Mk78vz7OWC1chx26auAgcrSGdUo8KhO65vIyFjVW8+0uRf9DUkfM+f1van2RymRZ0++l
	CEtQ==
X-Gm-Message-State: AMke39neW9HYl69A/A8NoMaA4ab8K5ehdlNzJU7rDyLOE9TQiEOfEI5JdcpvxEL0WH1VnFtuYoG8e8SOVB5TKg==
X-Received: by 10.176.23.22 with SMTP id j22mr6348514uaf.168.1488155669194;
	Sun, 26 Feb 2017 16:34:29 -0800 (PST)
MIME-Version: 1.0
References: <20170227002055.5829-1-nvinson234@gmail.com>
	<20170227002055.5829-6-nvinson234@gmail.com>
In-Reply-To: <20170227002055.5829-6-nvinson234@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 27 Feb 2017 00:34:18 +0000
Message-ID: <CAEaD8JPeKCuV=N2fSQNAyELA93J6aN2Z2Ab67E1aoy1bER3hzQ@mail.gmail.com>
Subject: Re: [GRUB PARTUUID PATCH V3 5/5] Harmonize patches
To: The development of GNU GRUB <grub-devel@gnu.org>, skenton@ou.edu
Content-Type: multipart/alternative; boundary=f40304361e2c086b1b0549783ea6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::242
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
X-List-Received-Date: Mon, 27 Feb 2017 00:34:36 -0000

--f40304361e2c086b1b0549783ea6
Content-Type: text/plain; charset=UTF-8

On Sun, Feb 26, 2017, 16:23 Nicholas Vinson <nvinson234@gmail.com> wrote:

> Optional patch.  The goal is to make sure the probe command used in both
> the grub core and the Linux userland use similar methods to read the
> partition GUIDs.  The patch also updates include/grub/gpt_partition.h so
> the GUID type struct can be used for both the type GUID and the
> partition GUID without using any confusing naming.
>
> The patch also includes formatting corrections to make sure all changed
> lines are no longer than 80 columns.
> ---
>  grub-core/commands/probe.c   | 57
> +++++++++++++++++++++++++++++---------------
>  grub-core/disk/ldm.c         |  2 +-
>  grub-core/partmap/gpt.c      |  4 ++--
>  include/grub/gpt_partition.h |  8 +++----
>  util/grub-install.c          |  2 +-
>  util/grub-probe.c            | 41 +++++++++++++------------------
>  6 files changed, 62 insertions(+), 52 deletions(-)
>
> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> index 5dd1a6bc5..d58ee89aa 100644
> --- a/grub-core/commands/probe.c
> +++ b/grub-core/commands/probe.c
> @@ -16,7 +16,6 @@
>   *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>   */
>
> -#include <stddef.h>
>  #include <grub/types.h>
>  #include <grub/misc.h>
>  #include <grub/mm.h>
> @@ -48,10 +47,25 @@ static const struct grub_arg_option options[] =
>      {"fs",             'f', 0, N_("Determine filesystem type."), 0, 0},
>      {"fs-uuid",                'u', 0, N_("Determine filesystem UUID."),
> 0, 0},
>      {"label",          'l', 0, N_("Determine filesystem label."), 0, 0},
> -    {"partuuid",       'g', 0, N_("Determine partition GUID/UUID."), 0,
> 0}, /* GUID but Linux kernel calls it "PARTUUID" */
> +    /* GUID but Linux kernel calls it "PARTUUID" */
> +    {"partuuid",       'g', 0, N_("Determine partition GUID/UUID."), 0,
> 0},
>      {0, 0, 0, 0, 0, 0}
>    };
>
> +static char *
> +sprint_gpt_guid (grub_gpt_part_guid_t guid)
> +{
> +  guid.data1 = grub_le_to_cpu32 (guid.data1);
> +  guid.data2 = grub_le_to_cpu16 (guid.data2);
> +  guid.data3 = grub_le_to_cpu16 (guid.data3);
> +
> +  return grub_xasprintf
> ("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> +                        guid.data1, guid.data2, guid.data3, guid.data4[0],
> +                        guid.data4[1], guid.data4[2], guid.data4[3],
> +                        guid.data4[4], guid.data4[5], guid.data4[6],
> +                        guid.data4[7]);
> +}
> +
>  static grub_err_t
>  grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)
>  {
> @@ -161,45 +175,50 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int
> argc, char **args)
>    if (state[6].set)
>      {
>        char *partuuid = NULL; /* NULL to silence a spurious GCC warning */
> -      /* Nested partitions are not supported for now. */
> -      /* Non-nested partitions must have dev->disk->partition->parent ==
> NULL */
> -      if (dev->disk && dev->disk->partition &&
> dev->disk->partition->parent == NULL)
> +      /*
> +       * Nested partitions are not supported for now.
> +       * Non-nested partitions must have dev->disk->partition->parent ==
> NULL
> +       */
>
I'm not sure that this is enough. In presence of nested partitions Linux
may shift extended partitions as well. I think we need to do tests with
qemu and bsd-formatted partitions

> +      if (dev->disk && dev->disk->partition
> +         && dev->disk->partition->parent == NULL)
>         {
>          grub_partition_t p = dev->disk->partition;
>          if (grub_strcmp (p->partmap->name, "msdos") == 0)
>            {
> -             /* little-endian 4-byte NT disk id "GUID" in the MBR */
> -             grub_uint8_t diskid[4];
> +            /*
> +             * The partition GUID for MSDOS is the partition number
> (starting
> +             * with 1) prepended with the NT disk signature.
> +             */
>              dev->disk->partition = p->parent;
>              grub_uint32_t nt_disk_sig;
> -            err = grub_disk_read (dev->disk, 0,
> GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC, sizeof(diskid), diskid);
> +            err = grub_disk_read (dev->disk, 0,
> +                                  GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC,
> +                                  sizeof(nt_disk_sig), &nt_disk_sig);
>              dev->disk->partition = p;
>              if (err)
>                return grub_errno;
>              /* partition numbers are one-based */
> -            partuuid = grub_xasprintf ("%02x%02x%02x%02x-%02x",
> -                                       diskid[3], diskid[2], diskid[1],
> disk[0],
> +            partuuid = grub_xasprintf ("%08x-%02x",
> +                                       grub_le_to_cpu32(nt_disk_sig),
>                                         p->number + 1);
>            }
>          else if (grub_strcmp (p->partmap->name, "gpt") == 0)
>            {
> -            struct grub_gpt_partentry e;
> +            struct grub_gpt_partentry gptdata;
> +
>              dev->disk->partition = p->parent;
> -            err = grub_disk_read (dev->disk, p->offset, p->index, sizeof
> e, &e);
> +            err = grub_disk_read (dev->disk, p->offset, p->index,
> +                                  sizeof gptdata, &gptdata);
>              dev->disk->partition = p;
>              if (err)
>                return grub_errno;
>
> -            partuuid = grub_xasprintf
> ("%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> -                                       e.guid[3], e.guid[2], e.guid[1],
> e.guid[0],
> -                                       e.guid[5], e.guid[4],
> -                                       e.guid[7], e.guid[6],
> -                                       e.guid[8], e.guid[9],
> -                                       e.guid[10], e.guid[11],
> e.guid[12], e.guid[13], e.guid[14], e.guid[15]);
> +            partuuid = sprint_gpt_guid(gptdata.guid);
>            }
>          else
>            return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> -                             N_("partition map %s does not support
> partition UUIDs"),
> +                             N_("partition map %s does not support "
> +                                "partition UUIDs"),
>                               dev->disk->partition->partmap->name);
>         }
>        else
> diff --git a/grub-core/disk/ldm.c b/grub-core/disk/ldm.c
> index 0f978ad05..2a22d2d6c 100644
> --- a/grub-core/disk/ldm.c
> +++ b/grub-core/disk/ldm.c
> @@ -135,7 +135,7 @@ msdos_has_ldm_partition (grub_disk_t dsk)
>    return has_ldm;
>  }
>
> -static const grub_gpt_part_type_t ldm_type = GRUB_GPT_PARTITION_TYPE_LDM;
> +static const grub_gpt_part_guid_t ldm_type = GRUB_GPT_PARTITION_TYPE_LDM;
>
>  /* Helper for gpt_ldm_sector.  */
>  static int
> diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c
> index 83bcba779..103f6796f 100644
> --- a/grub-core/partmap/gpt.c
> +++ b/grub-core/partmap/gpt.c
> @@ -33,10 +33,10 @@ static grub_uint8_t grub_gpt_magic[8] =
>      0x45, 0x46, 0x49, 0x20, 0x50, 0x41, 0x52, 0x54
>    };
>
> -static const grub_gpt_part_type_t grub_gpt_partition_type_empty =
> GRUB_GPT_PARTITION_TYPE_EMPTY;
> +static const grub_gpt_part_guid_t grub_gpt_partition_type_empty =
> GRUB_GPT_PARTITION_TYPE_EMPTY;
>
>  #ifdef GRUB_UTIL
> -static const grub_gpt_part_type_t grub_gpt_partition_type_bios_boot =
> GRUB_GPT_PARTITION_TYPE_BIOS_BOOT;
> +static const grub_gpt_part_guid_t grub_gpt_partition_type_bios_boot =
> GRUB_GPT_PARTITION_TYPE_BIOS_BOOT;
>  #endif
>
>  /* 512 << 7 = 65536 byte sectors.  */
> diff --git a/include/grub/gpt_partition.h b/include/grub/gpt_partition.h
> index 1b32f6725..354fe2246 100644
> --- a/include/grub/gpt_partition.h
> +++ b/include/grub/gpt_partition.h
> @@ -22,14 +22,14 @@
>  #include <grub/types.h>
>  #include <grub/partition.h>
>
> -struct grub_gpt_part_type
> +struct grub_gpt_part_guid
>  {
>    grub_uint32_t data1;
>    grub_uint16_t data2;
>    grub_uint16_t data3;
>    grub_uint8_t data4[8];
>  } __attribute__ ((aligned(8)));
> -typedef struct grub_gpt_part_type grub_gpt_part_type_t;
> +typedef struct grub_gpt_part_guid grub_gpt_part_guid_t;
>
>  #define GRUB_GPT_PARTITION_TYPE_EMPTY \
>    { 0x0, 0x0, 0x0, \
> @@ -70,8 +70,8 @@ struct grub_gpt_header
>
>  struct grub_gpt_partentry
>  {
> -  grub_gpt_part_type_t type;
> -  grub_uint8_t guid[16];
> +  grub_gpt_part_guid_t type;
> +  grub_gpt_part_guid_t guid;
>    grub_uint64_t start;
>    grub_uint64_t end;
>    grub_uint64_t attrib;
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 6c89c2b0c..23b0acb50 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -713,7 +713,7 @@ is_prep_partition (grub_device_t dev)
>        if (grub_disk_read (dev->disk, p->offset, p->index,
>                           sizeof (gptdata), &gptdata) == 0)
>         {
> -         const grub_gpt_part_type_t template = {
> +         const grub_gpt_part_guid_t template = {
>             grub_cpu_to_le32_compile_time (0x9e1a2d38),
>             grub_cpu_to_le16_compile_time (0xc612),
>             grub_cpu_to_le16_compile_time (0x4316),
> diff --git a/util/grub-probe.c b/util/grub-probe.c
> index 81f550e0d..3656e32e8 100644
> --- a/util/grub-probe.c
> +++ b/util/grub-probe.c
> @@ -132,6 +132,20 @@ get_targets_string (void)
>    return str;
>  }
>
> +static int
> +print_gpt_guid (grub_gpt_part_guid_t guid)
> +{
> +  guid.data1 = grub_le_to_cpu32 (guid.data1);
> +  guid.data2 = grub_le_to_cpu16 (guid.data2);
> +  guid.data3 = grub_le_to_cpu16 (guid.data3);
> +
> +  return grub_printf ("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> +                     guid.data1, guid.data2, guid.data3, guid.data4[0],
> +                     guid.data4[1], guid.data4[2], guid.data4[3],
> +                     guid.data4[4], guid.data4[5], guid.data4[6],
> +                     guid.data4[7]);
> +}
> +
>  static void
>  do_print (const char *x, void *data)
>  {
> @@ -206,16 +220,7 @@ probe_partuuid (grub_disk_t disk, char delim)
>
>           if (grub_disk_read (disk, p->offset, p->index,
>                               sizeof(gptdata), &gptdata) == 0)
> -           {
> -             grub_printf ("%02x%02x%02x%02x-%02x%02x-%02x%02x"
> -                          "-%02x%02x-%02x%02x%02x%02x%02x%02x",
> -                          gptdata.guid[3], gptdata.guid[2],
> gptdata.guid[1],
> -                          gptdata.guid[0], gptdata.guid[5],
> gptdata.guid[4],
> -                          gptdata.guid[7], gptdata.guid[6],
> gptdata.guid[8],
> -                          gptdata.guid[9], gptdata.guid[10],
> gptdata.guid[11],
> -                          gptdata.guid[12], gptdata.guid[13],
> gptdata.guid[14],
> -                          gptdata.guid[15]);
> -           }
> +           print_gpt_guid(gptdata.guid);
>           disk->partition = p;
>         }
>      }
> @@ -701,21 +706,7 @@ probe (const char *path, char **device_names, char
> delim)
>
>                if (grub_disk_read (dev->disk, p->offset, p->index,
>                                    sizeof (gptdata), &gptdata) == 0)
> -                {
> -                  grub_gpt_part_type_t gpttype;
> -                  gpttype.data1 = grub_le_to_cpu32 (gptdata.type.data1);
> -                  gpttype.data2 = grub_le_to_cpu16 (gptdata.type.data2);
> -                  gpttype.data3 = grub_le_to_cpu16 (gptdata.type.data3);
> -                  grub_memcpy (gpttype.data4, gptdata.type.data4, 8);
> -
> -                  grub_printf
> ("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> -                               gpttype.data1, gpttype.data2,
> -                               gpttype.data3, gpttype.data4[0],
> -                               gpttype.data4[1], gpttype.data4[2],
> -                               gpttype.data4[3], gpttype.data4[4],
> -                               gpttype.data4[5], gpttype.data4[6],
> -                               gpttype.data4[7]);
> -                }
> +               print_gpt_guid(gptdata.type);
>                dev->disk->partition = p;
>              }
>            putchar (delim);
> --
> 2.12.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f40304361e2c086b1b0549783ea6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sun, Feb 26, 2017, 1=
6:23 Nicholas Vinson &lt;<a href=3D"mailto:nvinson234@gmail.com">nvinson234=
@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Optional=
 patch.=C2=A0 The goal is to make sure the probe command used in both<br cl=
ass=3D"gmail_msg">
the grub core and the Linux userland use similar methods to read the<br cla=
ss=3D"gmail_msg">
partition GUIDs.=C2=A0 The patch also updates include/grub/gpt_partition.h =
so<br class=3D"gmail_msg">
the GUID type struct can be used for both the type GUID and the<br class=3D=
"gmail_msg">
partition GUID without using any confusing naming.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
The patch also includes formatting corrections to make sure all changed<br =
class=3D"gmail_msg">
lines are no longer than 80 columns.<br class=3D"gmail_msg">
---<br class=3D"gmail_msg">
=C2=A0grub-core/commands/probe.c=C2=A0 =C2=A0| 57 +++++++++++++++++++++++++=
++++---------------<br class=3D"gmail_msg">
=C2=A0grub-core/disk/ldm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 2 +-<br=
 class=3D"gmail_msg">
=C2=A0grub-core/partmap/gpt.c=C2=A0 =C2=A0 =C2=A0 |=C2=A0 4 ++--<br class=
=3D"gmail_msg">
=C2=A0include/grub/gpt_partition.h |=C2=A0 8 +++----<br class=3D"gmail_msg"=
>
=C2=A0util/grub-install.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 2 +-<br=
 class=3D"gmail_msg">
=C2=A0util/grub-probe.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 41 +++++=
++++++++------------------<br class=3D"gmail_msg">
=C2=A06 files changed, 62 insertions(+), 52 deletions(-)<br class=3D"gmail_=
msg">
<br class=3D"gmail_msg">
diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c<br cla=
ss=3D"gmail_msg">
index 5dd1a6bc5..d58ee89aa 100644<br class=3D"gmail_msg">
--- a/grub-core/commands/probe.c<br class=3D"gmail_msg">
+++ b/grub-core/commands/probe.c<br class=3D"gmail_msg">
@@ -16,7 +16,6 @@<br class=3D"gmail_msg">
=C2=A0 *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank=
">http://www.gnu.org/licenses/</a>&gt;.<br class=3D"gmail_msg">
=C2=A0 */<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
-#include &lt;stddef.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/types.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/misc.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/mm.h&gt;<br class=3D"gmail_msg">
@@ -48,10 +47,25 @@ static const struct grub_arg_option options[] =3D<br cl=
ass=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{&quot;fs&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&#39;f&#39;, 0, N_(&quot;Determine filesystem type.&quot;), 0, 0}=
,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{&quot;fs-uuid&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 &#39;u&#39;, 0, N_(&quot;Determine filesystem UUID.&q=
uot;), 0, 0},<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{&quot;label&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &=
#39;l&#39;, 0, N_(&quot;Determine filesystem label.&quot;), 0, 0},<br class=
=3D"gmail_msg">
-=C2=A0 =C2=A0 {&quot;partuuid&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;g&#39;=
, 0, N_(&quot;Determine partition GUID/UUID.&quot;), 0, 0}, /* GUID but Lin=
ux kernel calls it &quot;PARTUUID&quot; */<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 /* GUID but Linux kernel calls it &quot;PARTUUID&quot; */<br=
 class=3D"gmail_msg">
+=C2=A0 =C2=A0 {&quot;partuuid&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;g&#39;=
, 0, N_(&quot;Determine partition GUID/UUID.&quot;), 0, 0},<br class=3D"gma=
il_msg">
=C2=A0 =C2=A0 =C2=A0{0, 0, 0, 0, 0, 0}<br class=3D"gmail_msg">
=C2=A0 =C2=A0};<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+static char *<br class=3D"gmail_msg">
+sprint_gpt_guid (grub_gpt_part_guid_t guid)<br class=3D"gmail_msg">
+{<br class=3D"gmail_msg">
+=C2=A0 guid.data1 =3D grub_le_to_cpu32 (guid.data1);<br class=3D"gmail_msg=
">
+=C2=A0 guid.data2 =3D grub_le_to_cpu16 (guid.data2);<br class=3D"gmail_msg=
">
+=C2=A0 guid.data3 =3D grub_le_to_cpu16 (guid.data3);<br class=3D"gmail_msg=
">
+<br class=3D"gmail_msg">
+=C2=A0 return grub_xasprintf (&quot;%08x-%04x-%04x-%02x%02x-%02x%02x%02x%0=
2x%02x%02x&quot;,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 guid.data1, guid.data2, guid.data3, guid.data4[0],<br class=3D"g=
mail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 guid.data4[1], guid.data4[2], guid.data4[3],<br class=3D"gmail_m=
sg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 guid.data4[4], guid.data4[5], guid.data4[6],<br class=3D"gmail_m=
sg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 guid.data4[7]);<br class=3D"gmail_msg">
+}<br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
=C2=A0static grub_err_t<br class=3D"gmail_msg">
=C2=A0grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, char **args)<br=
 class=3D"gmail_msg">
=C2=A0{<br class=3D"gmail_msg">
@@ -161,45 +175,50 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc,=
 char **args)<br class=3D"gmail_msg">
=C2=A0 =C2=A0if (state[6].set)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0char *partuuid =3D NULL; /* NULL to silence a sp=
urious GCC warning */<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 /* Nested partitions are not supported for now. */<br=
 class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 /* Non-nested partitions must have dev-&gt;disk-&gt;p=
artition-&gt;parent =3D=3D NULL */<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk &amp;&amp; dev-&gt;disk-&gt;partitio=
n &amp;&amp; dev-&gt;disk-&gt;partition-&gt;parent =3D=3D NULL)<br class=3D=
"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 /*<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* Nested partitions are not supported for now.<=
br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0* Non-nested partitions must have dev-&gt;disk-=
&gt;partition-&gt;parent =3D=3D NULL<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br class=3D"gmail_msg"></blockquote></div><d=
iv>I&#39;m not sure that this is enough. In presence of nested partitions L=
inux may shift extended partitions as well. I think we need to do tests wit=
h qemu and bsd-formatted partitions</div><div class=3D"gmail_quote"><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk &amp;&amp; dev-&gt;disk-&gt;partitio=
n<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; dev-&gt;disk-&gt;partition-&g=
t;parent =3D=3D NULL)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_partition_t p =3D dev-&gt;disk-&gt;p=
artition;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_strcmp (p-&gt;partmap-&gt;name, =
&quot;msdos&quot;) =3D=3D 0)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* little-endian 4-byte NT=
 disk id &quot;GUID&quot; in the MBR */<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint8_t diskid[4];<br=
 class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /*<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* The partition GUID for M=
SDOS is the partition number (starting<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* with 1) prepended with t=
he NT disk signature.<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;disk-&gt;partition =
=3D p-&gt;parent;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t nt_disk_sig;<=
br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D grub_disk_read (dev-&gt;=
disk, 0, GRUB_BOOT_MACHINE_WINDOWS_NT_MAGIC, sizeof(diskid), diskid);<br cl=
ass=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D grub_disk_read (dev-&gt;=
disk, 0,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_BOOT_MACHINE_WINDOWS_NT_=
MAGIC,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof(nt_disk_sig), &amp;nt_=
disk_sig);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;disk-&gt;partition =
=3D p;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br class=3D"gmail_=
msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<b=
r class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* partition numbers are on=
e-based */<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 partuuid =3D grub_xasprintf (&qu=
ot;%02x%02x%02x%02x-%02x&quot;,<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0diskid[3]=
, diskid[2], diskid[1], disk[0],<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 partuuid =3D grub_xasprintf (&qu=
ot;%08x-%02x&quot;,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_le_t=
o_cpu32(nt_disk_sig),<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 p-&gt;nu=
mber + 1);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else if (grub_strcmp (p-&gt;partmap-&gt;n=
ame, &quot;gpt&quot;) =3D=3D 0)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_gpt_partentry e;<br =
class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct grub_gpt_partentry gptdat=
a;<br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;disk-&gt;partition =
=3D p-&gt;parent;<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D grub_disk_read (dev-&gt;=
disk, p-&gt;offset, p-&gt;index, sizeof e, &amp;e);<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D grub_disk_read (dev-&gt;=
disk, p-&gt;offset, p-&gt;index,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof gptdata, &amp;gptdata)=
;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;disk-&gt;partition =
=3D p;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br class=3D"gmail_=
msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<b=
r class=3D"gmail_msg">
<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 partuuid =3D grub_xasprintf (&qu=
ot;%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x&quo=
t;,<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e.guid[3]=
, e.guid[2], e.guid[1], e.guid[0],<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e.guid[5]=
, e.guid[4],<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e.guid[7]=
, e.guid[6],<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e.guid[8]=
, e.guid[9],<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0e.guid[10=
], e.guid[11], e.guid[12], e.guid[13], e.guid[14], e.guid[15]);<br class=3D=
"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 partuuid =3D sprint_gpt_guid(gpt=
data.guid);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_NOT_IM=
PLEMENTED_YET,<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;partition map %s does not support p=
artition UUIDs&quot;),<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;partition map %s does not support &=
quot;<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;partition UUIDs&quot;),<br cla=
ss=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;disk-&gt;partition-&gt;partmap-&gt;=
name);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br class=3D"gmail_msg">
diff --git a/grub-core/disk/ldm.c b/grub-core/disk/ldm.c<br class=3D"gmail_=
msg">
index 0f978ad05..2a22d2d6c 100644<br class=3D"gmail_msg">
--- a/grub-core/disk/ldm.c<br class=3D"gmail_msg">
+++ b/grub-core/disk/ldm.c<br class=3D"gmail_msg">
@@ -135,7 +135,7 @@ msdos_has_ldm_partition (grub_disk_t dsk)<br class=3D"g=
mail_msg">
=C2=A0 =C2=A0return has_ldm;<br class=3D"gmail_msg">
=C2=A0}<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
-static const grub_gpt_part_type_t ldm_type =3D GRUB_GPT_PARTITION_TYPE_LDM=
;<br class=3D"gmail_msg">
+static const grub_gpt_part_guid_t ldm_type =3D GRUB_GPT_PARTITION_TYPE_LDM=
;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0/* Helper for gpt_ldm_sector.=C2=A0 */<br class=3D"gmail_msg">
=C2=A0static int<br class=3D"gmail_msg">
diff --git a/grub-core/partmap/gpt.c b/grub-core/partmap/gpt.c<br class=3D"=
gmail_msg">
index 83bcba779..103f6796f 100644<br class=3D"gmail_msg">
--- a/grub-core/partmap/gpt.c<br class=3D"gmail_msg">
+++ b/grub-core/partmap/gpt.c<br class=3D"gmail_msg">
@@ -33,10 +33,10 @@ static grub_uint8_t grub_gpt_magic[8] =3D<br class=3D"g=
mail_msg">
=C2=A0 =C2=A0 =C2=A00x45, 0x46, 0x49, 0x20, 0x50, 0x41, 0x52, 0x54<br class=
=3D"gmail_msg">
=C2=A0 =C2=A0};<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
-static const grub_gpt_part_type_t grub_gpt_partition_type_empty =3D GRUB_G=
PT_PARTITION_TYPE_EMPTY;<br class=3D"gmail_msg">
+static const grub_gpt_part_guid_t grub_gpt_partition_type_empty =3D GRUB_G=
PT_PARTITION_TYPE_EMPTY;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0#ifdef GRUB_UTIL<br class=3D"gmail_msg">
-static const grub_gpt_part_type_t grub_gpt_partition_type_bios_boot =3D GR=
UB_GPT_PARTITION_TYPE_BIOS_BOOT;<br class=3D"gmail_msg">
+static const grub_gpt_part_guid_t grub_gpt_partition_type_bios_boot =3D GR=
UB_GPT_PARTITION_TYPE_BIOS_BOOT;<br class=3D"gmail_msg">
=C2=A0#endif<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0/* 512 &lt;&lt; 7 =3D 65536 byte sectors.=C2=A0 */<br class=3D"gmail_=
msg">
diff --git a/include/grub/gpt_partition.h b/include/grub/gpt_partition.h<br=
 class=3D"gmail_msg">
index 1b32f6725..354fe2246 100644<br class=3D"gmail_msg">
--- a/include/grub/gpt_partition.h<br class=3D"gmail_msg">
+++ b/include/grub/gpt_partition.h<br class=3D"gmail_msg">
@@ -22,14 +22,14 @@<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/types.h&gt;<br class=3D"gmail_msg">
=C2=A0#include &lt;grub/partition.h&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
-struct grub_gpt_part_type<br class=3D"gmail_msg">
+struct grub_gpt_part_guid<br class=3D"gmail_msg">
=C2=A0{<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_uint32_t data1;<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_uint16_t data2;<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_uint16_t data3;<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_uint8_t data4[8];<br class=3D"gmail_msg">
=C2=A0} __attribute__ ((aligned(8)));<br class=3D"gmail_msg">
-typedef struct grub_gpt_part_type grub_gpt_part_type_t;<br class=3D"gmail_=
msg">
+typedef struct grub_gpt_part_guid grub_gpt_part_guid_t;<br class=3D"gmail_=
msg">
<br class=3D"gmail_msg">
=C2=A0#define GRUB_GPT_PARTITION_TYPE_EMPTY \<br class=3D"gmail_msg">
=C2=A0 =C2=A0{ 0x0, 0x0, 0x0, \<br class=3D"gmail_msg">
@@ -70,8 +70,8 @@ struct grub_gpt_header<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0struct grub_gpt_partentry<br class=3D"gmail_msg">
=C2=A0{<br class=3D"gmail_msg">
-=C2=A0 grub_gpt_part_type_t type;<br class=3D"gmail_msg">
-=C2=A0 grub_uint8_t guid[16];<br class=3D"gmail_msg">
+=C2=A0 grub_gpt_part_guid_t type;<br class=3D"gmail_msg">
+=C2=A0 grub_gpt_part_guid_t guid;<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_uint64_t start;<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_uint64_t end;<br class=3D"gmail_msg">
=C2=A0 =C2=A0grub_uint64_t attrib;<br class=3D"gmail_msg">
diff --git a/util/grub-install.c b/util/grub-install.c<br class=3D"gmail_ms=
g">
index 6c89c2b0c..23b0acb50 100644<br class=3D"gmail_msg">
--- a/util/grub-install.c<br class=3D"gmail_msg">
+++ b/util/grub-install.c<br class=3D"gmail_msg">
@@ -713,7 +713,7 @@ is_prep_partition (grub_device_t dev)<br class=3D"gmail=
_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_disk_read (dev-&gt;disk, p-&gt;offset, =
p-&gt;index,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 sizeof (gptdata), &amp;gptdata) =3D=3D 0)<br class=3D"gma=
il_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_gpt_part_type_t template =3D =
{<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const grub_gpt_part_guid_t template =3D =
{<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cpu_to_le32_compile_time (0x=
9e1a2d38),<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cpu_to_le16_compile_time (0x=
c612),<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cpu_to_le16_compile_time (0x=
4316),<br class=3D"gmail_msg">
diff --git a/util/grub-probe.c b/util/grub-probe.c<br class=3D"gmail_msg">
index 81f550e0d..3656e32e8 100644<br class=3D"gmail_msg">
--- a/util/grub-probe.c<br class=3D"gmail_msg">
+++ b/util/grub-probe.c<br class=3D"gmail_msg">
@@ -132,6 +132,20 @@ get_targets_string (void)<br class=3D"gmail_msg">
=C2=A0 =C2=A0return str;<br class=3D"gmail_msg">
=C2=A0}<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
+static int<br class=3D"gmail_msg">
+print_gpt_guid (grub_gpt_part_guid_t guid)<br class=3D"gmail_msg">
+{<br class=3D"gmail_msg">
+=C2=A0 guid.data1 =3D grub_le_to_cpu32 (guid.data1);<br class=3D"gmail_msg=
">
+=C2=A0 guid.data2 =3D grub_le_to_cpu16 (guid.data2);<br class=3D"gmail_msg=
">
+=C2=A0 guid.data3 =3D grub_le_to_cpu16 (guid.data3);<br class=3D"gmail_msg=
">
+<br class=3D"gmail_msg">
+=C2=A0 return grub_printf (&quot;%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%=
02x%02x&quot;,<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0guid.data1, guid.data2, guid.data3, guid.data4[0],<br class=3D"gmail_msg=
">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0guid.data4[1], guid.data4[2], guid.data4[3],<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0guid.data4[4], guid.data4[5], guid.data4[6],<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0guid.data4[7]);<br class=3D"gmail_msg">
+}<br class=3D"gmail_msg">
+<br class=3D"gmail_msg">
=C2=A0static void<br class=3D"gmail_msg">
=C2=A0do_print (const char *x, void *data)<br class=3D"gmail_msg">
=C2=A0{<br class=3D"gmail_msg">
@@ -206,16 +220,7 @@ probe_partuuid (grub_disk_t disk, char delim)<br class=
=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_disk_read (disk, p-&gt;offset, =
p-&gt;index,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sizeof(gptdata), &amp;gptdata) =3D=3D 0)<br=
 class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf (&quot;%02x%02=
x%02x%02x-%02x%02x-%02x%02x&quot;<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &quot;-%02x%02x-%02x%02x%02x%02x%02x%02x&quot;,<br class=
=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 gptdata.guid[3], gptdata.guid[2], gptdata.guid[1],<br cla=
ss=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 gptdata.guid[0], gptdata.guid[5], gptdata.guid[4],<br cla=
ss=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 gptdata.guid[7], gptdata.guid[6], gptdata.guid[8],<br cla=
ss=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 gptdata.guid[9], gptdata.guid[10], gptdata.guid[11],<br c=
lass=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 gptdata.guid[12], gptdata.guid[13], gptdata.guid[14],<br =
class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 gptdata.guid[15]);<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0print_gpt_guid(gptdata.guid);<br =
class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 disk-&gt;partition =3D p;<br class=3D"gm=
ail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
@@ -701,21 +706,7 @@ probe (const char *path, char **device_names, char del=
im)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_disk_read (=
dev-&gt;disk, p-&gt;offset, p-&gt;index,<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sizeof (gptdata), &amp;=
gptdata) =3D=3D 0)<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br class=3D"gmai=
l_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_gpt_pa=
rt_type_t gpttype;<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 gpttype.dat=
a1 =3D grub_le_to_cpu32 (gptdata.type.data1);<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 gpttype.dat=
a2 =3D grub_le_to_cpu16 (gptdata.type.data2);<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 gpttype.dat=
a3 =3D grub_le_to_cpu16 (gptdata.type.data3);<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_memcpy=
 (gpttype.data4, gptdata.type.data4, 8);<br class=3D"gmail_msg">
-<br class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf=
 (&quot;%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x&quot;,<br class=3D=
"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gpttype.data1, gpttype.data2,<br clas=
s=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gpttype.data3, gpttype.data4[0],<br c=
lass=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gpttype.data4[1], gpttype.data4[2],<b=
r class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gpttype.data4[3], gpttype.data4[4],<b=
r class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gpttype.data4[5], gpttype.data4[6],<b=
r class=3D"gmail_msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gpttype.data4[7]);<br class=3D"gmail_=
msg">
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmai=
l_msg">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0print_gpt_guid(gptd=
ata.type);<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;disk-&gt;par=
tition =3D p;<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0putchar (delim);<br class=3D"gmail=
_msg">
--<br class=3D"gmail_msg">
2.12.0<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--f40304361e2c086b1b0549783ea6--

