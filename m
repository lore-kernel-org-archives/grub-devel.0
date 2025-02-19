Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0DD77C021AA
	for <grub-devel@archiver.kernel.org>; Wed, 19 Feb 2025 08:16:29 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkfFT-0004EX-N0; Wed, 19 Feb 2025 03:16:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rehak@adaptech.cz>) id 1tkfFR-0004EI-D6
 for grub-devel@gnu.org; Wed, 19 Feb 2025 03:16:01 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <rehak@adaptech.cz>) id 1tkfFM-0003Sx-Vk
 for grub-devel@gnu.org; Wed, 19 Feb 2025 03:16:01 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-438a3216fc2so66127955e9.1
 for <grub-devel@gnu.org>; Wed, 19 Feb 2025 00:15:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=adaptech-cz.20230601.gappssmtp.com; s=20230601; t=1739952953; x=1740557753;
 darn=gnu.org; 
 h=in-reply-to:organization:from:content-language:references:to
 :subject:user-agent:mime-version:date:message-id:from:to:cc:subject
 :date:message-id:reply-to;
 bh=uLTDH77EFMYsJk5ta1nLxgl2bKcvymvr8Gl1CqIJB9E=;
 b=bBZ3J77L0pex5tFxaNOefvZERDj/oGOLcU+Roezv6RE6dqO62h0AZgLDo8aXBai3bO
 N+s8Jk84dt2apGJnlg7dZU2Z4KY+rtTRfdjQCNVyxeR8a/+aF7oRdiFD32WhdzVpE3Yj
 yxTmBUVHXNrOE1RO20utG+9GmLnqSbl8PQsFf6nxZGGYH6JCpMYBfzOo9DyXcQvDR5Fq
 pnNYVw+YGDHXr4V3LYoP+AV1hSRh4WpYziqBbE41rhxo4+lYwg8TgQtdXUGRqjVc+Rqa
 zm7KFrFwWZi4k3Ti+c5Pz5EblQb8wS3W6OJHg+dicih+Z1WitNwAUPzcpjnNBupfvAbY
 +b7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1739952953; x=1740557753;
 h=in-reply-to:organization:from:content-language:references:to
 :subject:user-agent:mime-version:date:message-id:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=uLTDH77EFMYsJk5ta1nLxgl2bKcvymvr8Gl1CqIJB9E=;
 b=DMjKAfFGeeSSB6w5OtV6YYdCb4VH+87UJsXP0JiBLRKHgfysx6Ovxjn+WmiaIaUakV
 PBo6A8machauuU0zrBqiR2WwmgBxN1wNR+jkppFxkpZmJEpwnMPcBtlq15R1TPUVANpa
 H6N7arh+R4CbJUc7tUeES4iPjoDrOpssSI53V4wG/tewhSGLsv3RxSogiTsCpZIRYQnq
 Vqem8KJG2i5pgWiuWtsrKslMQMF6KzZdB3fWNCrxY/JHJwuBn08lm93/2HycJE1jaCEH
 K2xgQMsRkkUhCoFpgWZDJKgYYAnZ/ZIcstrzF1h9eycO/YZm6k/zkAipbWqKYIT7Uo9i
 BeNg==
X-Gm-Message-State: AOJu0Yx8y+8Ab7Hz8jksrYnNmKoYXuoibUoANS+yTOwQHJeMWJmMgGT5
 wvaD0rweYNkXqqNDUCo0ECO1KxrWxyxEG83b81C/8SeLwLMBIkFQDWqtreRZ6+3VsUPd0nXcWuZ
 P
X-Gm-Gg: ASbGnct0kCFRa/aNdlGSSjC2HzS01Yg09ullhP6dR8vL0ZsrDrJBalHDfx97XdQwtN0
 NgWmekAYC7oO+tW77ra3XPZ2lW1xXSWbkQ7Fg+SqFW9NCNFC3CmWRJkRVpiwkA4b4/JYTgOnlBJ
 2+0RU0lC0GYhiQ5A16PtGMCApNjmYC0c4CD8C4gUZ2/Q93p38UUP5JTBUnp/aFGQrqPguOKNu9+
 r5bsGcU1aszqmKAr8pFRYfL4NLLFAe0soiydGS0NWpVnQhHpY4eU938BkzDpomJbKwUbq4XCP9t
 7fmI68X+ELeDwOUoa02PrBjpn9S0TFXLLqOjdnhQ59TXNBjRj/xZKdU3xw==
X-Google-Smtp-Source: AGHT+IGffLQUnUVtSN6v+D3q/ynpgRA54oSv6eDkpm97DWSRK9p/0EitQOHJMHilTHPv5PQCgjfIbg==
X-Received: by 2002:a05:6000:4011:b0:38d:d664:67d8 with SMTP id
 ffacd0b85a97d-38f33f31f9dmr10764008f8f.11.1739952952273; 
 Wed, 19 Feb 2025 00:15:52 -0800 (PST)
Received: from [192.168.0.184] (cst2-114-212.cust.vodafone.cz. [31.30.114.212])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-38f259fe1efsm17258830f8f.97.2025.02.19.00.15.51
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 19 Feb 2025 00:15:51 -0800 (PST)
Message-ID: <893cf5b1-f6fa-441a-938b-7d0a191b2a66@adaptech.cz>
Date: Wed, 19 Feb 2025 09:15:50 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [SECURITY PATCH 49/73] fs: Disable many filesystems under lockdown
To: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
References: <Z7TKvT8eMxwbwXH4@tomti.i.net-space.pl>
 <20250218180119.16617-49-daniel.kiper@oracle.com>
Content-Language: cs
From: =?UTF-8?B?UGV0ciDFmGVow6Fr?= <rehak@adaptech.cz>
Organization: Adaptech s.r.o.
In-Reply-To: <20250218180119.16617-49-daniel.kiper@oracle.com>
Received-SPF: softfail client-ip=2a00:1450:4864:20::32b;
 envelope-from=rehak@adaptech.cz; helo=mail-wm1-x32b.google.com
X-Spam_score_int: -11
X-Spam_score: -1.2
X-Spam_bar: -
X-Spam_report: (-1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_SOFTFAIL=0.665 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============0436318334641314561=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

This is a multi-part message in MIME format.
--===============0436318334641314561==
Content-Type: multipart/alternative;
 boundary="------------JRFirViCXSfkbCSpoQXwqhai"
Content-Language: cs

This is a multi-part message in MIME format.
--------------JRFirViCXSfkbCSpoQXwqhai
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello,


why is there a lockdown for the NTFS file system, please? Is it 
vulnerable as well when no CVE exists for it? We are developers of 
computer-aided assistive technology for blind and visually impaired 
Windows users and this will prevent our GRUB to communicate with 
Windows, supplying necessary information through the Environment Block 
on a NTFS volume which can be read by a Windows application. Thanks for 
any information. Should the lockdown for NTFS remain, is it here to stay 
indefinitely?


Dne 18.02.2025 v 19:00 Daniel Kiper via Grub-devel napsal(a):
> From: Daniel Axtens<dja@axtens.net>
>
> The idea is to permit the following: btrfs, cpio, exfat, ext, f2fs, fat,
> hfsplus, iso9660, squash4, tar, xfs and zfs.
>
> The JFS, ReiserFS, romfs, UDF and UFS security vulnerabilities were
> reported by Jonathan Bar Or<jonathanbaror@gmail.com>.
>
> Fixes: CVE-2025-0677
> Fixes: CVE-2025-0684
> Fixes: CVE-2025-0685
> Fixes: CVE-2025-0686
> Fixes: CVE-2025-0689
>
> Suggested-by: Daniel Axtens<dja@axtens.net>
> Signed-off-by: Daniel Axtens<dja@axtens.net>
> Reviewed-by: Daniel Kiper<daniel.kiper@oracle.com>
> ---
>   grub-core/fs/affs.c     | 11 ++++++++---
>   grub-core/fs/cbfs.c     | 11 ++++++++---
>   grub-core/fs/jfs.c      | 11 ++++++++---
>   grub-core/fs/minix.c    | 11 ++++++++---
>   grub-core/fs/nilfs2.c   | 11 ++++++++---
>   grub-core/fs/ntfs.c     | 11 ++++++++---
>   grub-core/fs/reiserfs.c | 11 ++++++++---
>   grub-core/fs/romfs.c    | 11 ++++++++---
>   grub-core/fs/sfs.c      | 11 ++++++++---
>   grub-core/fs/udf.c      | 11 ++++++++---
>   grub-core/fs/ufs.c      | 11 ++++++++---
>   11 files changed, 88 insertions(+), 33 deletions(-)
>
> diff --git a/grub-core/fs/affs.c b/grub-core/fs/affs.c
> index 9b0afb954..520a001c7 100644
> --- a/grub-core/fs/affs.c
> +++ b/grub-core/fs/affs.c
> @@ -26,6 +26,7 @@
>   #include <grub/types.h>
>   #include <grub/fshelp.h>
>   #include <grub/charset.h>
> +#include <grub/lockdown.h>
>   
>   GRUB_MOD_LICENSE ("GPLv3+");
>   
> @@ -703,12 +704,16 @@ static struct grub_fs grub_affs_fs =
>   
>   GRUB_MOD_INIT(affs)
>   {
> -  grub_affs_fs.mod = mod;
> -  grub_fs_register (&grub_affs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_affs_fs.mod = mod;
> +      grub_fs_register (&grub_affs_fs);
> +    }
>     my_mod = mod;
>   }
>   
>   GRUB_MOD_FINI(affs)
>   {
> -  grub_fs_unregister (&grub_affs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_affs_fs);
>   }
> diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c
> index 2332745fe..b62c8777c 100644
> --- a/grub-core/fs/cbfs.c
> +++ b/grub-core/fs/cbfs.c
> @@ -26,6 +26,7 @@
>   #include <grub/dl.h>
>   #include <grub/i18n.h>
>   #include <grub/cbfs_core.h>
> +#include <grub/lockdown.h>
>   
>   GRUB_MOD_LICENSE ("GPLv3+");
>   
> @@ -390,13 +391,17 @@ GRUB_MOD_INIT (cbfs)
>   #if (defined (__i386__) || defined (__x86_64__)) && !defined (GRUB_UTIL) && !defined (GRUB_MACHINE_EMU) && !defined (GRUB_MACHINE_XEN)
>     init_cbfsdisk ();
>   #endif
> -  grub_cbfs_fs.mod = mod;
> -  grub_fs_register (&grub_cbfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_cbfs_fs.mod = mod;
> +      grub_fs_register (&grub_cbfs_fs);
> +    }
>   }
>   
>   GRUB_MOD_FINI (cbfs)
>   {
> -  grub_fs_unregister (&grub_cbfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_cbfs_fs);
>   #if (defined (__i386__) || defined (__x86_64__)) && !defined (GRUB_UTIL) && !defined (GRUB_MACHINE_EMU) && !defined (GRUB_MACHINE_XEN)
>     fini_cbfsdisk ();
>   #endif
> diff --git a/grub-core/fs/jfs.c b/grub-core/fs/jfs.c
> index a82800ac3..03be9ef4c 100644
> --- a/grub-core/fs/jfs.c
> +++ b/grub-core/fs/jfs.c
> @@ -26,6 +26,7 @@
>   #include <grub/types.h>
>   #include <grub/charset.h>
>   #include <grub/i18n.h>
> +#include <grub/lockdown.h>
>   
>   GRUB_MOD_LICENSE ("GPLv3+");
>   
> @@ -1004,12 +1005,16 @@ static struct grub_fs grub_jfs_fs =
>   
>   GRUB_MOD_INIT(jfs)
>   {
> -  grub_jfs_fs.mod = mod;
> -  grub_fs_register (&grub_jfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_jfs_fs.mod = mod;
> +      grub_fs_register (&grub_jfs_fs);
> +    }
>     my_mod = mod;
>   }
>   
>   GRUB_MOD_FINI(jfs)
>   {
> -  grub_fs_unregister (&grub_jfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_jfs_fs);
>   }
> diff --git a/grub-core/fs/minix.c b/grub-core/fs/minix.c
> index b7679c3e2..4440fcca8 100644
> --- a/grub-core/fs/minix.c
> +++ b/grub-core/fs/minix.c
> @@ -25,6 +25,7 @@
>   #include <grub/dl.h>
>   #include <grub/types.h>
>   #include <grub/i18n.h>
> +#include <grub/lockdown.h>
>   
>   GRUB_MOD_LICENSE ("GPLv3+");
>   
> @@ -734,8 +735,11 @@ GRUB_MOD_INIT(minix)
>   #endif
>   #endif
>   {
> -  grub_minix_fs.mod = mod;
> -  grub_fs_register (&grub_minix_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_minix_fs.mod = mod;
> +      grub_fs_register (&grub_minix_fs);
> +    }
>     my_mod = mod;
>   }
>   
> @@ -757,5 +761,6 @@ GRUB_MOD_FINI(minix)
>   #endif
>   #endif
>   {
> -  grub_fs_unregister (&grub_minix_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_minix_fs);
>   }
> diff --git a/grub-core/fs/nilfs2.c b/grub-core/fs/nilfs2.c
> index 4e1e71738..26e6077ff 100644
> --- a/grub-core/fs/nilfs2.c
> +++ b/grub-core/fs/nilfs2.c
> @@ -34,6 +34,7 @@
>   #include <grub/dl.h>
>   #include <grub/types.h>
>   #include <grub/fshelp.h>
> +#include <grub/lockdown.h>
>   
>   GRUB_MOD_LICENSE ("GPLv3+");
>   
> @@ -1231,12 +1232,16 @@ GRUB_MOD_INIT (nilfs2)
>   				  grub_nilfs2_dat_entry));
>     COMPILE_TIME_ASSERT (1 << LOG_INODE_SIZE
>   		       == sizeof (struct grub_nilfs2_inode));
> -  grub_nilfs2_fs.mod = mod;
> -  grub_fs_register (&grub_nilfs2_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_nilfs2_fs.mod = mod;
> +      grub_fs_register (&grub_nilfs2_fs);
> +    }
>     my_mod = mod;
>   }
>   
>   GRUB_MOD_FINI (nilfs2)
>   {
> -  grub_fs_unregister (&grub_nilfs2_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_nilfs2_fs);
>   }
> diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> index 4e144cc3c..e00349b1d 100644
> --- a/grub-core/fs/ntfs.c
> +++ b/grub-core/fs/ntfs.c
> @@ -27,6 +27,7 @@
>   #include <grub/fshelp.h>
>   #include <grub/ntfs.h>
>   #include <grub/charset.h>
> +#include <grub/lockdown.h>
>   
>   GRUB_MOD_LICENSE ("GPLv3+");
>   
> @@ -1541,12 +1542,16 @@ static struct grub_fs grub_ntfs_fs =
>   
>   GRUB_MOD_INIT (ntfs)
>   {
> -  grub_ntfs_fs.mod = mod;
> -  grub_fs_register (&grub_ntfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_ntfs_fs.mod = mod;
> +      grub_fs_register (&grub_ntfs_fs);
> +    }
>     my_mod = mod;
>   }
>   
>   GRUB_MOD_FINI (ntfs)
>   {
> -  grub_fs_unregister (&grub_ntfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_ntfs_fs);
>   }
> diff --git a/grub-core/fs/reiserfs.c b/grub-core/fs/reiserfs.c
> index c3850e013..5d3c85950 100644
> --- a/grub-core/fs/reiserfs.c
> +++ b/grub-core/fs/reiserfs.c
> @@ -39,6 +39,7 @@
>   #include <grub/types.h>
>   #include <grub/fshelp.h>
>   #include <grub/i18n.h>
> +#include <grub/lockdown.h>
>   
>   GRUB_MOD_LICENSE ("GPLv3+");
>   
> @@ -1417,12 +1418,16 @@ static struct grub_fs grub_reiserfs_fs =
>   
>   GRUB_MOD_INIT(reiserfs)
>   {
> -  grub_reiserfs_fs.mod = mod;
> -  grub_fs_register (&grub_reiserfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_reiserfs_fs.mod = mod;
> +      grub_fs_register (&grub_reiserfs_fs);
> +    }
>     my_mod = mod;
>   }
>   
>   GRUB_MOD_FINI(reiserfs)
>   {
> -  grub_fs_unregister (&grub_reiserfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_reiserfs_fs);
>   }
> diff --git a/grub-core/fs/romfs.c b/grub-core/fs/romfs.c
> index 56b0b2b2f..eafab03b2 100644
> --- a/grub-core/fs/romfs.c
> +++ b/grub-core/fs/romfs.c
> @@ -23,6 +23,7 @@
>   #include <grub/disk.h>
>   #include <grub/fs.h>
>   #include <grub/fshelp.h>
> +#include <grub/lockdown.h>
>   
>   GRUB_MOD_LICENSE ("GPLv3+");
>   
> @@ -475,11 +476,15 @@ static struct grub_fs grub_romfs_fs =
>   
>   GRUB_MOD_INIT(romfs)
>   {
> -  grub_romfs_fs.mod = mod;
> -  grub_fs_register (&grub_romfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_romfs_fs.mod = mod;
> +      grub_fs_register (&grub_romfs_fs);
> +    }
>   }
>   
>   GRUB_MOD_FINI(romfs)
>   {
> -  grub_fs_unregister (&grub_romfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_romfs_fs);
>   }
> diff --git a/grub-core/fs/sfs.c b/grub-core/fs/sfs.c
> index f0d7cac43..88705b3a2 100644
> --- a/grub-core/fs/sfs.c
> +++ b/grub-core/fs/sfs.c
> @@ -26,6 +26,7 @@
>   #include <grub/types.h>
>   #include <grub/fshelp.h>
>   #include <grub/charset.h>
> +#include <grub/lockdown.h>
>   #include <grub/safemath.h>
>   
>   GRUB_MOD_LICENSE ("GPLv3+");
> @@ -779,12 +780,16 @@ static struct grub_fs grub_sfs_fs =
>   
>   GRUB_MOD_INIT(sfs)
>   {
> -  grub_sfs_fs.mod = mod;
> -  grub_fs_register (&grub_sfs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_sfs_fs.mod = mod;
> +      grub_fs_register (&grub_sfs_fs);
> +    }
>     my_mod = mod;
>   }
>   
>   GRUB_MOD_FINI(sfs)
>   {
> -  grub_fs_unregister (&grub_sfs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_sfs_fs);
>   }
> diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c
> index 8765c633c..3d5ee5af5 100644
> --- a/grub-core/fs/udf.c
> +++ b/grub-core/fs/udf.c
> @@ -27,6 +27,7 @@
>   #include <grub/fshelp.h>
>   #include <grub/charset.h>
>   #include <grub/datetime.h>
> +#include <grub/lockdown.h>
>   #include <grub/udf.h>
>   #include <grub/safemath.h>
>   
> @@ -1455,12 +1456,16 @@ static struct grub_fs grub_udf_fs = {
>   
>   GRUB_MOD_INIT (udf)
>   {
> -  grub_udf_fs.mod = mod;
> -  grub_fs_register (&grub_udf_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_udf_fs.mod = mod;
> +      grub_fs_register (&grub_udf_fs);
> +    }
>     my_mod = mod;
>   }
>   
>   GRUB_MOD_FINI (udf)
>   {
> -  grub_fs_unregister (&grub_udf_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_udf_fs);
>   }
> diff --git a/grub-core/fs/ufs.c b/grub-core/fs/ufs.c
> index e82d9356d..8b5adbd48 100644
> --- a/grub-core/fs/ufs.c
> +++ b/grub-core/fs/ufs.c
> @@ -25,6 +25,7 @@
>   #include <grub/dl.h>
>   #include <grub/types.h>
>   #include <grub/i18n.h>
> +#include <grub/lockdown.h>
>   
>   GRUB_MOD_LICENSE ("GPLv3+");
>   
> @@ -899,8 +900,11 @@ GRUB_MOD_INIT(ufs1)
>   #endif
>   #endif
>   {
> -  grub_ufs_fs.mod = mod;
> -  grub_fs_register (&grub_ufs_fs);
> +  if (!grub_is_lockdown ())
> +    {
> +      grub_ufs_fs.mod = mod;
> +      grub_fs_register (&grub_ufs_fs);
> +    }
>     my_mod = mod;
>   }
>   
> @@ -914,6 +918,7 @@ GRUB_MOD_FINI(ufs1)
>   #endif
>   #endif
>   {
> -  grub_fs_unregister (&grub_ufs_fs);
> +  if (!grub_is_lockdown ())
> +    grub_fs_unregister (&grub_ufs_fs);
>   }
>   
-- 

S přátelským pozdravem,

	*Petr Řehák*
/specialista sw Dolphin, programátor/
E-mail: rehak@adaptech.cz 	*Adaptech s.r.o.*
www.adaptech.cz <https://www.adaptech.cz>
Telefon: +420 605 321 321
E-mail: info@adaptech.cz 	*Sledujte nás na FB:*
Facebook <https://www.facebook.com/pages/Adaptech/1581295688751091>


_DŮLEŽITÉ SDĚLENÍ_: Tato zpráva elektronické komunikace včetně 
jakýchkoliv k ní připojených souborů je důvěrná a určená výhradně k 
použití osobě nebo subjektu, kterému byla adresována. V případě, že jste 
dostali tuto zprávu omylem, vymažte ji z vašeho systému. Žádným způsobem 
neužívejte a nesdílejte informace v této zprávě a informujte 
info@adaptech.cz. Jakékoliv názory nebo vyjádření v této zprávě jsou 
názory a vyjádření odesilatele a nemusí se shodovat s vyjádřeními 
Adaptech s.r.o.

_IMPORTANT INFORMATION_: This e-mail and any files transmitted with it 
are confidential and intended solely for the use of the individual or 
entity to whom they are addressed. If you have received this email in 
error please delete it from your system, do not use or disclose the 
information in any way and notify info@adaptech.cz. Any views or 
opinions expressed in this e-mail are those of the sender and do not 
necessarily coincide with those of Adaptech s.r.o.



--------------JRFirViCXSfkbCSpoQXwqhai
Content-Type: multipart/related;
 boundary="------------hHUStA9xr0gqOOFgq9Drfo2h"

--------------hHUStA9xr0gqOOFgq9Drfo2h
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html>
<html>
  <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p>Hello,</p>
    <p><br>
    </p>
    <p>why is there a lockdown for the NTFS file system, please? Is it
      vulnerable as well when no CVE exists for it? We are developers of
      computer-aided assistive technology for blind and visually
      impaired Windows users and this will prevent our GRUB to
      communicate with Windows, supplying necessary information through
      the Environment Block on a NTFS volume which can be read by a
      Windows application. Thanks for any information. Should the
      lockdown for NTFS remain, is it here to stay indefinitely?<br>
    </p>
    <p><br>
    </p>
    <div class="moz-cite-prefix">Dne 18.02.2025 v 19:00 Daniel Kiper via
      Grub-devel napsal(a):<br>
    </div>
    <blockquote type="cite"
      cite="mid:20250218180119.16617-49-daniel.kiper@oracle.com">
      <pre wrap="" class="moz-quote-pre">From: Daniel Axtens <a class="moz-txt-link-rfc2396E" href="mailto:dja@axtens.net">&lt;dja@axtens.net&gt;</a>

The idea is to permit the following: btrfs, cpio, exfat, ext, f2fs, fat,
hfsplus, iso9660, squash4, tar, xfs and zfs.

The JFS, ReiserFS, romfs, UDF and UFS security vulnerabilities were
reported by Jonathan Bar Or <a class="moz-txt-link-rfc2396E" href="mailto:jonathanbaror@gmail.com">&lt;jonathanbaror@gmail.com&gt;</a>.

Fixes: CVE-2025-0677
Fixes: CVE-2025-0684
Fixes: CVE-2025-0685
Fixes: CVE-2025-0686
Fixes: CVE-2025-0689

Suggested-by: Daniel Axtens <a class="moz-txt-link-rfc2396E" href="mailto:dja@axtens.net">&lt;dja@axtens.net&gt;</a>
Signed-off-by: Daniel Axtens <a class="moz-txt-link-rfc2396E" href="mailto:dja@axtens.net">&lt;dja@axtens.net&gt;</a>
Reviewed-by: Daniel Kiper <a class="moz-txt-link-rfc2396E" href="mailto:daniel.kiper@oracle.com">&lt;daniel.kiper@oracle.com&gt;</a>
---
 grub-core/fs/affs.c     | 11 ++++++++---
 grub-core/fs/cbfs.c     | 11 ++++++++---
 grub-core/fs/jfs.c      | 11 ++++++++---
 grub-core/fs/minix.c    | 11 ++++++++---
 grub-core/fs/nilfs2.c   | 11 ++++++++---
 grub-core/fs/ntfs.c     | 11 ++++++++---
 grub-core/fs/reiserfs.c | 11 ++++++++---
 grub-core/fs/romfs.c    | 11 ++++++++---
 grub-core/fs/sfs.c      | 11 ++++++++---
 grub-core/fs/udf.c      | 11 ++++++++---
 grub-core/fs/ufs.c      | 11 ++++++++---
 11 files changed, 88 insertions(+), 33 deletions(-)

diff --git a/grub-core/fs/affs.c b/grub-core/fs/affs.c
index 9b0afb954..520a001c7 100644
--- a/grub-core/fs/affs.c
+++ b/grub-core/fs/affs.c
@@ -26,6 +26,7 @@
 #include &lt;grub/types.h&gt;
 #include &lt;grub/fshelp.h&gt;
 #include &lt;grub/charset.h&gt;
+#include &lt;grub/lockdown.h&gt;
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -703,12 +704,16 @@ static struct grub_fs grub_affs_fs =
 
 GRUB_MOD_INIT(affs)
 {
-  grub_affs_fs.mod = mod;
-  grub_fs_register (&amp;grub_affs_fs);
+  if (!grub_is_lockdown ())
+    {
+      grub_affs_fs.mod = mod;
+      grub_fs_register (&amp;grub_affs_fs);
+    }
   my_mod = mod;
 }
 
 GRUB_MOD_FINI(affs)
 {
-  grub_fs_unregister (&amp;grub_affs_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_unregister (&amp;grub_affs_fs);
 }
diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c
index 2332745fe..b62c8777c 100644
--- a/grub-core/fs/cbfs.c
+++ b/grub-core/fs/cbfs.c
@@ -26,6 +26,7 @@
 #include &lt;grub/dl.h&gt;
 #include &lt;grub/i18n.h&gt;
 #include &lt;grub/cbfs_core.h&gt;
+#include &lt;grub/lockdown.h&gt;
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -390,13 +391,17 @@ GRUB_MOD_INIT (cbfs)
 #if (defined (__i386__) || defined (__x86_64__)) &amp;&amp; !defined (GRUB_UTIL) &amp;&amp; !defined (GRUB_MACHINE_EMU) &amp;&amp; !defined (GRUB_MACHINE_XEN)
   init_cbfsdisk ();
 #endif
-  grub_cbfs_fs.mod = mod;
-  grub_fs_register (&amp;grub_cbfs_fs);
+  if (!grub_is_lockdown ())
+    {
+      grub_cbfs_fs.mod = mod;
+      grub_fs_register (&amp;grub_cbfs_fs);
+    }
 }
 
 GRUB_MOD_FINI (cbfs)
 {
-  grub_fs_unregister (&amp;grub_cbfs_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_unregister (&amp;grub_cbfs_fs);
 #if (defined (__i386__) || defined (__x86_64__)) &amp;&amp; !defined (GRUB_UTIL) &amp;&amp; !defined (GRUB_MACHINE_EMU) &amp;&amp; !defined (GRUB_MACHINE_XEN)
   fini_cbfsdisk ();
 #endif
diff --git a/grub-core/fs/jfs.c b/grub-core/fs/jfs.c
index a82800ac3..03be9ef4c 100644
--- a/grub-core/fs/jfs.c
+++ b/grub-core/fs/jfs.c
@@ -26,6 +26,7 @@
 #include &lt;grub/types.h&gt;
 #include &lt;grub/charset.h&gt;
 #include &lt;grub/i18n.h&gt;
+#include &lt;grub/lockdown.h&gt;
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -1004,12 +1005,16 @@ static struct grub_fs grub_jfs_fs =
 
 GRUB_MOD_INIT(jfs)
 {
-  grub_jfs_fs.mod = mod;
-  grub_fs_register (&amp;grub_jfs_fs);
+  if (!grub_is_lockdown ())
+    {
+      grub_jfs_fs.mod = mod;
+      grub_fs_register (&amp;grub_jfs_fs);
+    }
   my_mod = mod;
 }
 
 GRUB_MOD_FINI(jfs)
 {
-  grub_fs_unregister (&amp;grub_jfs_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_unregister (&amp;grub_jfs_fs);
 }
diff --git a/grub-core/fs/minix.c b/grub-core/fs/minix.c
index b7679c3e2..4440fcca8 100644
--- a/grub-core/fs/minix.c
+++ b/grub-core/fs/minix.c
@@ -25,6 +25,7 @@
 #include &lt;grub/dl.h&gt;
 #include &lt;grub/types.h&gt;
 #include &lt;grub/i18n.h&gt;
+#include &lt;grub/lockdown.h&gt;
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -734,8 +735,11 @@ GRUB_MOD_INIT(minix)
 #endif
 #endif
 {
-  grub_minix_fs.mod = mod;
-  grub_fs_register (&amp;grub_minix_fs);
+  if (!grub_is_lockdown ())
+    {
+      grub_minix_fs.mod = mod;
+      grub_fs_register (&amp;grub_minix_fs);
+    }
   my_mod = mod;
 }
 
@@ -757,5 +761,6 @@ GRUB_MOD_FINI(minix)
 #endif
 #endif
 {
-  grub_fs_unregister (&amp;grub_minix_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_unregister (&amp;grub_minix_fs);
 }
diff --git a/grub-core/fs/nilfs2.c b/grub-core/fs/nilfs2.c
index 4e1e71738..26e6077ff 100644
--- a/grub-core/fs/nilfs2.c
+++ b/grub-core/fs/nilfs2.c
@@ -34,6 +34,7 @@
 #include &lt;grub/dl.h&gt;
 #include &lt;grub/types.h&gt;
 #include &lt;grub/fshelp.h&gt;
+#include &lt;grub/lockdown.h&gt;
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -1231,12 +1232,16 @@ GRUB_MOD_INIT (nilfs2)
 				  grub_nilfs2_dat_entry));
   COMPILE_TIME_ASSERT (1 &lt;&lt; LOG_INODE_SIZE
 		       == sizeof (struct grub_nilfs2_inode));
-  grub_nilfs2_fs.mod = mod;
-  grub_fs_register (&amp;grub_nilfs2_fs);
+  if (!grub_is_lockdown ())
+    {
+      grub_nilfs2_fs.mod = mod;
+      grub_fs_register (&amp;grub_nilfs2_fs);
+    }
   my_mod = mod;
 }
 
 GRUB_MOD_FINI (nilfs2)
 {
-  grub_fs_unregister (&amp;grub_nilfs2_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_unregister (&amp;grub_nilfs2_fs);
 }
diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
index 4e144cc3c..e00349b1d 100644
--- a/grub-core/fs/ntfs.c
+++ b/grub-core/fs/ntfs.c
@@ -27,6 +27,7 @@
 #include &lt;grub/fshelp.h&gt;
 #include &lt;grub/ntfs.h&gt;
 #include &lt;grub/charset.h&gt;
+#include &lt;grub/lockdown.h&gt;
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -1541,12 +1542,16 @@ static struct grub_fs grub_ntfs_fs =
 
 GRUB_MOD_INIT (ntfs)
 {
-  grub_ntfs_fs.mod = mod;
-  grub_fs_register (&amp;grub_ntfs_fs);
+  if (!grub_is_lockdown ())
+    {
+      grub_ntfs_fs.mod = mod;
+      grub_fs_register (&amp;grub_ntfs_fs);
+    }
   my_mod = mod;
 }
 
 GRUB_MOD_FINI (ntfs)
 {
-  grub_fs_unregister (&amp;grub_ntfs_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_unregister (&amp;grub_ntfs_fs);
 }
diff --git a/grub-core/fs/reiserfs.c b/grub-core/fs/reiserfs.c
index c3850e013..5d3c85950 100644
--- a/grub-core/fs/reiserfs.c
+++ b/grub-core/fs/reiserfs.c
@@ -39,6 +39,7 @@
 #include &lt;grub/types.h&gt;
 #include &lt;grub/fshelp.h&gt;
 #include &lt;grub/i18n.h&gt;
+#include &lt;grub/lockdown.h&gt;
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -1417,12 +1418,16 @@ static struct grub_fs grub_reiserfs_fs =
 
 GRUB_MOD_INIT(reiserfs)
 {
-  grub_reiserfs_fs.mod = mod;
-  grub_fs_register (&amp;grub_reiserfs_fs);
+  if (!grub_is_lockdown ())
+    {
+      grub_reiserfs_fs.mod = mod;
+      grub_fs_register (&amp;grub_reiserfs_fs);
+    }
   my_mod = mod;
 }
 
 GRUB_MOD_FINI(reiserfs)
 {
-  grub_fs_unregister (&amp;grub_reiserfs_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_unregister (&amp;grub_reiserfs_fs);
 }
diff --git a/grub-core/fs/romfs.c b/grub-core/fs/romfs.c
index 56b0b2b2f..eafab03b2 100644
--- a/grub-core/fs/romfs.c
+++ b/grub-core/fs/romfs.c
@@ -23,6 +23,7 @@
 #include &lt;grub/disk.h&gt;
 #include &lt;grub/fs.h&gt;
 #include &lt;grub/fshelp.h&gt;
+#include &lt;grub/lockdown.h&gt;
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -475,11 +476,15 @@ static struct grub_fs grub_romfs_fs =
 
 GRUB_MOD_INIT(romfs)
 {
-  grub_romfs_fs.mod = mod;
-  grub_fs_register (&amp;grub_romfs_fs);
+  if (!grub_is_lockdown ())
+    {
+      grub_romfs_fs.mod = mod;
+      grub_fs_register (&amp;grub_romfs_fs);
+    }
 }
 
 GRUB_MOD_FINI(romfs)
 {
-  grub_fs_unregister (&amp;grub_romfs_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_unregister (&amp;grub_romfs_fs);
 }
diff --git a/grub-core/fs/sfs.c b/grub-core/fs/sfs.c
index f0d7cac43..88705b3a2 100644
--- a/grub-core/fs/sfs.c
+++ b/grub-core/fs/sfs.c
@@ -26,6 +26,7 @@
 #include &lt;grub/types.h&gt;
 #include &lt;grub/fshelp.h&gt;
 #include &lt;grub/charset.h&gt;
+#include &lt;grub/lockdown.h&gt;
 #include &lt;grub/safemath.h&gt;
 
 GRUB_MOD_LICENSE ("GPLv3+");
@@ -779,12 +780,16 @@ static struct grub_fs grub_sfs_fs =
 
 GRUB_MOD_INIT(sfs)
 {
-  grub_sfs_fs.mod = mod;
-  grub_fs_register (&amp;grub_sfs_fs);
+  if (!grub_is_lockdown ())
+    {
+      grub_sfs_fs.mod = mod;
+      grub_fs_register (&amp;grub_sfs_fs);
+    }
   my_mod = mod;
 }
 
 GRUB_MOD_FINI(sfs)
 {
-  grub_fs_unregister (&amp;grub_sfs_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_unregister (&amp;grub_sfs_fs);
 }
diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c
index 8765c633c..3d5ee5af5 100644
--- a/grub-core/fs/udf.c
+++ b/grub-core/fs/udf.c
@@ -27,6 +27,7 @@
 #include &lt;grub/fshelp.h&gt;
 #include &lt;grub/charset.h&gt;
 #include &lt;grub/datetime.h&gt;
+#include &lt;grub/lockdown.h&gt;
 #include &lt;grub/udf.h&gt;
 #include &lt;grub/safemath.h&gt;
 
@@ -1455,12 +1456,16 @@ static struct grub_fs grub_udf_fs = {
 
 GRUB_MOD_INIT (udf)
 {
-  grub_udf_fs.mod = mod;
-  grub_fs_register (&amp;grub_udf_fs);
+  if (!grub_is_lockdown ())
+    {
+      grub_udf_fs.mod = mod;
+      grub_fs_register (&amp;grub_udf_fs);
+    }
   my_mod = mod;
 }
 
 GRUB_MOD_FINI (udf)
 {
-  grub_fs_unregister (&amp;grub_udf_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_unregister (&amp;grub_udf_fs);
 }
diff --git a/grub-core/fs/ufs.c b/grub-core/fs/ufs.c
index e82d9356d..8b5adbd48 100644
--- a/grub-core/fs/ufs.c
+++ b/grub-core/fs/ufs.c
@@ -25,6 +25,7 @@
 #include &lt;grub/dl.h&gt;
 #include &lt;grub/types.h&gt;
 #include &lt;grub/i18n.h&gt;
+#include &lt;grub/lockdown.h&gt;
 
 GRUB_MOD_LICENSE ("GPLv3+");
 
@@ -899,8 +900,11 @@ GRUB_MOD_INIT(ufs1)
 #endif
 #endif
 {
-  grub_ufs_fs.mod = mod;
-  grub_fs_register (&amp;grub_ufs_fs);
+  if (!grub_is_lockdown ())
+    {
+      grub_ufs_fs.mod = mod;
+      grub_fs_register (&amp;grub_ufs_fs);
+    }
   my_mod = mod;
 }
 
@@ -914,6 +918,7 @@ GRUB_MOD_FINI(ufs1)
 #endif
 #endif
 {
-  grub_fs_unregister (&amp;grub_ufs_fs);
+  if (!grub_is_lockdown ())
+    grub_fs_unregister (&amp;grub_ufs_fs);
 }
 
</pre>
    </blockquote>
    <div class="moz-signature">-- <br>
      <meta http-equiv="content-type" content="text/html; charset=UTF-8">
      <title></title>
      <p style="font-family:Helvetica,Arial; font-size:15px">
        S přátelským pozdravem,<br>
        <br>
      </p>
      <table cellspacing="0" cellpadding="0" border="0" width="800">
        <tbody>
          <tr>
            <td valign="middle" align="center" width="210"><img
                src="cid:part1.5v00aOex.2BCRnLpw@adaptech.cz" alt=""
                moz-do-not-send="false" width="160"></td>
            <td valign="top"
style="border-left:3px solid #315097; padding-left:10px; padding-top:7px; color:#5F5F5F; font-family:Helvetica,Arial; font-size:15px"
              width="222"><b>Petr Řehák</b><br>
              <i>specialista sw Dolphin, programátor</i><br>
              E-mail: <a class="moz-txt-link-abbreviated" href="mailto:rehak@adaptech.cz">rehak@adaptech.cz</a></td>
            <td valign="top"
style="border-left:3px solid #315097; padding-left:10px; padding-top:7px;color:#5F5F5F;  font-family:Helvetica,Arial; font-size:15px"
              width="222"><b>Adaptech s.r.o.</b><br>
              <a href="https://www.adaptech.cz">www.adaptech.cz</a><br>
              Telefon: +420 605 321 321<br>
              E-mail: <a class="moz-txt-link-abbreviated" href="mailto:info@adaptech.cz">info@adaptech.cz</a></td>
            <td valign="top"
style="border-left:3px solid #315097; padding-left:10px; padding-top:7px;color:#5F5F5F;  font-family:Helvetica,Arial; font-size:15px"><b>Sledujte
                nás na FB:</b><br>
              <a
href="https://www.facebook.com/pages/Adaptech/1581295688751091"><img
                  src="cid:part2.vuhZfAes.N0ddE8YA@adaptech.cz"
                  alt="Facebook" moz-do-not-send="false" width="32"
                  vspace="3" height="32" border="0"></a></td>
          </tr>
        </tbody>
      </table>
      <br>
      <table cellspacing="0" cellpadding="0" border="0" width="800">
        <tbody>
          <tr>
            <td
style="width:800px; text-align:center; font-size:12px; color:#555555;font-family:Helvetica,Arial">
              <u>DŮLEŽITÉ SDĚLENÍ</u>: Tato zpráva elektronické
              komunikace včetně jakýchkoliv k ní připojených souborů je
              důvěrná a určená výhradně k použití osobě nebo subjektu,
              kterému byla adresována. V případě, že jste dostali tuto
              zprávu omylem, vymažte ji z vašeho systému. Žádným
              způsobem neužívejte a nesdílejte informace v této zprávě a
              informujte <a class="moz-txt-link-abbreviated" href="mailto:info@adaptech.cz">info@adaptech.cz</a>. Jakékoliv názory nebo
              vyjádření v této zprávě jsou názory a vyjádření
              odesilatele a nemusí se shodovat s vyjádřeními Adaptech
              s.r.o. <br>
              <br>
              <u>IMPORTANT INFORMATION</u>: This e-mail and any files
              transmitted with it are confidential and intended solely
              for the use of the individual or entity to whom they are
              addressed. If you have received this email in error please
              delete it from your system, do not use or disclose the
              information in any way and notify <a class="moz-txt-link-abbreviated" href="mailto:info@adaptech.cz">info@adaptech.cz</a>. Any
              views or opinions expressed in this e-mail are those of
              the sender and do not necessarily coincide with those of
              Adaptech s.r.o. </td>
          </tr>
        </tbody>
      </table>
      <br>
      <br>
    </div>
  </body>
</html>
--------------hHUStA9xr0gqOOFgq9Drfo2h
Content-Type: image/png; name="x6T9YKlndlSxeg7d.png"
Content-Disposition: inline; filename="x6T9YKlndlSxeg7d.png"
Content-Id: <part1.5v00aOex.2BCRnLpw@adaptech.cz>
Content-Transfer-Encoding: base64

iVBORw0KGgoAAAANSUhEUgAAAaQAAADoCAYAAACgoZCWAAAEvWlUWHRYTUw6Y29tLmFkb2Jl
LnhtcAAAAAAAPD94cGFja2V0IGJlZ2luPSLvu78iIGlkPSJXNU0wTXBDZWhpSHpyZVN6TlRj
emtjOWQiPz4KPHg6eG1wbWV0YSB4bWxuczp4PSJhZG9iZTpuczptZXRhLyIgeDp4bXB0az0i
WE1QIENvcmUgNS41LjAiPgogPHJkZjpSREYgeG1sbnM6cmRmPSJodHRwOi8vd3d3LnczLm9y
Zy8xOTk5LzAyLzIyLXJkZi1zeW50YXgtbnMjIj4KICA8cmRmOkRlc2NyaXB0aW9uIHJkZjph
Ym91dD0iIgogICAgeG1sbnM6ZXhpZj0iaHR0cDovL25zLmFkb2JlLmNvbS9leGlmLzEuMC8i
CiAgICB4bWxuczp0aWZmPSJodHRwOi8vbnMuYWRvYmUuY29tL3RpZmYvMS4wLyIKICAgIHht
bG5zOnBob3Rvc2hvcD0iaHR0cDovL25zLmFkb2JlLmNvbS9waG90b3Nob3AvMS4wLyIKICAg
IHhtbG5zOnhtcD0iaHR0cDovL25zLmFkb2JlLmNvbS94YXAvMS4wLyIKICAgIHhtbG5zOnht
cE1NPSJodHRwOi8vbnMuYWRvYmUuY29tL3hhcC8xLjAvbW0vIgogICAgeG1sbnM6c3RFdnQ9
Imh0dHA6Ly9ucy5hZG9iZS5jb20veGFwLzEuMC9zVHlwZS9SZXNvdXJjZUV2ZW50IyIKICAg
ZXhpZjpQaXhlbFhEaW1lbnNpb249IjQyMCIKICAgZXhpZjpQaXhlbFlEaW1lbnNpb249IjIz
MiIKICAgZXhpZjpDb2xvclNwYWNlPSIxIgogICB0aWZmOkltYWdlV2lkdGg9IjQyMCIKICAg
dGlmZjpJbWFnZUxlbmd0aD0iMjMyIgogICB0aWZmOlJlc29sdXRpb25Vbml0PSIyIgogICB0
aWZmOlhSZXNvbHV0aW9uPSIzMDAuMCIKICAgdGlmZjpZUmVzb2x1dGlvbj0iMzAwLjAiCiAg
IHBob3Rvc2hvcDpDb2xvck1vZGU9IjMiCiAgIHBob3Rvc2hvcDpJQ0NQcm9maWxlPSJzUkdC
IElFQzYxOTY2LTIuMSIKICAgeG1wOk1vZGlmeURhdGU9IjIwMjAtMTAtMDZUMTA6MTI6MTgr
MDI6MDAiCiAgIHhtcDpNZXRhZGF0YURhdGU9IjIwMjAtMTAtMDZUMTA6MTI6MTgrMDI6MDAi
PgogICA8eG1wTU06SGlzdG9yeT4KICAgIDxyZGY6U2VxPgogICAgIDxyZGY6bGkKICAgICAg
c3RFdnQ6YWN0aW9uPSJwcm9kdWNlZCIKICAgICAgc3RFdnQ6c29mdHdhcmVBZ2VudD0iQWZm
aW5pdHkgRGVzaWduZXIgQmV0YSAxLjkuMCIKICAgICAgc3RFdnQ6d2hlbj0iMjAyMC0xMC0w
NlQxMDoxMjoxOCswMjowMCIvPgogICAgPC9yZGY6U2VxPgogICA8L3htcE1NOkhpc3Rvcnk+
CiAgPC9yZGY6RGVzY3JpcHRpb24+CiA8L3JkZjpSREY+CjwveDp4bXBtZXRhPgo8P3hwYWNr
ZXQgZW5kPSJyIj8+6E322wAAAYJpQ0NQc1JHQiBJRUM2MTk2Ni0yLjEAACiRdZG7SwNBEIe/
JGpCjChoYWERJVoZ8QFBG4sEjYJaJBF8NcmZh5DHcZcgwVawDSiINr4K/Qu0FawFQVEEsbKw
VrTRcM4ZISJml5n59rc7w+4sWCNpJaPX9UMmm9dCQb97bn7BbX/CSQMOsc6ooqvT4fEINcf7
LRYzXnvNWrXP/Tsal+O6AhaH8KiiannhCeGp1bxq8pZwm5KKLgufCPdqckHhG1OPVfjZ5GSF
P03WIqEAWFuE3clfHPvFSkrLCMvL8WTSBeXnPuZLXPHsbFhil1gHOiGC+HEzyRgBfAwwIt6H
l0H6ZEWN/P7v/BlykquIVymisUKSFHl6RS1I9bjEhOhxmWmKZv//9lVPDA1Wqrv8UP9oGK/d
YN+EcskwPg4Mo3wItgc4z1bzc/sw/CZ6qap59qB5HU4vqlpsG842oP1ejWrRb8kmZk0k4OUY
muah9Qqci5We/exzdAeRNfmqS9jZhR4537z0BRoUZ8PaXWE8AAAACXBIWXMAAC4jAAAuIwF4
pT92AAAgAElEQVR4nO3debzcVPn48c9tgZatlZ0ChorsEJbIoigKImUVMHwRsIBg0IjiAj8E
AUVZxOLyRUSEgEFAZRPyZZWtssguGpCggLIG2WVtAQu09/fHyYXh9s6Sk5OZZOZ5v17z6u2d
5OTce2fmydmeMzQ8PIwQQgjRa+N6XQEhhBACJCAJIYSoCAlIQgghKkECkhBCiEqQgCSEEKIS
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
RK5CYII=
--------------hHUStA9xr0gqOOFgq9Drfo2h
Content-Type: image/png; name="88OemGxq82JzoxG9.png"
Content-Disposition: inline; filename="88OemGxq82JzoxG9.png"
Content-Id: <part2.vuhZfAes.N0ddE8YA@adaptech.cz>
Content-Transfer-Encoding: base64

iVBORw0KGgoAAAANSUhEUgAAACAAAAAgCAYAAABzenr0AAAEgElEQVR42r2X61OUZRjG+Rf6
S2ymb2UGmRGNZVaCy57YZdnFLURlOe0uC9aI08GELLUFxFFg2QMri6NkRjh5msbRqUZrypia
zg2JKIh4eLt77kevfZ/X912HTzLzm+s+PvfF8oUt4p/Hnmh+XNAjmHxE9PBN9fikL5qd7oyf
0nb0n6V3+05bwj0rfX+fVNQeure957TGt/imNMFuvOGR6Y6PTlB95zEKtB8mf0xB5Bu2HgWc
S2o7jmBGR+7KeUMdtaCgbts4vbXnS+KbfLuInUQ+/EILvn2EAuJRX2wMaiKw1dBHzJhmoFbx
xs5PKdI1ofHtewa6J6hGuK9uy5E3OspwrsYFc95B7m7J0NpgL5V5uqnUvZNeqNKV+8DfcZja
dk1S3kDLzgmqCh8Sj42BfO6JjN7T8KisyXpU9oHsO5vS5Ar102cnL9HcjUV64Af7wnROavOO
47qBzdvHyRvJid8gCwWF6qaaPzJMs3M36a72nyU8qyJu6gbqth0ld+shiaMpg9hUQ+wSB1lV
0uMX6NYdrSC8o74hbuoGAu05OWBvTIuPcgTxkuBZ5tLlv2hh8W5BMIcdfyynG/BFc8LViMTW
kGKQi4WMWoOaZucX7hg4duonqomNcQ8Y9jzhrG6gMpSk8s0JsoVSoFAONXFt/rYBd2tG3ZWs
b0jmY3FTN1CxJUmv1w/lKd80TGqNY0aN19UnkEuduX5bBXPA4g3FwLpNCQKv1g0A5OLYkKGP
uNj2nuSZindo+uotFa5xD1i9rxt45Y2DBF7bOJRn7ZsDqCFGLvXvK4tLBW9iXxgY1A28vOEA
CURzQBwahBpYEzzIM8hl/Mf0zSXx+dkp7LAC3cAa4Wp17X5iRYxcavCAZe+3fxaWxPEzU+p7
QDfwknD2or9fImKAHD1T/sufN5bE7sQ59T3EuoHVgf3ElPn6WAFqqhaMp36fV3nYe6jrBp73
9hJTWt1HiMtq+lkL5qih/uOvcyriyD70AG5gTzfARZXnquJqDMUDlv3vf76uwnVgmoXmDazy
9NKqql561vWJhHMGsZJbKnNx6pqK1T5qQDew0h0nptixR2qJYy/ygqx06fPMN5dnVdDDHHLA
uW6A3ayo/JhKnHtZDaCOHrTYvluC/MIPsyqYLfSG8RMoceyip8o/oCcFT9u6JcsruqSiBlCD
Ij733VUVy1kos8LWpRvwx7JU1ZIid3OSkbE3nFFrMod6RB05+OrijIqYScu6pzXNs6b56kha
NxAQBlxNw4CXGFMNysaQgzPfXlHhGcxbvudTDbAbR2OC3GIJsEvUWF33c8YpHkAdvZNf/6ui
7iJWc6MBTuwNQwAIp0lD7gwNcw11g544P61i2nWEEoZ5f9uI8gm0pDR2VclHRNMK7gFn44P5
sCG3hxLqjnmf/wThtAYDPaXe+ExNjP8ZTZFdPMas3zIIxFJCKno28QhyVqDMGGP07v8p+Bbf
xFezZeykzBef8bQmtdr2LNVE08QKUINa4W/LYMagAXFMrfmiGY1v8U2+XUREMPGov54v49v/
AxXp6cl7Mpg6AAAAAElFTkSuQmCC

--------------hHUStA9xr0gqOOFgq9Drfo2h--

--------------JRFirViCXSfkbCSpoQXwqhai--


--===============0436318334641314561==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0436318334641314561==--

