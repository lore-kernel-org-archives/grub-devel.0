Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 312E7C021AA
	for <grub-devel@archiver.kernel.org>; Wed, 19 Feb 2025 15:44:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkmFH-00044n-Ml; Wed, 19 Feb 2025 10:44:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tkmFF-00044G-UC
 for grub-devel@gnu.org; Wed, 19 Feb 2025 10:44:17 -0500
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tkmFC-0004B2-QJ
 for grub-devel@gnu.org; Wed, 19 Feb 2025 10:44:17 -0500
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-aaf900cc7fbso1037338666b.3
 for <grub-devel@gnu.org>; Wed, 19 Feb 2025 07:44:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1739979852; x=1740584652; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=BKVDIvb/IR1gZTXFa+ufW1J5OY8JdstbEt8ZQnwIU74=;
 b=DfcHNrHyYt3f29WfAQ49WF6B7YVl2ot+1SXdSj+F754vGfn5mrC6A/mGLc4IK577Wo
 SgKrIDaU1qpo7S1oArNahFz+olyYGJG7sldDfIIDGu7nD1q0w2MfZYgTDcE6xXC0xUDo
 T7fBnNnoPCO99PgimmmpdRdWHsxTAVbHBUNjYTkveEpyGnQpBS6DR5C/aBS2ZPM5Z98Q
 UaZN9R/gP7k1cvQ0RHlL3RODresGIoUULwMR59ZGunAu5yGZu63xAFNkBHoLpOqSBHbC
 Rg4D1JhP//qSf59rnAUUdhke66DB5xwWonC69xRH+8CFKyEWB4FqIQbwHFtHEl36t5IF
 yRfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1739979852; x=1740584652;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=BKVDIvb/IR1gZTXFa+ufW1J5OY8JdstbEt8ZQnwIU74=;
 b=N8mNHKQOysr+NL/1EiHWRFsEO8Rxjn3+II95fMFCTnUHtdMBDHqcb5UpWGg6czDFch
 hUb26n6iaisp4zz13sDD4PyB9XC3IRw5YDDxa6zBrCIKrS7kNY7X+GVFd7PNJjzJ9ZeN
 qEM7DaHgcX/nlq9JeoI/Kz+vx82tWvbBAJ6CXqHdTrJtTRPySXm5u4+UHTQDHJhDB9zy
 265OSyTx1AHU5m9p8C3svFK97PU0kSac4TEpMYICI4mCKJEkHa5A5wbyEgHpzKHk1ycE
 i+xbIC50gVBDv4D0lL4OG/i4iXGyJTYRYhmxmXYiojhE+dwZKROwxAxIJqUamzvMOS90
 xmuA==
X-Gm-Message-State: AOJu0YzG/ERiao/LZdp1x0rRsDHBBJ84aRwEtaP7R3pk46FSHbiFPT4U
 Nm9NCq84o0mDJqPIapveVf50Q0tZa29vMLLUWaulfKtWZxhnGpN9mhqWVbK/5O7h8Y77iXbZIFj
 oRMlCYRKqO2m+LpZbnewFFzK8CoCHsg==
X-Gm-Gg: ASbGnctVYwH++HkvCuMCAqbCVHXD+J/ssmKOzY62/5qNiqZvTJv1lxFVBllmueM0ZPA
 OZ4HHorIUWIWtUExfD0GhoCX8PoyE0JIg0uHUCEv6EuZuYL7bnyi/kHFMRSVp76w/sL36+dhByh
 JH1cLTWEtEm9g/8cJHAKo7Vh0BdI5GajY=
X-Google-Smtp-Source: AGHT+IHpRNfe8P8psuR6EPrkQRhvrJu7baPHygPiCAJsRLP5G2Qn/ugwrpU5iwxNt4jlawo2lO/iX8tAzFsDrU4zZZg=
X-Received: by 2002:a17:906:6a03:b0:ab7:b043:bebd with SMTP id
 a640c23a62f3a-abb7091f620mr2054301766b.5.1739979851440; Wed, 19 Feb 2025
 07:44:11 -0800 (PST)
MIME-Version: 1.0
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250218180119.16617-49-daniel.kiper@oracle.com>
In-Reply-To: <20250218180119.16617-49-daniel.kiper@oracle.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Wed, 19 Feb 2025 09:43:59 -0600
X-Gm-Features: AWEUYZl3kQPllfw-vC7BZprrD0FktuCr59okY663Js6PU_Z7LbT06RL0FoSZ6Z8
Message-ID: <CA+04=DbijJDef=zo7eo+90b4T2dtQEP3-Hu233OXA-QHA1xiQA@mail.gmail.com>
Subject: Re: [SECURITY PATCH 49/73] fs: Disable many filesystems under lockdown
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62a.google.com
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
Content-Type: multipart/mixed; boundary="===============1837263441627713689=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1837263441627713689==
Content-Type: multipart/alternative; boundary="000000000000f62b0f062e80a0d5"

--000000000000f62b0f062e80a0d5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

It seems this may impact some users attempting to use secure boot, I think
I understand the reasoning behind this but maybe we should have something
on the roadmap or issue tracker for what it would take to get these file
systems more robust (fuzzing and/or test coverage)?

Also should we update grub.texi to note which file systems are not allowed
in lockdown and which new commands are restricted in lockdown?

Otherwise great work on finding and fixing all these things!

Thanks,
Andrew

On Tue, Feb 18, 2025 at 12:05=E2=80=AFPM Daniel Kiper via Grub-devel <
grub-devel@gnu.org> wrote:

> From: Daniel Axtens <dja@axtens.net>
>
> The idea is to permit the following: btrfs, cpio, exfat, ext, f2fs, fat,
> hfsplus, iso9660, squash4, tar, xfs and zfs.
>
> The JFS, ReiserFS, romfs, UDF and UFS security vulnerabilities were
> reported by Jonathan Bar Or <jonathanbaror@gmail.com>.
>
> Fixes: CVE-2025-0677
> Fixes: CVE-2025-0684
> Fixes: CVE-2025-0685
> Fixes: CVE-2025-0686
> Fixes: CVE-2025-0689
>
> Suggested-by: Daniel Axtens <dja@axtens.net>
> Signed-off-by: Daniel Axtens <dja@axtens.net>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  grub-core/fs/affs.c     | 11 ++++++++---
>  grub-core/fs/cbfs.c     | 11 ++++++++---
>  grub-core/fs/jfs.c      | 11 ++++++++---
>  grub-core/fs/minix.c    | 11 ++++++++---
>  grub-core/fs/nilfs2.c   | 11 ++++++++---
>  grub-core/fs/ntfs.c     | 11 ++++++++---
>  grub-core/fs/reiserfs.c | 11 ++++++++---
>  grub-core/fs/romfs.c    | 11 ++++++++---
>  grub-core/fs/sfs.c      | 11 ++++++++---
>  grub-core/fs/udf.c      | 11 ++++++++---
>  grub-core/fs/ufs.c      | 11 ++++++++---
>  11 files changed, 88 insertions(+), 33 deletions(-)
>
> diff --git a/grub-core/fs/affs.c b/grub-core/fs/affs.c
> index 9b0afb954..520a001c7 100644
> --- a/grub-core/fs/affs.c
> +++ b/grub-core/fs/affs.c
> @@ -26,6 +26,7 @@
>  #include <grub/types.h>
>  #include <grub/fshelp.h>
>  #include <grub/charset.h>
> +#include <grub/lockdown.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -703,12 +704,16 @@ static struct grub_fs grub_affs_fs =3D
>
>  GRUB_MOD_INIT(affs)
>  {
> -  grub_affs_fs.mod =3D mod;
> -  grub_fs_register (&grub_affs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_affs_fs.mod =3D mod;
> +      grub_fs_register (&grub_affs_fs);
> +    }
>    my_mod =3D mod;
>  }
>
>  GRUB_MOD_FINI(affs)
>  {
> -  grub_fs_unregister (&grub_affs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_affs_fs);
>  }
> diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c
> index 2332745fe..b62c8777c 100644
> --- a/grub-core/fs/cbfs.c
> +++ b/grub-core/fs/cbfs.c
> @@ -26,6 +26,7 @@
>  #include <grub/dl.h>
>  #include <grub/i18n.h>
>  #include <grub/cbfs_core.h>
> +#include <grub/lockdown.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -390,13 +391,17 @@ GRUB_MOD_INIT (cbfs)
>  #if (defined (__i386__) || defined (__x86_64__)) && !defined (GRUB_UTIL)
> && !defined (GRUB_MACHINE_EMU) && !defined (GRUB_MACHINE_XEN)
>    init_cbfsdisk ();
>  #endif
> -  grub_cbfs_fs.mod =3D mod;
> -  grub_fs_register (&grub_cbfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_cbfs_fs.mod =3D mod;
> +      grub_fs_register (&grub_cbfs_fs);
> +    }
>  }
>
>  GRUB_MOD_FINI (cbfs)
>  {
> -  grub_fs_unregister (&grub_cbfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_cbfs_fs);
>  #if (defined (__i386__) || defined (__x86_64__)) && !defined (GRUB_UTIL)
> && !defined (GRUB_MACHINE_EMU) && !defined (GRUB_MACHINE_XEN)
>    fini_cbfsdisk ();
>  #endif
> diff --git a/grub-core/fs/jfs.c b/grub-core/fs/jfs.c
> index a82800ac3..03be9ef4c 100644
> --- a/grub-core/fs/jfs.c
> +++ b/grub-core/fs/jfs.c
> @@ -26,6 +26,7 @@
>  #include <grub/types.h>
>  #include <grub/charset.h>
>  #include <grub/i18n.h>
> +#include <grub/lockdown.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -1004,12 +1005,16 @@ static struct grub_fs grub_jfs_fs =3D
>
>  GRUB_MOD_INIT(jfs)
>  {
> -  grub_jfs_fs.mod =3D mod;
> -  grub_fs_register (&grub_jfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_jfs_fs.mod =3D mod;
> +      grub_fs_register (&grub_jfs_fs);
> +    }
>    my_mod =3D mod;
>  }
>
>  GRUB_MOD_FINI(jfs)
>  {
> -  grub_fs_unregister (&grub_jfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_jfs_fs);
>  }
> diff --git a/grub-core/fs/minix.c b/grub-core/fs/minix.c
> index b7679c3e2..4440fcca8 100644
> --- a/grub-core/fs/minix.c
> +++ b/grub-core/fs/minix.c
> @@ -25,6 +25,7 @@
>  #include <grub/dl.h>
>  #include <grub/types.h>
>  #include <grub/i18n.h>
> +#include <grub/lockdown.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -734,8 +735,11 @@ GRUB_MOD_INIT(minix)
>  #endif
>  #endif
>  {
> -  grub_minix_fs.mod =3D mod;
> -  grub_fs_register (&grub_minix_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_minix_fs.mod =3D mod;
> +      grub_fs_register (&grub_minix_fs);
> +    }
>    my_mod =3D mod;
>  }
>
> @@ -757,5 +761,6 @@ GRUB_MOD_FINI(minix)
>  #endif
>  #endif
>  {
> -  grub_fs_unregister (&grub_minix_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_minix_fs);
>  }
> diff --git a/grub-core/fs/nilfs2.c b/grub-core/fs/nilfs2.c
> index 4e1e71738..26e6077ff 100644
> --- a/grub-core/fs/nilfs2.c
> +++ b/grub-core/fs/nilfs2.c
> @@ -34,6 +34,7 @@
>  #include <grub/dl.h>
>  #include <grub/types.h>
>  #include <grub/fshelp.h>
> +#include <grub/lockdown.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -1231,12 +1232,16 @@ GRUB_MOD_INIT (nilfs2)
>                                   grub_nilfs2_dat_entry));
>    COMPILE_TIME_ASSERT (1 << LOG_INODE_SIZE
>                        =3D=3D sizeof (struct grub_nilfs2_inode));
> -  grub_nilfs2_fs.mod =3D mod;
> -  grub_fs_register (&grub_nilfs2_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_nilfs2_fs.mod =3D mod;
> +      grub_fs_register (&grub_nilfs2_fs);
> +    }
>    my_mod =3D mod;
>  }
>
>  GRUB_MOD_FINI (nilfs2)
>  {
> -  grub_fs_unregister (&grub_nilfs2_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_nilfs2_fs);
>  }
> diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> index 4e144cc3c..e00349b1d 100644
> --- a/grub-core/fs/ntfs.c
> +++ b/grub-core/fs/ntfs.c
> @@ -27,6 +27,7 @@
>  #include <grub/fshelp.h>
>  #include <grub/ntfs.h>
>  #include <grub/charset.h>
> +#include <grub/lockdown.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -1541,12 +1542,16 @@ static struct grub_fs grub_ntfs_fs =3D
>
>  GRUB_MOD_INIT (ntfs)
>  {
> -  grub_ntfs_fs.mod =3D mod;
> -  grub_fs_register (&grub_ntfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_ntfs_fs.mod =3D mod;
> +      grub_fs_register (&grub_ntfs_fs);
> +    }
>    my_mod =3D mod;
>  }
>
>  GRUB_MOD_FINI (ntfs)
>  {
> -  grub_fs_unregister (&grub_ntfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_ntfs_fs);
>  }
> diff --git a/grub-core/fs/reiserfs.c b/grub-core/fs/reiserfs.c
> index c3850e013..5d3c85950 100644
> --- a/grub-core/fs/reiserfs.c
> +++ b/grub-core/fs/reiserfs.c
> @@ -39,6 +39,7 @@
>  #include <grub/types.h>
>  #include <grub/fshelp.h>
>  #include <grub/i18n.h>
> +#include <grub/lockdown.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -1417,12 +1418,16 @@ static struct grub_fs grub_reiserfs_fs =3D
>
>  GRUB_MOD_INIT(reiserfs)
>  {
> -  grub_reiserfs_fs.mod =3D mod;
> -  grub_fs_register (&grub_reiserfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_reiserfs_fs.mod =3D mod;
> +      grub_fs_register (&grub_reiserfs_fs);
> +    }
>    my_mod =3D mod;
>  }
>
>  GRUB_MOD_FINI(reiserfs)
>  {
> -  grub_fs_unregister (&grub_reiserfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_reiserfs_fs);
>  }
> diff --git a/grub-core/fs/romfs.c b/grub-core/fs/romfs.c
> index 56b0b2b2f..eafab03b2 100644
> --- a/grub-core/fs/romfs.c
> +++ b/grub-core/fs/romfs.c
> @@ -23,6 +23,7 @@
>  #include <grub/disk.h>
>  #include <grub/fs.h>
>  #include <grub/fshelp.h>
> +#include <grub/lockdown.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -475,11 +476,15 @@ static struct grub_fs grub_romfs_fs =3D
>
>  GRUB_MOD_INIT(romfs)
>  {
> -  grub_romfs_fs.mod =3D mod;
> -  grub_fs_register (&grub_romfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_romfs_fs.mod =3D mod;
> +      grub_fs_register (&grub_romfs_fs);
> +    }
>  }
>
>  GRUB_MOD_FINI(romfs)
>  {
> -  grub_fs_unregister (&grub_romfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_romfs_fs);
>  }
> diff --git a/grub-core/fs/sfs.c b/grub-core/fs/sfs.c
> index f0d7cac43..88705b3a2 100644
> --- a/grub-core/fs/sfs.c
> +++ b/grub-core/fs/sfs.c
> @@ -26,6 +26,7 @@
>  #include <grub/types.h>
>  #include <grub/fshelp.h>
>  #include <grub/charset.h>
> +#include <grub/lockdown.h>
>  #include <grub/safemath.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
> @@ -779,12 +780,16 @@ static struct grub_fs grub_sfs_fs =3D
>
>  GRUB_MOD_INIT(sfs)
>  {
> -  grub_sfs_fs.mod =3D mod;
> -  grub_fs_register (&grub_sfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_sfs_fs.mod =3D mod;
> +      grub_fs_register (&grub_sfs_fs);
> +    }
>    my_mod =3D mod;
>  }
>
>  GRUB_MOD_FINI(sfs)
>  {
> -  grub_fs_unregister (&grub_sfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_sfs_fs);
>  }
> diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c
> index 8765c633c..3d5ee5af5 100644
> --- a/grub-core/fs/udf.c
> +++ b/grub-core/fs/udf.c
> @@ -27,6 +27,7 @@
>  #include <grub/fshelp.h>
>  #include <grub/charset.h>
>  #include <grub/datetime.h>
> +#include <grub/lockdown.h>
>  #include <grub/udf.h>
>  #include <grub/safemath.h>
>
> @@ -1455,12 +1456,16 @@ static struct grub_fs grub_udf_fs =3D {
>
>  GRUB_MOD_INIT (udf)
>  {
> -  grub_udf_fs.mod =3D mod;
> -  grub_fs_register (&grub_udf_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_udf_fs.mod =3D mod;
> +      grub_fs_register (&grub_udf_fs);
> +    }
>    my_mod =3D mod;
>  }
>
>  GRUB_MOD_FINI (udf)
>  {
> -  grub_fs_unregister (&grub_udf_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_udf_fs);
>  }
> diff --git a/grub-core/fs/ufs.c b/grub-core/fs/ufs.c
> index e82d9356d..8b5adbd48 100644
> --- a/grub-core/fs/ufs.c
> +++ b/grub-core/fs/ufs.c
> @@ -25,6 +25,7 @@
>  #include <grub/dl.h>
>  #include <grub/types.h>
>  #include <grub/i18n.h>
> +#include <grub/lockdown.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -899,8 +900,11 @@ GRUB_MOD_INIT(ufs1)
>  #endif
>  #endif
>  {
> -  grub_ufs_fs.mod =3D mod;
> -  grub_fs_register (&grub_ufs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_ufs_fs.mod =3D mod;
> +      grub_fs_register (&grub_ufs_fs);
> +    }
>    my_mod =3D mod;
>  }
>
> @@ -914,6 +918,7 @@ GRUB_MOD_FINI(ufs1)
>  #endif
>  #endif
>  {
> -  grub_fs_unregister (&grub_ufs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_ufs_fs);
>  }
>
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000f62b0f062e80a0d5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">It seems this may impact some users attempting to use sec=
ure boot, I think I understand the reasoning behind this but maybe we shoul=
d have something on the roadmap or issue tracker for what it would take to =
get these file systems more robust (fuzzing and/or test coverage)?</div><di=
v dir=3D"auto"><br></div><div dir=3D"auto">Also should we update grub.texi =
to note which file systems are not allowed in lockdown and which new comman=
ds are restricted in lockdown?</div><div dir=3D"auto"><br></div><div dir=3D=
"auto">Otherwise great work on finding and fixing all these things!</div><d=
iv dir=3D"auto"><br></div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">=
Andrew</div><div dir=3D"auto"><br><div class=3D"gmail_quote gmail_quote_con=
tainer" dir=3D"auto"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Feb 18, =
2025 at 12:05=E2=80=AFPM Daniel Kiper via Grub-devel &lt;<a href=3D"mailto:=
grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; wrote:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">From: Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net=
" target=3D"_blank">dja@axtens.net</a>&gt;<br>
<br>
The idea is to permit the following: btrfs, cpio, exfat, ext, f2fs, fat,<br=
>
hfsplus, iso9660, squash4, tar, xfs and zfs.<br>
<br>
The JFS, ReiserFS, romfs, UDF and UFS security vulnerabilities were<br>
reported by Jonathan Bar Or &lt;<a href=3D"mailto:jonathanbaror@gmail.com" =
target=3D"_blank">jonathanbaror@gmail.com</a>&gt;.<br>
<br>
Fixes: CVE-2025-0677<br>
Fixes: CVE-2025-0684<br>
Fixes: CVE-2025-0685<br>
Fixes: CVE-2025-0686<br>
Fixes: CVE-2025-0689<br>
<br>
Suggested-by: Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net" target=3D=
"_blank">dja@axtens.net</a>&gt;<br>
Signed-off-by: Daniel Axtens &lt;<a href=3D"mailto:dja@axtens.net" target=
=3D"_blank">dja@axtens.net</a>&gt;<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/affs.c=C2=A0 =C2=A0 =C2=A0| 11 ++++++++---<br>
=C2=A0grub-core/fs/cbfs.c=C2=A0 =C2=A0 =C2=A0| 11 ++++++++---<br>
=C2=A0grub-core/fs/jfs.c=C2=A0 =C2=A0 =C2=A0 | 11 ++++++++---<br>
=C2=A0grub-core/fs/minix.c=C2=A0 =C2=A0 | 11 ++++++++---<br>
=C2=A0grub-core/fs/nilfs2.c=C2=A0 =C2=A0| 11 ++++++++---<br>
=C2=A0grub-core/fs/ntfs.c=C2=A0 =C2=A0 =C2=A0| 11 ++++++++---<br>
=C2=A0grub-core/fs/reiserfs.c | 11 ++++++++---<br>
=C2=A0grub-core/fs/romfs.c=C2=A0 =C2=A0 | 11 ++++++++---<br>
=C2=A0grub-core/fs/sfs.c=C2=A0 =C2=A0 =C2=A0 | 11 ++++++++---<br>
=C2=A0grub-core/fs/udf.c=C2=A0 =C2=A0 =C2=A0 | 11 ++++++++---<br>
=C2=A0grub-core/fs/ufs.c=C2=A0 =C2=A0 =C2=A0 | 11 ++++++++---<br>
=C2=A011 files changed, 88 insertions(+), 33 deletions(-)<br>
<br>
diff --git a/grub-core/fs/affs.c b/grub-core/fs/affs.c<br>
index 9b0afb954..520a001c7 100644<br>
--- a/grub-core/fs/affs.c<br>
+++ b/grub-core/fs/affs.c<br>
@@ -26,6 +26,7 @@<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
=C2=A0#include &lt;grub/fshelp.h&gt;<br>
=C2=A0#include &lt;grub/charset.h&gt;<br>
+#include &lt;grub/lockdown.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -703,12 +704,16 @@ static struct grub_fs grub_affs_fs =3D<br>
<br>
=C2=A0GRUB_MOD_INIT(affs)<br>
=C2=A0{<br>
-=C2=A0 grub_affs_fs.mod =3D mod;<br>
-=C2=A0 grub_fs_register (&amp;grub_affs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_affs_fs.mod =3D mod;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fs_register (&amp;grub_affs_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0my_mod =3D mod;<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI(affs)<br>
=C2=A0{<br>
-=C2=A0 grub_fs_unregister (&amp;grub_affs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_affs_fs);<br>
=C2=A0}<br>
diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c<br>
index 2332745fe..b62c8777c 100644<br>
--- a/grub-core/fs/cbfs.c<br>
+++ b/grub-core/fs/cbfs.c<br>
@@ -26,6 +26,7 @@<br>
=C2=A0#include &lt;grub/dl.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
=C2=A0#include &lt;grub/cbfs_core.h&gt;<br>
+#include &lt;grub/lockdown.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -390,13 +391,17 @@ GRUB_MOD_INIT (cbfs)<br>
=C2=A0#if (defined (__i386__) || defined (__x86_64__)) &amp;&amp; !defined =
(GRUB_UTIL) &amp;&amp; !defined (GRUB_MACHINE_EMU) &amp;&amp; !defined (GRU=
B_MACHINE_XEN)<br>
=C2=A0 =C2=A0init_cbfsdisk ();<br>
=C2=A0#endif<br>
-=C2=A0 grub_cbfs_fs.mod =3D mod;<br>
-=C2=A0 grub_fs_register (&amp;grub_cbfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_cbfs_fs.mod =3D mod;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fs_register (&amp;grub_cbfs_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI (cbfs)<br>
=C2=A0{<br>
-=C2=A0 grub_fs_unregister (&amp;grub_cbfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_cbfs_fs);<br>
=C2=A0#if (defined (__i386__) || defined (__x86_64__)) &amp;&amp; !defined =
(GRUB_UTIL) &amp;&amp; !defined (GRUB_MACHINE_EMU) &amp;&amp; !defined (GRU=
B_MACHINE_XEN)<br>
=C2=A0 =C2=A0fini_cbfsdisk ();<br>
=C2=A0#endif<br>
diff --git a/grub-core/fs/jfs.c b/grub-core/fs/jfs.c<br>
index a82800ac3..03be9ef4c 100644<br>
--- a/grub-core/fs/jfs.c<br>
+++ b/grub-core/fs/jfs.c<br>
@@ -26,6 +26,7 @@<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
=C2=A0#include &lt;grub/charset.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/lockdown.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -1004,12 +1005,16 @@ static struct grub_fs grub_jfs_fs =3D<br>
<br>
=C2=A0GRUB_MOD_INIT(jfs)<br>
=C2=A0{<br>
-=C2=A0 grub_jfs_fs.mod =3D mod;<br>
-=C2=A0 grub_fs_register (&amp;grub_jfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_jfs_fs.mod =3D mod;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fs_register (&amp;grub_jfs_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0my_mod =3D mod;<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI(jfs)<br>
=C2=A0{<br>
-=C2=A0 grub_fs_unregister (&amp;grub_jfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_jfs_fs);<br>
=C2=A0}<br>
diff --git a/grub-core/fs/minix.c b/grub-core/fs/minix.c<br>
index b7679c3e2..4440fcca8 100644<br>
--- a/grub-core/fs/minix.c<br>
+++ b/grub-core/fs/minix.c<br>
@@ -25,6 +25,7 @@<br>
=C2=A0#include &lt;grub/dl.h&gt;<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/lockdown.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -734,8 +735,11 @@ GRUB_MOD_INIT(minix)<br>
=C2=A0#endif<br>
=C2=A0#endif<br>
=C2=A0{<br>
-=C2=A0 grub_minix_fs.mod =3D mod;<br>
-=C2=A0 grub_fs_register (&amp;grub_minix_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_minix_fs.mod =3D mod;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fs_register (&amp;grub_minix_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0my_mod =3D mod;<br>
=C2=A0}<br>
<br>
@@ -757,5 +761,6 @@ GRUB_MOD_FINI(minix)<br>
=C2=A0#endif<br>
=C2=A0#endif<br>
=C2=A0{<br>
-=C2=A0 grub_fs_unregister (&amp;grub_minix_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_minix_fs);<br>
=C2=A0}<br>
diff --git a/grub-core/fs/nilfs2.c b/grub-core/fs/nilfs2.c<br>
index 4e1e71738..26e6077ff 100644<br>
--- a/grub-core/fs/nilfs2.c<br>
+++ b/grub-core/fs/nilfs2.c<br>
@@ -34,6 +34,7 @@<br>
=C2=A0#include &lt;grub/dl.h&gt;<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
=C2=A0#include &lt;grub/fshelp.h&gt;<br>
+#include &lt;grub/lockdown.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -1231,12 +1232,16 @@ GRUB_MOD_INIT (nilfs2)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_nilfs2_dat_entry));<br>
=C2=A0 =C2=A0COMPILE_TIME_ASSERT (1 &lt;&lt; LOG_INODE_SIZE<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0=3D=3D sizeof (struct grub_nilfs2_inode));<br>
-=C2=A0 grub_nilfs2_fs.mod =3D mod;<br>
-=C2=A0 grub_fs_register (&amp;grub_nilfs2_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_nilfs2_fs.mod =3D mod;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fs_register (&amp;grub_nilfs2_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0my_mod =3D mod;<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI (nilfs2)<br>
=C2=A0{<br>
-=C2=A0 grub_fs_unregister (&amp;grub_nilfs2_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_nilfs2_fs);<br>
=C2=A0}<br>
diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
index 4e144cc3c..e00349b1d 100644<br>
--- a/grub-core/fs/ntfs.c<br>
+++ b/grub-core/fs/ntfs.c<br>
@@ -27,6 +27,7 @@<br>
=C2=A0#include &lt;grub/fshelp.h&gt;<br>
=C2=A0#include &lt;grub/ntfs.h&gt;<br>
=C2=A0#include &lt;grub/charset.h&gt;<br>
+#include &lt;grub/lockdown.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -1541,12 +1542,16 @@ static struct grub_fs grub_ntfs_fs =3D<br>
<br>
=C2=A0GRUB_MOD_INIT (ntfs)<br>
=C2=A0{<br>
-=C2=A0 grub_ntfs_fs.mod =3D mod;<br>
-=C2=A0 grub_fs_register (&amp;grub_ntfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ntfs_fs.mod =3D mod;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fs_register (&amp;grub_ntfs_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0my_mod =3D mod;<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI (ntfs)<br>
=C2=A0{<br>
-=C2=A0 grub_fs_unregister (&amp;grub_ntfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_ntfs_fs);<br>
=C2=A0}<br>
diff --git a/grub-core/fs/reiserfs.c b/grub-core/fs/reiserfs.c<br>
index c3850e013..5d3c85950 100644<br>
--- a/grub-core/fs/reiserfs.c<br>
+++ b/grub-core/fs/reiserfs.c<br>
@@ -39,6 +39,7 @@<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
=C2=A0#include &lt;grub/fshelp.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/lockdown.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -1417,12 +1418,16 @@ static struct grub_fs grub_reiserfs_fs =3D<br>
<br>
=C2=A0GRUB_MOD_INIT(reiserfs)<br>
=C2=A0{<br>
-=C2=A0 grub_reiserfs_fs.mod =3D mod;<br>
-=C2=A0 grub_fs_register (&amp;grub_reiserfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_reiserfs_fs.mod =3D mod;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fs_register (&amp;grub_reiserfs_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0my_mod =3D mod;<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI(reiserfs)<br>
=C2=A0{<br>
-=C2=A0 grub_fs_unregister (&amp;grub_reiserfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_reiserfs_fs);<br>
=C2=A0}<br>
diff --git a/grub-core/fs/romfs.c b/grub-core/fs/romfs.c<br>
index 56b0b2b2f..eafab03b2 100644<br>
--- a/grub-core/fs/romfs.c<br>
+++ b/grub-core/fs/romfs.c<br>
@@ -23,6 +23,7 @@<br>
=C2=A0#include &lt;grub/disk.h&gt;<br>
=C2=A0#include &lt;grub/fs.h&gt;<br>
=C2=A0#include &lt;grub/fshelp.h&gt;<br>
+#include &lt;grub/lockdown.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -475,11 +476,15 @@ static struct grub_fs grub_romfs_fs =3D<br>
<br>
=C2=A0GRUB_MOD_INIT(romfs)<br>
=C2=A0{<br>
-=C2=A0 grub_romfs_fs.mod =3D mod;<br>
-=C2=A0 grub_fs_register (&amp;grub_romfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_romfs_fs.mod =3D mod;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fs_register (&amp;grub_romfs_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI(romfs)<br>
=C2=A0{<br>
-=C2=A0 grub_fs_unregister (&amp;grub_romfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_romfs_fs);<br>
=C2=A0}<br>
diff --git a/grub-core/fs/sfs.c b/grub-core/fs/sfs.c<br>
index f0d7cac43..88705b3a2 100644<br>
--- a/grub-core/fs/sfs.c<br>
+++ b/grub-core/fs/sfs.c<br>
@@ -26,6 +26,7 @@<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
=C2=A0#include &lt;grub/fshelp.h&gt;<br>
=C2=A0#include &lt;grub/charset.h&gt;<br>
+#include &lt;grub/lockdown.h&gt;<br>
=C2=A0#include &lt;grub/safemath.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
@@ -779,12 +780,16 @@ static struct grub_fs grub_sfs_fs =3D<br>
<br>
=C2=A0GRUB_MOD_INIT(sfs)<br>
=C2=A0{<br>
-=C2=A0 grub_sfs_fs.mod =3D mod;<br>
-=C2=A0 grub_fs_register (&amp;grub_sfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_sfs_fs.mod =3D mod;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fs_register (&amp;grub_sfs_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0my_mod =3D mod;<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI(sfs)<br>
=C2=A0{<br>
-=C2=A0 grub_fs_unregister (&amp;grub_sfs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_sfs_fs);<br>
=C2=A0}<br>
diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c<br>
index 8765c633c..3d5ee5af5 100644<br>
--- a/grub-core/fs/udf.c<br>
+++ b/grub-core/fs/udf.c<br>
@@ -27,6 +27,7 @@<br>
=C2=A0#include &lt;grub/fshelp.h&gt;<br>
=C2=A0#include &lt;grub/charset.h&gt;<br>
=C2=A0#include &lt;grub/datetime.h&gt;<br>
+#include &lt;grub/lockdown.h&gt;<br>
=C2=A0#include &lt;grub/udf.h&gt;<br>
=C2=A0#include &lt;grub/safemath.h&gt;<br>
<br>
@@ -1455,12 +1456,16 @@ static struct grub_fs grub_udf_fs =3D {<br>
<br>
=C2=A0GRUB_MOD_INIT (udf)<br>
=C2=A0{<br>
-=C2=A0 grub_udf_fs.mod =3D mod;<br>
-=C2=A0 grub_fs_register (&amp;grub_udf_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_udf_fs.mod =3D mod;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fs_register (&amp;grub_udf_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0my_mod =3D mod;<br>
=C2=A0}<br>
<br>
=C2=A0GRUB_MOD_FINI (udf)<br>
=C2=A0{<br>
-=C2=A0 grub_fs_unregister (&amp;grub_udf_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_udf_fs);<br>
=C2=A0}<br>
diff --git a/grub-core/fs/ufs.c b/grub-core/fs/ufs.c<br>
index e82d9356d..8b5adbd48 100644<br>
--- a/grub-core/fs/ufs.c<br>
+++ b/grub-core/fs/ufs.c<br>
@@ -25,6 +25,7 @@<br>
=C2=A0#include &lt;grub/dl.h&gt;<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/lockdown.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -899,8 +900,11 @@ GRUB_MOD_INIT(ufs1)<br>
=C2=A0#endif<br>
=C2=A0#endif<br>
=C2=A0{<br>
-=C2=A0 grub_ufs_fs.mod =3D mod;<br>
-=C2=A0 grub_fs_register (&amp;grub_ufs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ufs_fs.mod =3D mod;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_fs_register (&amp;grub_ufs_fs);<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0my_mod =3D mod;<br>
=C2=A0}<br>
<br>
@@ -914,6 +918,7 @@ GRUB_MOD_FINI(ufs1)<br>
=C2=A0#endif<br>
=C2=A0#endif<br>
=C2=A0{<br>
-=C2=A0 grub_fs_unregister (&amp;grub_ufs_fs);<br>
+=C2=A0 if (!grub_is_lockdown ())<br>
+=C2=A0 =C2=A0 grub_fs_unregister (&amp;grub_ufs_fs);<br>
=C2=A0}<br>
<br>
-- <br>
2.11.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--000000000000f62b0f062e80a0d5--


--===============1837263441627713689==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1837263441627713689==--

