Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A29F5C83F1A
	for <grub-devel@archiver.kernel.org>; Mon, 21 Jul 2025 08:31:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1udlug-0006Fl-RN; Mon, 21 Jul 2025 04:30:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1udluX-00067Z-Ou
 for grub-devel@gnu.org; Mon, 21 Jul 2025 04:30:15 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1udluQ-0000yw-VR
 for grub-devel@gnu.org; Mon, 21 Jul 2025 04:30:12 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1753086602;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=V6EJFq/ppEdFWCoEuUSoc+zUto4TFeF5iNnRXZDpC14=;
 b=QI6i4GGaP00BTWUygDzlTu2bVaiyGAI4jy186OHowA/GB8y9zivFHJZfU8qtSNJR0PTIQB
 HQNJFBaT+QkIoddT4xqWnyQUk5jf0uMpBXefaswjjHVCvl3B/22GStTAfFgi0z6ao3JFjk
 G+8lSiw4Byy57HrhEz8+LakYF/aA80c=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-663-mbGZ_IsWMmiHM6NyAqEGLA-1; Mon, 21 Jul 2025 04:28:26 -0400
X-MC-Unique: mbGZ_IsWMmiHM6NyAqEGLA-1
X-Mimecast-MFC-AGG-ID: mbGZ_IsWMmiHM6NyAqEGLA_1753086506
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-313ff01d2a6so3295395a91.3
 for <grub-devel@gnu.org>; Mon, 21 Jul 2025 01:28:26 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1753086506; x=1753691306;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=V6EJFq/ppEdFWCoEuUSoc+zUto4TFeF5iNnRXZDpC14=;
 b=aTIhxYhRrIkfG0v9LzP+gQRX6fRAB7tbrWOtuartY/yGP8cV8HWOt/56OESpbE7wa1
 vwhQLUcfr/cb2bbH/qYcHOyOrIiNnTUbFxtoyYgyzgH0ltkGZCLvzsk2xPmiUWpizFd0
 IW79hP1QjdCPZaa2oO3PofYcx/hkpHRJsIyBf8FSIw/PYr748mb1zkvGYrconL58Vbat
 IjtVQy/Dg4E9T72FDZgOBNdGw0lxdRwyVeCaUE7stG2n1DR0wUzzS/jyXjP+bQKCj2OI
 f5qU+MN1FHXqG2fP0DxsOqm7EaaWrHSNvBjtuqXkYHBGtZGnr5IV9ZYSf0u8x6MjPnVo
 m/zQ==
X-Gm-Message-State: AOJu0YxK7UTwC3SN979WUXXMdP3kjjm7018XR9FqHMjSXy777Wz6mheP
 PxVAV7DlkN8QlYX2Pw0XSYf5O2L6Mn4vGAe5WEG0IZ0Gr/cv+95nFJqf4udHHt2q7CK3MN1E6nR
 qEdKayytX8zrS4XQHMUTKkSqqbhrrrh9drHo4ayRHl3liIhUOdTJBSCCLLGeQAfhbMSsvz2ayFl
 yFdGRBCpH5oflQl6GdhDA1tVgRuRdQv60yYE7Dbw==
X-Gm-Gg: ASbGncuqtgMucWDWtCFdVrNQcuWWWWvaai4hfDm25XOccYc6TBOnYEYUIb4YeLqXdp0
 SqhVYwCx8PvvAG0l2hiCV8zI+XbPLdjcKGx1VyBRMO+utkP5TAF68rNgH00aK13KgKyQSM0fTqc
 Dj3Pd/6gBNRFLLYMuyRTuQ
X-Received: by 2002:a17:90b:564d:b0:312:e744:5b76 with SMTP id
 98e67ed59e1d1-31cc2608a4cmr19338137a91.33.1753086505740; 
 Mon, 21 Jul 2025 01:28:25 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IEb461aePYNymfc6eginQVcmsxXukZLoUwuXF9HRpqx0PjZ/NBWCJoLl70/mtqlAHP/bLMjiYrBVSLMhkZbHlY=
X-Received: by 2002:a17:90b:564d:b0:312:e744:5b76 with SMTP id
 98e67ed59e1d1-31cc2608a4cmr19338110a91.33.1753086505092; Mon, 21 Jul 2025
 01:28:25 -0700 (PDT)
MIME-Version: 1.0
References: <20250711042111.298421-1-mchang@suse.com>
In-Reply-To: <20250711042111.298421-1-mchang@suse.com>
Date: Mon, 21 Jul 2025 10:28:13 +0200
X-Gm-Features: Ac12FXzfXnyCEf7_BocOELNuY8xyqgCf2e8IEB-qOtB-iaK16QD8qVbjloUNZIY
Message-ID: <CA+tGYp6zMv6d3KVmP=+MrxeHF=Aztz1OKnpV-G29umBQTGhSQQ@mail.gmail.com>
Subject: Re: [PATCH] Support environment block in btrfs reserved area
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: QAH6eovMNHAWeUacae5bPa_h0tCSfYlBRKx5iaCHtsU_1753086506
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -31
X-Spam_score: -3.2
X-Spam_bar: ---
X-Spam_report: (-3.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.088,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H5=-1,
 RCVD_IN_MSPIKE_WL=-0.01, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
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
From: Marta Lewandowska via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Marta Lewandowska <mlewando@redhat.com>, Michael Chang <mchang@suse.com>,
 Neal Gompa <ngompa13@gmail.com>
Content-Type: multipart/mixed; boundary="===============2743434485927323943=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2743434485927323943==
Content-Type: multipart/alternative; boundary="00000000000065abab063a6c4232"

--00000000000065abab063a6c4232
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,
We have some fedora maintainers and users who are eager to have this patch =
(
https://bugzilla.redhat.com/show_bug.cgi?id=3D2372973), so we would really
appreciate if it could get review asap. SUSE have been carrying it for
about a year
https://build.opensuse.org/projects/Base:System/packages/grub2/files/grub2-=
grubenv-in-btrfs-header.patch

thank you so much!
marta

On Fri, Jul 11, 2025 at 6:24=E2=80=AFAM Michael Chang via Grub-devel <
grub-devel@gnu.org> wrote:

> On Btrfs, GRUB cannot update the environment block (grubenv) because
> file based writes via blocklists are incompatible with Btrfs COW (Copy
> On Write) design. Although GRUB=E2=80=99s filesystem drivers are read onl=
y,
> environment updates rely on raw block access to fixed locations, which
> is not safe on Btrfs due to its dynamic block relocation.
>
> To address this, we introduce support for storing the GRUB environment
> block in a fixed block within Btrfs reserved bootloader area, an unused
> region in the device header intended for bootloader use.
>
> This patch adds fs_envblk helpers to grub-editenv for accessing the
> reserved area directly. Variables that require runtime write access
> during boot, such as next_entry, will be mirrored into this external
> block. Other variables will remain stored in the file based grubenv so
> they can keep per snapshot.
>
> The embedding logic is also updated to mark the reserved area as used to
> avoid conflicts with embedded core images.
>
> This enables support for runtime environment updates on Btrfs root
> volumes, allowing tools like grub-reboot to boot an entry once.
>
> Signed-off-by: Michael Chang <mchang@suse.com>
> ---
>  grub-core/fs/btrfs.c     |   3 +-
>  include/grub/fs.h        |   2 +
>  util/grub-editenv.c      | 337 ++++++++++++++++++++++++++++++++++++++-
>  util/grub.d/00_header.in |  20 ++-
>  4 files changed, 357 insertions(+), 5 deletions(-)
>
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index 7bf8d922f..ceacc1151 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -2341,7 +2341,7 @@ struct embed_region {
>
>  static const struct {
>    struct embed_region available;
> -  struct embed_region used[6];
> +  struct embed_region used[7];
>  } btrfs_head =3D {
>    .available =3D {0, GRUB_DISK_KiB_TO_SECTORS (1024)}, /* The first 1 Mi=
B.
> */
>    .used =3D {
> @@ -2349,6 +2349,7 @@ static const struct {
>      {GRUB_DISK_KiB_TO_SECTORS (64) - 1, 1},                        /*
> Overflow guard. */
>      {GRUB_DISK_KiB_TO_SECTORS (64), GRUB_DISK_KiB_TO_SECTORS (4)}, /* 4
> KiB superblock. */
>      {GRUB_DISK_KiB_TO_SECTORS (68), 1},                            /*
> Overflow guard. */
> +    {GRUB_DISK_KiB_TO_SECTORS (ENV_BTRFS_OFFSET) - 1, 3},          /*
> Environment Block. */
>      {GRUB_DISK_KiB_TO_SECTORS (1024) - 1, 1},                      /*
> Overflow guard. */
>      {0, 0}                                                         /*
> Array terminator. */
>    }
> diff --git a/include/grub/fs.h b/include/grub/fs.h
> index df4c93b16..9c8206133 100644
> --- a/include/grub/fs.h
> +++ b/include/grub/fs.h
> @@ -132,4 +132,6 @@ grub_fs_unregister (grub_fs_t fs)
>
>  grub_fs_t EXPORT_FUNC(grub_fs_probe) (grub_device_t device);
>
> +#define ENV_BTRFS_OFFSET (256)
> +
>  #endif /* ! GRUB_FS_HEADER */
> diff --git a/util/grub-editenv.c b/util/grub-editenv.c
> index db6f187cc..31103df1d 100644
> --- a/util/grub-editenv.c
> +++ b/util/grub-editenv.c
> @@ -23,8 +23,11 @@
>  #include <grub/util/misc.h>
>  #include <grub/lib/envblk.h>
>  #include <grub/i18n.h>
> -#include <grub/emu/hostfile.h>
> +#include <grub/emu/hostdisk.h>
>  #include <grub/util/install.h>
> +#include <grub/emu/getroot.h>
> +#include <grub/fs.h>
> +#include <grub/crypto.h>
>
>  #include <stdio.h>
>  #include <unistd.h>
> @@ -120,6 +123,142 @@ block, use `rm %s'."),
>    NULL, help_filter, NULL
>  };
>
> +struct fs_envblk_spec {
> +  const char *fs_name;
> +  int offset;
> +  int size;
> +} fs_envblk_spec[] =3D {
> +  { "btrfs", ENV_BTRFS_OFFSET * 1024, GRUB_DISK_SECTOR_SIZE },
> +  { NULL, 0, 0 }
> +};
> +
> +struct fs_envblk {
> +  struct fs_envblk_spec *spec;
> +  const char *dev;
> +};
> +
> +typedef struct fs_envblk_spec *fs_envblk_spec_t;
> +typedef struct fs_envblk *fs_envblk_t;
> +
> +fs_envblk_t fs_envblk =3D NULL;
> +
> +static int
> +read_envblk_fs (const char *varname, const char *value, void *hook_data)
> +{
> +  grub_envblk_t *p_envblk =3D (grub_envblk_t *)hook_data;
> +
> +  if (!p_envblk || !fs_envblk)
> +    return 0;
> +
> +  if (strcmp (varname, "env_block") =3D=3D 0)
> +    {
> +      int off, sz;
> +      char *p;
> +
> +      off =3D strtol (value, &p, 10);
> +      if (*p =3D=3D '+')
> +       sz =3D strtol (p+1, &p, 10);
> +      else
> +       return 0;
> +
> +      if (*p =3D=3D '\0')
> +       {
> +         FILE *fp;
> +         char *buf;
> +
> +         off <<=3D GRUB_DISK_SECTOR_BITS;
> +         sz <<=3D GRUB_DISK_SECTOR_BITS;
> +
> +         fp =3D grub_util_fopen (fs_envblk->dev, "rb");
> +         if (! fp)
> +           grub_util_error (_("cannot open `%s': %s"), fs_envblk->dev,
> +                               strerror (errno));
> +
> +
> +         if (fseek (fp, off, SEEK_SET) < 0)
> +           grub_util_error (_("cannot seek `%s': %s"), fs_envblk->dev,
> +                               strerror (errno));
> +
> +         buf =3D xmalloc (sz);
> +         if ((fread (buf, 1, sz, fp)) !=3D sz)
> +           grub_util_error (_("cannot read `%s': %s"), fs_envblk->dev,
> +                               strerror (errno));
> +
> +         fclose (fp);
> +
> +         *p_envblk =3D grub_envblk_open (buf, sz);
> +       }
> +    }
> +
> +  return 0;
> +}
> +
> +static void
> +create_envblk_fs (void)
> +{
> +  FILE *fp;
> +  char *buf;
> +  const char *device;
> +  int offset, size;
> +
> +  if (!fs_envblk)
> +    return;
> +
> +  device =3D fs_envblk->dev;
> +  offset =3D fs_envblk->spec->offset;
> +  size =3D fs_envblk->spec->size;
> +
> +  fp =3D grub_util_fopen (device, "r+b");
> +  if (! fp)
> +    grub_util_error (_("cannot open `%s': %s"), device, strerror (errno)=
);
> +
> +  buf =3D xmalloc (size);
> +  memcpy (buf, GRUB_ENVBLK_SIGNATURE, sizeof (GRUB_ENVBLK_SIGNATURE) - 1=
);
> +  memset (buf + sizeof (GRUB_ENVBLK_SIGNATURE) - 1, '#', size - sizeof
> (GRUB_ENVBLK_SIGNATURE) + 1);
> +
> +  if (fseek (fp, offset, SEEK_SET) < 0)
> +    grub_util_error (_("cannot seek `%s': %s"), device, strerror (errno)=
);
> +
> +  if (fwrite (buf, 1, size, fp) !=3D size)
> +    grub_util_error (_("cannot write to `%s': %s"), device, strerror
> (errno));
> +
> +  grub_util_file_sync (fp);
> +  free (buf);
> +  fclose (fp);
> +}
> +
> +static grub_envblk_t
> +open_envblk_fs (grub_envblk_t envblk)
> +{
> +  grub_envblk_t envblk_fs =3D NULL;
> +  char *val;
> +  int offset, size;
> +
> +  if (!fs_envblk)
> +    return NULL;
> +
> +  offset =3D fs_envblk->spec->offset;
> +  size =3D fs_envblk->spec->size;
> +
> +  grub_envblk_iterate (envblk, &envblk_fs, read_envblk_fs);
> +
> +  if (envblk_fs && grub_envblk_size (envblk_fs) =3D=3D size)
> +    return envblk_fs;
> +
> +  create_envblk_fs ();
> +
> +  offset =3D offset >> GRUB_DISK_SECTOR_BITS;
> +  size =3D  (size + GRUB_DISK_SECTOR_SIZE - 1) >> GRUB_DISK_SECTOR_BITS;
> +
> +  val =3D xasprintf ("%d+%d", offset, size);
> +  if (! grub_envblk_set (envblk, "env_block", val))
> +    grub_util_error ("%s", _("environment block too small"));
> +  grub_envblk_iterate (envblk, &envblk_fs, read_envblk_fs);
> +  free (val);
> +
> +  return envblk_fs;
> +}
> +
>  static grub_envblk_t
>  open_envblk_file (const char *name)
>  {
> @@ -182,10 +321,17 @@ static void
>  list_variables (const char *name)
>  {
>    grub_envblk_t envblk;
> +  grub_envblk_t envblk_fs =3D NULL;
>
>    envblk =3D open_envblk_file (name);
> +  grub_envblk_iterate (envblk, &envblk_fs, read_envblk_fs);
>    grub_envblk_iterate (envblk, NULL, print_var);
>    grub_envblk_close (envblk);
> +  if (envblk_fs)
> +    {
> +      grub_envblk_iterate (envblk_fs, NULL, print_var);
> +      grub_envblk_close (envblk_fs);
> +    }
>  }
>
>  static void
> @@ -208,6 +354,38 @@ write_envblk (const char *name, grub_envblk_t envblk=
)
>    fclose (fp);
>  }
>
> +static void
> +write_envblk_fs (grub_envblk_t envblk)
> +{
> +  FILE *fp;
> +  const char *device;
> +  int offset, size;
> +
> +  if (!fs_envblk)
> +    return;
> +
> +  device =3D fs_envblk->dev;
> +  offset =3D fs_envblk->spec->offset;
> +  size =3D fs_envblk->spec->size;
> +
> +  if (grub_envblk_size (envblk) > size)
> +    grub_util_error ("%s", _("environment block too small"));
> +
> +  fp =3D grub_util_fopen (device, "r+b");
> +
> +  if (! fp)
> +    grub_util_error (_("cannot open `%s': %s"), device, strerror (errno)=
);
> +
> +  if (fseek (fp, offset, SEEK_SET) < 0)
> +    grub_util_error (_("cannot seek `%s': %s"), device, strerror (errno)=
);
> +
> +  if (fwrite (grub_envblk_buffer (envblk), 1, grub_envblk_size (envblk),
> fp) !=3D grub_envblk_size (envblk))
> +    grub_util_error (_("cannot write to `%s': %s"), device, strerror
> (errno));
> +
> +  grub_util_file_sync (fp);
> +  fclose (fp);
> +}
> +
>  static void
>  set_variables (const char *name, int argc, char *argv[])
>  {
> @@ -224,8 +402,27 @@ set_variables (const char *name, int argc, char
> *argv[])
>
>        *(p++) =3D 0;
>
> -      if (! grub_envblk_set (envblk, argv[0], p))
> -        grub_util_error ("%s", _("environment block too small"));
> +      if ((strcmp (argv[0], "next_entry") =3D=3D 0 ||
> +         strcmp (argv[0], "health_checker_flag") =3D=3D 0) && fs_envblk)
> +       {
> +         grub_envblk_t envblk_fs;
> +         envblk_fs =3D open_envblk_fs (envblk);
> +         if (!envblk_fs)
> +           grub_util_error ("%s", _("can't open fs environment block"));
> +         if (! grub_envblk_set (envblk_fs, argv[0], p))
> +           grub_util_error ("%s", _("environment block too small"));
> +         write_envblk_fs (envblk_fs);
> +         grub_envblk_close (envblk_fs);
> +       }
> +      else if (strcmp (argv[0], "env_block") =3D=3D 0)
> +       {
> +         grub_util_warn ("can't set env_block as it's read-only");
> +       }
> +      else
> +       {
> +         if (! grub_envblk_set (envblk, argv[0], p))
> +           grub_util_error ("%s", _("environment block too small"));
> +       }
>
>        argc--;
>        argv++;
> @@ -239,20 +436,151 @@ static void
>  unset_variables (const char *name, int argc, char *argv[])
>  {
>    grub_envblk_t envblk;
> +  grub_envblk_t envblk_fs;
>
>    envblk =3D open_envblk_file (name);
> +
> +  envblk_fs =3D NULL;
> +  if (fs_envblk)
> +    envblk_fs =3D open_envblk_fs (envblk);
> +
>    while (argc)
>      {
>        grub_envblk_delete (envblk, argv[0]);
>
> +      if (envblk_fs)
> +       grub_envblk_delete (envblk_fs, argv[0]);
> +
>        argc--;
>        argv++;
>      }
>
>    write_envblk (name, envblk);
>    grub_envblk_close (envblk);
> +
> +  if (envblk_fs)
> +    {
> +      write_envblk_fs (envblk_fs);
> +      grub_envblk_close (envblk_fs);
> +    }
> +}
> +
> +int have_abstraction =3D 0;
> +static void
> +probe_abstraction (grub_disk_t disk)
> +{
> +  if (disk->partition =3D=3D NULL)
> +    grub_util_info ("no partition map found for %s", disk->name);
> +
> +  if (disk->dev->id =3D=3D GRUB_DISK_DEVICE_DISKFILTER_ID ||
> +      disk->dev->id =3D=3D GRUB_DISK_DEVICE_CRYPTODISK_ID)
> +    {
> +      have_abstraction =3D 1;
> +    }
>  }
>
> +static fs_envblk_t
> +probe_fs_envblk (fs_envblk_spec_t spec)
> +{
> +  char **grub_devices;
> +  char **curdev, **curdrive;
> +  size_t ndev =3D 0;
> +  char **grub_drives;
> +  grub_device_t grub_dev =3D NULL;
> +  grub_fs_t grub_fs;
> +  const char *fs_envblk_device;
> +
> +#ifdef __s390x__
> +  return NULL;
> +#endif
> +
> +  grub_util_biosdisk_init (DEFAULT_DEVICE_MAP);
> +  grub_init_all ();
> +  grub_gcry_init_all ();
> +
> +  grub_lvm_fini ();
> +  grub_mdraid09_fini ();
> +  grub_mdraid1x_fini ();
> +  grub_diskfilter_fini ();
> +  grub_diskfilter_init ();
> +  grub_mdraid09_init ();
> +  grub_mdraid1x_init ();
> +  grub_lvm_init ();
> +
> +  grub_devices =3D grub_guess_root_devices (DEFAULT_DIRECTORY);
> +
> +  if (!grub_devices || !grub_devices[0])
> +    grub_util_error (_("cannot find a device for %s (is /dev mounted?)")=
,
> DEFAULT_DIRECTORY);
> +
> +  fs_envblk_device =3D grub_devices[0];
> +
> +  for (curdev =3D grub_devices; *curdev; curdev++)
> +    {
> +      grub_util_pull_device (*curdev);
> +      ndev++;
> +    }
> +
> +  grub_drives =3D xcalloc ((ndev + 1), sizeof (grub_drives[0]));
> +
> +  for (curdev =3D grub_devices, curdrive =3D grub_drives; *curdev; curde=
v++,
> +       curdrive++)
> +    {
> +      *curdrive =3D grub_util_get_grub_dev (*curdev);
> +      if (! *curdrive)
> +       grub_util_error (_("cannot find a GRUB drive for %s.  Check your
> device.map"),
> +                        *curdev);
> +    }
> +  *curdrive =3D 0;
> +
> +  grub_dev =3D grub_device_open (grub_drives[0]);
> +  if (! grub_dev)
> +    grub_util_error ("%s", grub_errmsg);
> +
> +  grub_fs =3D grub_fs_probe (grub_dev);
> +  if (! grub_fs)
> +    grub_util_error ("%s", grub_errmsg);
> +
> +  if (grub_dev->disk)
> +    {
> +      probe_abstraction (grub_dev->disk);
> +    }
> +  for (curdrive =3D grub_drives + 1; *curdrive; curdrive++)
> +    {
> +      grub_device_t dev =3D grub_device_open (*curdrive);
> +      if (!dev)
> +       continue;
> +      if (dev->disk)
> +       probe_abstraction (dev->disk);
> +      grub_device_close (dev);
> +    }
> +
> +  free (grub_drives);
> +  grub_device_close (grub_dev);
> +  grub_gcry_fini_all ();
> +  grub_fini_all ();
> +  grub_util_biosdisk_fini ();
> +
> +  fs_envblk_spec_t p;
> +
> +  for (p =3D spec; p->fs_name; p++)
> +    {
> +      if (strcmp (grub_fs->name, p->fs_name) =3D=3D 0 && !have_abstracti=
on)
> +       {
> +         if (p->offset % GRUB_DISK_SECTOR_SIZE =3D=3D 0 &&
> +             p->size % GRUB_DISK_SECTOR_SIZE =3D=3D 0)
> +           {
> +             fs_envblk =3D xmalloc (sizeof (fs_envblk_t));
> +             fs_envblk->spec =3D p;
> +             fs_envblk->dev =3D strdup(fs_envblk_device);
> +             return fs_envblk;
> +           }
> +       }
> +    }
> +
> +  return NULL;
> +}
> +
> +
>  int
>  main (int argc, char *argv[])
>  {
> @@ -284,6 +612,9 @@ main (int argc, char *argv[])
>        command  =3D argv[curindex++];
>      }
>
> +  if (strcmp (filename, DEFAULT_ENVBLK_PATH) =3D=3D 0)
> +    fs_envblk =3D probe_fs_envblk (fs_envblk_spec);
> +
>    if (strcmp (command, "create") =3D=3D 0)
>      grub_util_create_envblk_file (filename);
>    else if (strcmp (command, "list") =3D=3D 0)
> diff --git a/util/grub.d/00_header.in b/util/grub.d/00_header.in
> index f86b69bad..0d3928df6 100644
> --- a/util/grub.d/00_header.in
> +++ b/util/grub.d/00_header.in
> @@ -46,6 +46,13 @@ cat << EOF
>  if [ -s \$prefix/grubenv ]; then
>    load_env
>  fi
> +
> +if [ "\${env_block}" ] ; then
> +  set env_block=3D"(\${root})\${env_block}"
> +  export env_block
> +  load_env -f "\${env_block}"
> +fi
> +
>  EOF
>  if [ "x$GRUB_BUTTON_CMOS_ADDRESS" !=3D "x" ]; then
>      cat <<EOF
> @@ -55,6 +62,9 @@ elif [ "\${next_entry}" ] ; then
>     set default=3D"\${next_entry}"
>     set next_entry=3D
>     save_env next_entry
> +   if [ "\${env_block}" ] ; then
> +     save_env -f "\${env_block}" next_entry
> +   fi
>     set boot_once=3Dtrue
>  else
>     set default=3D"${GRUB_DEFAULT}"
> @@ -66,6 +76,9 @@ if [ "\${next_entry}" ] ; then
>     set default=3D"\${next_entry}"
>     set next_entry=3D
>     save_env next_entry
> +   if [ "\${env_block}" ] ; then
> +     save_env -f "\${env_block}" next_entry
> +   fi
>     set boot_once=3Dtrue
>  else
>     set default=3D"${GRUB_DEFAULT}"
> @@ -93,7 +106,12 @@ fi
>  function savedefault {
>    if [ -z "\${boot_once}" ]; then
>      saved_entry=3D"\${chosen}"
> -    save_env saved_entry
> +    if [ "\${env_block}" ] ; then
> +      save_env -f "\${env_block}" saved_entry
> +    else
> +      save_env saved_entry
> +    fi
> +
>    fi
>  }
>
> --
> 2.50.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000065abab063a6c4232
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hello,</div><div>We have some fedora maintainers and =
users who are eager to have this patch (<a href=3D"https://bugzilla.redhat.=
com/show_bug.cgi?id=3D2372973">https://bugzilla.redhat.com/show_bug.cgi?id=
=3D2372973</a>), so we would really appreciate if it could get review asap.=
 SUSE have been carrying it for about a year <a href=3D"https://build.opens=
use.org/projects/Base:System/packages/grub2/files/grub2-grubenv-in-btrfs-he=
ader.patch">https://build.opensuse.org/projects/Base:System/packages/grub2/=
files/grub2-grubenv-in-btrfs-header.patch</a></div><div><br></div><div>than=
k you so much!</div><div>marta</div></div><br><div class=3D"gmail_quote gma=
il_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Jul 11, 2=
025 at 6:24=E2=80=AFAM Michael Chang via Grub-devel &lt;<a href=3D"mailto:g=
rub-devel@gnu.org">grub-devel@gnu.org</a>&gt; wrote:<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px soli=
d rgb(204,204,204);padding-left:1ex">On Btrfs, GRUB cannot update the envir=
onment block (grubenv) because<br>
file based writes via blocklists are incompatible with Btrfs COW (Copy<br>
On Write) design. Although GRUB=E2=80=99s filesystem drivers are read only,=
<br>
environment updates rely on raw block access to fixed locations, which<br>
is not safe on Btrfs due to its dynamic block relocation.<br>
<br>
To address this, we introduce support for storing the GRUB environment<br>
block in a fixed block within Btrfs reserved bootloader area, an unused<br>
region in the device header intended for bootloader use.<br>
<br>
This patch adds fs_envblk helpers to grub-editenv for accessing the<br>
reserved area directly. Variables that require runtime write access<br>
during boot, such as next_entry, will be mirrored into this external<br>
block. Other variables will remain stored in the file based grubenv so<br>
they can keep per snapshot.<br>
<br>
The embedding logic is also updated to mark the reserved area as used to<br=
>
avoid conflicts with embedded core images.<br>
<br>
This enables support for runtime environment updates on Btrfs root<br>
volumes, allowing tools like grub-reboot to boot an entry once.<br>
<br>
Signed-off-by: Michael Chang &lt;<a href=3D"mailto:mchang@suse.com" target=
=3D"_blank">mchang@suse.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/btrfs.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 =C2=A03 +-<br>
=C2=A0include/grub/fs.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A02 +<br>
=C2=A0util/grub-editenv.c=C2=A0 =C2=A0 =C2=A0 | 337 +++++++++++++++++++++++=
+++++++++++++++-<br>
=C2=A0util/grub.d/<a href=3D"http://00_header.in" rel=3D"noreferrer" target=
=3D"_blank">00_header.in</a> |=C2=A0 20 ++-<br>
=C2=A04 files changed, 357 insertions(+), 5 deletions(-)<br>
<br>
diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c<br>
index 7bf8d922f..ceacc1151 100644<br>
--- a/grub-core/fs/btrfs.c<br>
+++ b/grub-core/fs/btrfs.c<br>
@@ -2341,7 +2341,7 @@ struct embed_region {<br>
<br>
=C2=A0static const struct {<br>
=C2=A0 =C2=A0struct embed_region available;<br>
-=C2=A0 struct embed_region used[6];<br>
+=C2=A0 struct embed_region used[7];<br>
=C2=A0} btrfs_head =3D {<br>
=C2=A0 =C2=A0.available =3D {0, GRUB_DISK_KiB_TO_SECTORS (1024)}, /* The fi=
rst 1 MiB. */<br>
=C2=A0 =C2=A0.used =3D {<br>
@@ -2349,6 +2349,7 @@ static const struct {<br>
=C2=A0 =C2=A0 =C2=A0{GRUB_DISK_KiB_TO_SECTORS (64) - 1, 1},=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Ov=
erflow guard. */<br>
=C2=A0 =C2=A0 =C2=A0{GRUB_DISK_KiB_TO_SECTORS (64), GRUB_DISK_KiB_TO_SECTOR=
S (4)}, /* 4 KiB superblock. */<br>
=C2=A0 =C2=A0 =C2=A0{GRUB_DISK_KiB_TO_SECTORS (68), 1},=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 /* Overflow guard. */<br>
+=C2=A0 =C2=A0 {GRUB_DISK_KiB_TO_SECTORS (ENV_BTRFS_OFFSET) - 1, 3},=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Environment Block. */<br>
=C2=A0 =C2=A0 =C2=A0{GRUB_DISK_KiB_TO_SECTORS (1024) - 1, 1},=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Overflow =
guard. */<br>
=C2=A0 =C2=A0 =C2=A0{0, 0}=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0/* Array terminator. */<br>
=C2=A0 =C2=A0}<br>
diff --git a/include/grub/fs.h b/include/grub/fs.h<br>
index df4c93b16..9c8206133 100644<br>
--- a/include/grub/fs.h<br>
+++ b/include/grub/fs.h<br>
@@ -132,4 +132,6 @@ grub_fs_unregister (grub_fs_t fs)<br>
<br>
=C2=A0grub_fs_t EXPORT_FUNC(grub_fs_probe) (grub_device_t device);<br>
<br>
+#define ENV_BTRFS_OFFSET (256)<br>
+<br>
=C2=A0#endif /* ! GRUB_FS_HEADER */<br>
diff --git a/util/grub-editenv.c b/util/grub-editenv.c<br>
index db6f187cc..31103df1d 100644<br>
--- a/util/grub-editenv.c<br>
+++ b/util/grub-editenv.c<br>
@@ -23,8 +23,11 @@<br>
=C2=A0#include &lt;grub/util/misc.h&gt;<br>
=C2=A0#include &lt;grub/lib/envblk.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
-#include &lt;grub/emu/hostfile.h&gt;<br>
+#include &lt;grub/emu/hostdisk.h&gt;<br>
=C2=A0#include &lt;grub/util/install.h&gt;<br>
+#include &lt;grub/emu/getroot.h&gt;<br>
+#include &lt;grub/fs.h&gt;<br>
+#include &lt;grub/crypto.h&gt;<br>
<br>
=C2=A0#include &lt;stdio.h&gt;<br>
=C2=A0#include &lt;unistd.h&gt;<br>
@@ -120,6 +123,142 @@ block, use `rm %s&#39;.&quot;),<br>
=C2=A0 =C2=A0NULL, help_filter, NULL<br>
=C2=A0};<br>
<br>
+struct fs_envblk_spec {<br>
+=C2=A0 const char *fs_name;<br>
+=C2=A0 int offset;<br>
+=C2=A0 int size;<br>
+} fs_envblk_spec[] =3D {<br>
+=C2=A0 { &quot;btrfs&quot;, ENV_BTRFS_OFFSET * 1024, GRUB_DISK_SECTOR_SIZE=
 },<br>
+=C2=A0 { NULL, 0, 0 }<br>
+};<br>
+<br>
+struct fs_envblk {<br>
+=C2=A0 struct fs_envblk_spec *spec;<br>
+=C2=A0 const char *dev;<br>
+};<br>
+<br>
+typedef struct fs_envblk_spec *fs_envblk_spec_t;<br>
+typedef struct fs_envblk *fs_envblk_t;<br>
+<br>
+fs_envblk_t fs_envblk =3D NULL;<br>
+<br>
+static int<br>
+read_envblk_fs (const char *varname, const char *value, void *hook_data)<b=
r>
+{<br>
+=C2=A0 grub_envblk_t *p_envblk =3D (grub_envblk_t *)hook_data;<br>
+<br>
+=C2=A0 if (!p_envblk || !fs_envblk)<br>
+=C2=A0 =C2=A0 return 0;<br>
+<br>
+=C2=A0 if (strcmp (varname, &quot;env_block&quot;) =3D=3D 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 int off, sz;<br>
+=C2=A0 =C2=A0 =C2=A0 char *p;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 off =3D strtol (value, &amp;p, 10);<br>
+=C2=A0 =C2=A0 =C2=A0 if (*p =3D=3D &#39;+&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0sz =3D strtol (p+1, &amp;p, 10);<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (*p =3D=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0FILE *fp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0char *buf;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0off &lt;&lt;=3D GRUB_DISK_SECTOR_BITS;<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sz &lt;&lt;=3D GRUB_DISK_SECTOR_BITS;<br=
>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fp =3D grub_util_fopen (fs_envblk-&gt;de=
v, &quot;rb&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (! fp)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;cannot o=
pen `%s&#39;: %s&quot;), fs_envblk-&gt;dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strerror (errno));<br>
+<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (fseek (fp, off, SEEK_SET) &lt; 0)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;cannot s=
eek `%s&#39;: %s&quot;), fs_envblk-&gt;dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strerror (errno));<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0buf =3D xmalloc (sz);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ((fread (buf, 1, sz, fp)) !=3D sz)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;cannot r=
ead `%s&#39;: %s&quot;), fs_envblk-&gt;dev,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strerror (errno));<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fclose (fp);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*p_envblk =3D grub_envblk_open (buf, sz)=
;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return 0;<br>
+}<br>
+<br>
+static void<br>
+create_envblk_fs (void)<br>
+{<br>
+=C2=A0 FILE *fp;<br>
+=C2=A0 char *buf;<br>
+=C2=A0 const char *device;<br>
+=C2=A0 int offset, size;<br>
+<br>
+=C2=A0 if (!fs_envblk)<br>
+=C2=A0 =C2=A0 return;<br>
+<br>
+=C2=A0 device =3D fs_envblk-&gt;dev;<br>
+=C2=A0 offset =3D fs_envblk-&gt;spec-&gt;offset;<br>
+=C2=A0 size =3D fs_envblk-&gt;spec-&gt;size;<br>
+<br>
+=C2=A0 fp =3D grub_util_fopen (device, &quot;r+b&quot;);<br>
+=C2=A0 if (! fp)<br>
+=C2=A0 =C2=A0 grub_util_error (_(&quot;cannot open `%s&#39;: %s&quot;), de=
vice, strerror (errno));<br>
+<br>
+=C2=A0 buf =3D xmalloc (size);<br>
+=C2=A0 memcpy (buf, GRUB_ENVBLK_SIGNATURE, sizeof (GRUB_ENVBLK_SIGNATURE) =
- 1);<br>
+=C2=A0 memset (buf + sizeof (GRUB_ENVBLK_SIGNATURE) - 1, &#39;#&#39;, size=
 - sizeof (GRUB_ENVBLK_SIGNATURE) + 1);<br>
+<br>
+=C2=A0 if (fseek (fp, offset, SEEK_SET) &lt; 0)<br>
+=C2=A0 =C2=A0 grub_util_error (_(&quot;cannot seek `%s&#39;: %s&quot;), de=
vice, strerror (errno));<br>
+<br>
+=C2=A0 if (fwrite (buf, 1, size, fp) !=3D size)<br>
+=C2=A0 =C2=A0 grub_util_error (_(&quot;cannot write to `%s&#39;: %s&quot;)=
, device, strerror (errno));<br>
+<br>
+=C2=A0 grub_util_file_sync (fp);<br>
+=C2=A0 free (buf);<br>
+=C2=A0 fclose (fp);<br>
+}<br>
+<br>
+static grub_envblk_t<br>
+open_envblk_fs (grub_envblk_t envblk)<br>
+{<br>
+=C2=A0 grub_envblk_t envblk_fs =3D NULL;<br>
+=C2=A0 char *val;<br>
+=C2=A0 int offset, size;<br>
+<br>
+=C2=A0 if (!fs_envblk)<br>
+=C2=A0 =C2=A0 return NULL;<br>
+<br>
+=C2=A0 offset =3D fs_envblk-&gt;spec-&gt;offset;<br>
+=C2=A0 size =3D fs_envblk-&gt;spec-&gt;size;<br>
+<br>
+=C2=A0 grub_envblk_iterate (envblk, &amp;envblk_fs, read_envblk_fs);<br>
+<br>
+=C2=A0 if (envblk_fs &amp;&amp; grub_envblk_size (envblk_fs) =3D=3D size)<=
br>
+=C2=A0 =C2=A0 return envblk_fs;<br>
+<br>
+=C2=A0 create_envblk_fs ();<br>
+<br>
+=C2=A0 offset =3D offset &gt;&gt; GRUB_DISK_SECTOR_BITS;<br>
+=C2=A0 size =3D=C2=A0 (size + GRUB_DISK_SECTOR_SIZE - 1) &gt;&gt; GRUB_DIS=
K_SECTOR_BITS;<br>
+<br>
+=C2=A0 val =3D xasprintf (&quot;%d+%d&quot;, offset, size);<br>
+=C2=A0 if (! grub_envblk_set (envblk, &quot;env_block&quot;, val))<br>
+=C2=A0 =C2=A0 grub_util_error (&quot;%s&quot;, _(&quot;environment block t=
oo small&quot;));<br>
+=C2=A0 grub_envblk_iterate (envblk, &amp;envblk_fs, read_envblk_fs);<br>
+=C2=A0 free (val);<br>
+<br>
+=C2=A0 return envblk_fs;<br>
+}<br>
+<br>
=C2=A0static grub_envblk_t<br>
=C2=A0open_envblk_file (const char *name)<br>
=C2=A0{<br>
@@ -182,10 +321,17 @@ static void<br>
=C2=A0list_variables (const char *name)<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_envblk_t envblk;<br>
+=C2=A0 grub_envblk_t envblk_fs =3D NULL;<br>
<br>
=C2=A0 =C2=A0envblk =3D open_envblk_file (name);<br>
+=C2=A0 grub_envblk_iterate (envblk, &amp;envblk_fs, read_envblk_fs);<br>
=C2=A0 =C2=A0grub_envblk_iterate (envblk, NULL, print_var);<br>
=C2=A0 =C2=A0grub_envblk_close (envblk);<br>
+=C2=A0 if (envblk_fs)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_envblk_iterate (envblk_fs, NULL, print_var);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_envblk_close (envblk_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0}<br>
<br>
=C2=A0static void<br>
@@ -208,6 +354,38 @@ write_envblk (const char *name, grub_envblk_t envblk)<=
br>
=C2=A0 =C2=A0fclose (fp);<br>
=C2=A0}<br>
<br>
+static void<br>
+write_envblk_fs (grub_envblk_t envblk)<br>
+{<br>
+=C2=A0 FILE *fp;<br>
+=C2=A0 const char *device;<br>
+=C2=A0 int offset, size;<br>
+<br>
+=C2=A0 if (!fs_envblk)<br>
+=C2=A0 =C2=A0 return;<br>
+<br>
+=C2=A0 device =3D fs_envblk-&gt;dev;<br>
+=C2=A0 offset =3D fs_envblk-&gt;spec-&gt;offset;<br>
+=C2=A0 size =3D fs_envblk-&gt;spec-&gt;size;<br>
+<br>
+=C2=A0 if (grub_envblk_size (envblk) &gt; size)<br>
+=C2=A0 =C2=A0 grub_util_error (&quot;%s&quot;, _(&quot;environment block t=
oo small&quot;));<br>
+<br>
+=C2=A0 fp =3D grub_util_fopen (device, &quot;r+b&quot;);<br>
+<br>
+=C2=A0 if (! fp)<br>
+=C2=A0 =C2=A0 grub_util_error (_(&quot;cannot open `%s&#39;: %s&quot;), de=
vice, strerror (errno));<br>
+<br>
+=C2=A0 if (fseek (fp, offset, SEEK_SET) &lt; 0)<br>
+=C2=A0 =C2=A0 grub_util_error (_(&quot;cannot seek `%s&#39;: %s&quot;), de=
vice, strerror (errno));<br>
+<br>
+=C2=A0 if (fwrite (grub_envblk_buffer (envblk), 1, grub_envblk_size (envbl=
k), fp) !=3D grub_envblk_size (envblk))<br>
+=C2=A0 =C2=A0 grub_util_error (_(&quot;cannot write to `%s&#39;: %s&quot;)=
, device, strerror (errno));<br>
+<br>
+=C2=A0 grub_util_file_sync (fp);<br>
+=C2=A0 fclose (fp);<br>
+}<br>
+<br>
=C2=A0static void<br>
=C2=A0set_variables (const char *name, int argc, char *argv[])<br>
=C2=A0{<br>
@@ -224,8 +402,27 @@ set_variables (const char *name, int argc, char *argv[=
])<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0*(p++) =3D 0;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 if (! grub_envblk_set (envblk, argv[0], p))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_error (&quot;%s&quot;, _(&quot;envir=
onment block too small&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 if ((strcmp (argv[0], &quot;next_entry&quot;) =3D=3D =
0 ||<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0strcmp (argv[0], &quot;health_checker_fl=
ag&quot;) =3D=3D 0) &amp;&amp; fs_envblk)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_envblk_t envblk_fs;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0envblk_fs =3D open_envblk_fs (envblk);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!envblk_fs)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (&quot;%s&quot;, =
_(&quot;can&#39;t open fs environment block&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (! grub_envblk_set (envblk_fs, argv[0=
], p))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (&quot;%s&quot;, =
_(&quot;environment block too small&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0write_envblk_fs (envblk_fs);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_envblk_close (envblk_fs);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else if (strcmp (argv[0], &quot;env_block&quot;) =3D=
=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_warn (&quot;can&#39;t set env_=
block as it&#39;s read-only&quot;);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (! grub_envblk_set (envblk, argv[0], =
p))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (&quot;%s&quot;, =
_(&quot;environment block too small&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0argc--;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0argv++;<br>
@@ -239,20 +436,151 @@ static void<br>
=C2=A0unset_variables (const char *name, int argc, char *argv[])<br>
=C2=A0{<br>
=C2=A0 =C2=A0grub_envblk_t envblk;<br>
+=C2=A0 grub_envblk_t envblk_fs;<br>
<br>
=C2=A0 =C2=A0envblk =3D open_envblk_file (name);<br>
+<br>
+=C2=A0 envblk_fs =3D NULL;<br>
+=C2=A0 if (fs_envblk)<br>
+=C2=A0 =C2=A0 envblk_fs =3D open_envblk_fs (envblk);<br>
+<br>
=C2=A0 =C2=A0while (argc)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_envblk_delete (envblk, argv[0]);<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 if (envblk_fs)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_envblk_delete (envblk_fs, argv[0]);<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0argc--;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0argv++;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0write_envblk (name, envblk);<br>
=C2=A0 =C2=A0grub_envblk_close (envblk);<br>
+<br>
+=C2=A0 if (envblk_fs)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 write_envblk_fs (envblk_fs);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_envblk_close (envblk_fs);<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
+int have_abstraction =3D 0;<br>
+static void<br>
+probe_abstraction (grub_disk_t disk)<br>
+{<br>
+=C2=A0 if (disk-&gt;partition =3D=3D NULL)<br>
+=C2=A0 =C2=A0 grub_util_info (&quot;no partition map found for %s&quot;, d=
isk-&gt;name);<br>
+<br>
+=C2=A0 if (disk-&gt;dev-&gt;id =3D=3D GRUB_DISK_DEVICE_DISKFILTER_ID ||<br=
>
+=C2=A0 =C2=A0 =C2=A0 disk-&gt;dev-&gt;id =3D=3D GRUB_DISK_DEVICE_CRYPTODIS=
K_ID)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 have_abstraction =3D 1;<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0}<br>
<br>
+static fs_envblk_t<br>
+probe_fs_envblk (fs_envblk_spec_t spec)<br>
+{<br>
+=C2=A0 char **grub_devices;<br>
+=C2=A0 char **curdev, **curdrive;<br>
+=C2=A0 size_t ndev =3D 0;<br>
+=C2=A0 char **grub_drives;<br>
+=C2=A0 grub_device_t grub_dev =3D NULL;<br>
+=C2=A0 grub_fs_t grub_fs;<br>
+=C2=A0 const char *fs_envblk_device;<br>
+<br>
+#ifdef __s390x__<br>
+=C2=A0 return NULL;<br>
+#endif<br>
+<br>
+=C2=A0 grub_util_biosdisk_init (DEFAULT_DEVICE_MAP);<br>
+=C2=A0 grub_init_all ();<br>
+=C2=A0 grub_gcry_init_all ();<br>
+<br>
+=C2=A0 grub_lvm_fini ();<br>
+=C2=A0 grub_mdraid09_fini ();<br>
+=C2=A0 grub_mdraid1x_fini ();<br>
+=C2=A0 grub_diskfilter_fini ();<br>
+=C2=A0 grub_diskfilter_init ();<br>
+=C2=A0 grub_mdraid09_init ();<br>
+=C2=A0 grub_mdraid1x_init ();<br>
+=C2=A0 grub_lvm_init ();<br>
+<br>
+=C2=A0 grub_devices =3D grub_guess_root_devices (DEFAULT_DIRECTORY);<br>
+<br>
+=C2=A0 if (!grub_devices || !grub_devices[0])<br>
+=C2=A0 =C2=A0 grub_util_error (_(&quot;cannot find a device for %s (is /de=
v mounted?)&quot;), DEFAULT_DIRECTORY);<br>
+<br>
+=C2=A0 fs_envblk_device =3D grub_devices[0];<br>
+<br>
+=C2=A0 for (curdev =3D grub_devices; *curdev; curdev++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_util_pull_device (*curdev);<br>
+=C2=A0 =C2=A0 =C2=A0 ndev++;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 grub_drives =3D xcalloc ((ndev + 1), sizeof (grub_drives[0]));<br>
+<br>
+=C2=A0 for (curdev =3D grub_devices, curdrive =3D grub_drives; *curdev; cu=
rdev++,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0curdrive++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 *curdrive =3D grub_util_get_grub_dev (*curdev);<br>
+=C2=A0 =C2=A0 =C2=A0 if (! *curdrive)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;cannot find a GRUB dri=
ve for %s.=C2=A0 Check your device.map&quot;),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 *curdev);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 *curdrive =3D 0;<br>
+<br>
+=C2=A0 grub_dev =3D grub_device_open (grub_drives[0]);<br>
+=C2=A0 if (! grub_dev)<br>
+=C2=A0 =C2=A0 grub_util_error (&quot;%s&quot;, grub_errmsg);<br>
+<br>
+=C2=A0 grub_fs =3D grub_fs_probe (grub_dev);<br>
+=C2=A0 if (! grub_fs)<br>
+=C2=A0 =C2=A0 grub_util_error (&quot;%s&quot;, grub_errmsg);<br>
+<br>
+=C2=A0 if (grub_dev-&gt;disk)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 probe_abstraction (grub_dev-&gt;disk);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 for (curdrive =3D grub_drives + 1; *curdrive; curdrive++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_device_t dev =3D grub_device_open (*curdrive);<b=
r>
+=C2=A0 =C2=A0 =C2=A0 if (!dev)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>
+=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0probe_abstraction (dev-&gt;disk);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 free (grub_drives);<br>
+=C2=A0 grub_device_close (grub_dev);<br>
+=C2=A0 grub_gcry_fini_all ();<br>
+=C2=A0 grub_fini_all ();<br>
+=C2=A0 grub_util_biosdisk_fini ();<br>
+<br>
+=C2=A0 fs_envblk_spec_t p;<br>
+<br>
+=C2=A0 for (p =3D spec; p-&gt;fs_name; p++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (strcmp (grub_fs-&gt;name, p-&gt;fs_name) =3D=3D 0=
 &amp;&amp; !have_abstraction)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (p-&gt;offset % GRUB_DISK_SECTOR_SIZE=
 =3D=3D 0 &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0p-&gt;size % GRUB_DISK_SEC=
TOR_SIZE =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fs_envblk =3D xmalloc (siz=
eof (fs_envblk_t));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fs_envblk-&gt;spec =3D p;<=
br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0fs_envblk-&gt;dev =3D strd=
up(fs_envblk_device);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return fs_envblk;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 return NULL;<br>
+}<br>
+<br>
+<br>
=C2=A0int<br>
=C2=A0main (int argc, char *argv[])<br>
=C2=A0{<br>
@@ -284,6 +612,9 @@ main (int argc, char *argv[])<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0command=C2=A0 =3D argv[curindex++];<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+=C2=A0 if (strcmp (filename, DEFAULT_ENVBLK_PATH) =3D=3D 0)<br>
+=C2=A0 =C2=A0 fs_envblk =3D probe_fs_envblk (fs_envblk_spec);<br>
+<br>
=C2=A0 =C2=A0if (strcmp (command, &quot;create&quot;) =3D=3D 0)<br>
=C2=A0 =C2=A0 =C2=A0grub_util_create_envblk_file (filename);<br>
=C2=A0 =C2=A0else if (strcmp (command, &quot;list&quot;) =3D=3D 0)<br>
diff --git a/util/grub.d/<a href=3D"http://00_header.in" rel=3D"noreferrer"=
 target=3D"_blank">00_header.in</a> b/util/grub.d/<a href=3D"http://00_head=
er.in" rel=3D"noreferrer" target=3D"_blank">00_header.in</a><br>
index f86b69bad..0d3928df6 100644<br>
--- a/util/grub.d/<a href=3D"http://00_header.in" rel=3D"noreferrer" target=
=3D"_blank">00_header.in</a><br>
+++ b/util/grub.d/<a href=3D"http://00_header.in" rel=3D"noreferrer" target=
=3D"_blank">00_header.in</a><br>
@@ -46,6 +46,13 @@ cat &lt;&lt; EOF<br>
=C2=A0if [ -s \$prefix/grubenv ]; then<br>
=C2=A0 =C2=A0load_env<br>
=C2=A0fi<br>
+<br>
+if [ &quot;\${env_block}&quot; ] ; then<br>
+=C2=A0 set env_block=3D&quot;(\${root})\${env_block}&quot;<br>
+=C2=A0 export env_block<br>
+=C2=A0 load_env -f &quot;\${env_block}&quot;<br>
+fi<br>
+<br>
=C2=A0EOF<br>
=C2=A0if [ &quot;x$GRUB_BUTTON_CMOS_ADDRESS&quot; !=3D &quot;x&quot; ]; the=
n<br>
=C2=A0 =C2=A0 =C2=A0cat &lt;&lt;EOF<br>
@@ -55,6 +62,9 @@ elif [ &quot;\${next_entry}&quot; ] ; then<br>
=C2=A0 =C2=A0 set default=3D&quot;\${next_entry}&quot;<br>
=C2=A0 =C2=A0 set next_entry=3D<br>
=C2=A0 =C2=A0 save_env next_entry<br>
+=C2=A0 =C2=A0if [ &quot;\${env_block}&quot; ] ; then<br>
+=C2=A0 =C2=A0 =C2=A0save_env -f &quot;\${env_block}&quot; next_entry<br>
+=C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0 set boot_once=3Dtrue<br>
=C2=A0else<br>
=C2=A0 =C2=A0 set default=3D&quot;${GRUB_DEFAULT}&quot;<br>
@@ -66,6 +76,9 @@ if [ &quot;\${next_entry}&quot; ] ; then<br>
=C2=A0 =C2=A0 set default=3D&quot;\${next_entry}&quot;<br>
=C2=A0 =C2=A0 set next_entry=3D<br>
=C2=A0 =C2=A0 save_env next_entry<br>
+=C2=A0 =C2=A0if [ &quot;\${env_block}&quot; ] ; then<br>
+=C2=A0 =C2=A0 =C2=A0save_env -f &quot;\${env_block}&quot; next_entry<br>
+=C2=A0 =C2=A0fi<br>
=C2=A0 =C2=A0 set boot_once=3Dtrue<br>
=C2=A0else<br>
=C2=A0 =C2=A0 set default=3D&quot;${GRUB_DEFAULT}&quot;<br>
@@ -93,7 +106,12 @@ fi<br>
=C2=A0function savedefault {<br>
=C2=A0 =C2=A0if [ -z &quot;\${boot_once}&quot; ]; then<br>
=C2=A0 =C2=A0 =C2=A0saved_entry=3D&quot;\${chosen}&quot;<br>
-=C2=A0 =C2=A0 save_env saved_entry<br>
+=C2=A0 =C2=A0 if [ &quot;\${env_block}&quot; ] ; then<br>
+=C2=A0 =C2=A0 =C2=A0 save_env -f &quot;\${env_block}&quot; saved_entry<br>
+=C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 save_env saved_entry<br>
+=C2=A0 =C2=A0 fi<br>
+<br>
=C2=A0 =C2=A0fi<br>
=C2=A0}<br>
<br>
-- <br>
2.50.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--00000000000065abab063a6c4232--



--===============2743434485927323943==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2743434485927323943==--


